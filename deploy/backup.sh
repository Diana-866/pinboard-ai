#!/usr/bin/env bash
# Encrypted off-site backup of the staging Supabase database and file Storage volume.
# The public application is briefly stopped so database metadata and files form a
# consistent recovery point. The local plaintext workspace is deleted on exit.
set -Eeuo pipefail
umask 077

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${PINPOSY_ENV_FILE:-$ROOT_DIR/deploy/.env.staging}"
COMPOSE_FILE="$ROOT_DIR/deploy/docker-compose.staging.yml"
RESTIC_IMAGE="${RESTIC_IMAGE:-restic/restic:0.18.1}"
HELPER_IMAGE="${BACKUP_HELPER_IMAGE:-alpine:3.21}"

log() { printf '[%s] %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*"; }
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

if [[ ! -f "$ENV_FILE" ]]; then die "Staging env file is missing."; fi
set -a
# shellcheck disable=SC1090
source "$ENV_FILE"
set +a

: "${RESTIC_REPOSITORY:?RESTIC_REPOSITORY is required}"
: "${RESTIC_PASSWORD:?RESTIC_PASSWORD is required}"
: "${AWS_ACCESS_KEY_ID:?AWS_ACCESS_KEY_ID is required}"
: "${AWS_SECRET_ACCESS_KEY:?AWS_SECRET_ACCESS_KEY is required}"
: "${AWS_DEFAULT_REGION:?AWS_DEFAULT_REGION is required}"
[[ "$RESTIC_REPOSITORY" == s3:https://* ]] || die "RESTIC_REPOSITORY must be an HTTPS S3-compatible repository URL."
case "$RESTIC_REPOSITORY$RESTIC_PASSWORD$AWS_ACCESS_KEY_ID$AWS_SECRET_ACCESS_KEY$AWS_DEFAULT_REGION" in *'<'*|*'>'*) die "Replace all S3 and Restic placeholders in deploy/.env.staging before use." ;; esac
[[ ${#RESTIC_PASSWORD} -ge 20 ]] || die "RESTIC_PASSWORD must contain at least 20 characters."
command -v docker >/dev/null 2>&1 || die "Docker is required."
docker compose version >/dev/null 2>&1 || die "Docker Compose v2 is required."

compose() {
  docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" "$@"
}
restic() {
  docker run --rm --user "$(id -u):$(id -g)" \
    -e RESTIC_REPOSITORY \
    -e RESTIC_PASSWORD \
    -e AWS_ACCESS_KEY_ID \
    -e AWS_SECRET_ACCESS_KEY \
    -e AWS_DEFAULT_REGION \
    -e RESTIC_CACHE_DIR=/tmp/restic-cache \
    "$RESTIC_IMAGE" "$@"
}
restic_backup() {
  docker run --rm --user "$(id -u):$(id -g)" \
    -e RESTIC_REPOSITORY \
    -e RESTIC_PASSWORD \
    -e AWS_ACCESS_KEY_ID \
    -e AWS_SECRET_ACCESS_KEY \
    -e AWS_DEFAULT_REGION \
    -e RESTIC_CACHE_DIR=/tmp/restic-cache \
    -v "$work_dir:/data:ro" \
    "$RESTIC_IMAGE" backup /data "$@"
}

case "${1:-}" in
  --help|-h)
    cat <<'HELP'
Usage:
  deploy/backup.sh --init   Initialize the encrypted off-site S3 repository (once).
  deploy/backup.sh --list   List remote snapshots.
  deploy/backup.sh --check  Verify repository structure and read a 5% data subset.
  deploy/backup.sh          Create a full PostgreSQL + Storage backup, upload, retain and verify.
HELP
    exit 0
    ;;
  --init)
    restic init
    log "Encrypted off-site repository initialized."
    exit 0
    ;;
  --list)
    restic snapshots
    exit 0
    ;;
  --check|--verify)
    restic check --read-data-subset=5%
    exit 0
    ;;
  ""|--backup)
    ;;
  *)
    die "Unknown argument. Use --help."
    ;;
esac

restic snapshots >/dev/null 2>&1 || die "Remote repository is not initialized or cannot be accessed. Run deploy/backup.sh --init after verifying S3 credentials."

work_dir="$(mktemp -d "${TMPDIR:-/var/tmp}/pinposy-staging-backup.XXXXXX")"
chmod 700 "$work_dir"
services_stopped=0
running_services=()
cleanup() {
  local exit_code=$?
  if [[ "$services_stopped" -eq 1 && "${#running_services[@]}" -gt 0 ]]; then
    log "Restarting staging application services."
    compose up -d "${running_services[@]}" >/dev/null || log "WARNING: application services need manual restart."
  fi
  rm -rf "$work_dir"
  exit "$exit_code"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# Require a running stack and remember exactly which public/write services were up.
for service in web backend worker-publish worker-account-deletion schedule-cron storage; do
  container_id="$(compose ps -q "$service")"
  [[ -n "$container_id" ]] || die "Required service $service is not running."
  is_running="$(docker inspect -f '{{.State.Running}}' "$container_id")"
  [[ "$is_running" == "true" ]] || die "Required service $service is not running."
  running_services+=("$service")
done

storage_id="$(compose ps -q storage)"
[[ -n "$storage_id" ]] || die "Supabase Storage container is not running."
db_id="$(compose ps -q db)"
[[ -n "$db_id" ]] || die "PostgreSQL container is not running."

log "Stopping public and write services to create a consistent database + file snapshot."
services_stopped=1
compose stop "${running_services[@]}" >/dev/null

log "Dumping Supabase PostgreSQL database."
compose exec -T db pg_dump -U "${POSTGRES_USER:-supabase_admin}" -d postgres \
  --format=custom --no-owner --no-privileges > "$work_dir/postgres.dump"
[[ -s "$work_dir/postgres.dump" ]] || die "PostgreSQL dump is empty."

log "Archiving Supabase Storage files and calculating per-file checksums."
docker run --rm --volumes-from "${storage_id}:ro" -v "$work_dir:/backup" "$HELPER_IMAGE" \
  sh -ec 'tar -czf /backup/storage.tar.gz -C /var/lib/storage .; cd /var/lib/storage; find . -type f -print | sort | while IFS= read -r file; do sha256sum "$file"; done > /backup/storage-files.sha256'

[[ -s "$work_dir/storage.tar.gz" ]] || die "Storage archive is empty."
db_sha="$(sha256sum "$work_dir/postgres.dump" | awk '{print $1}')"
storage_sha="$(sha256sum "$work_dir/storage.tar.gz" | awk '{print $1}')"
files_sha="$(sha256sum "$work_dir/storage-files.sha256" | awk '{print $1}')"
file_count="$(wc -l < "$work_dir/storage-files.sha256" | tr -d ' ')"
git_sha="$(git -C "$ROOT_DIR" rev-parse HEAD 2>/dev/null || printf 'unknown')"
created_at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

cat > "$work_dir/manifest.json" <<MANIFEST
{
  "format_version": 1,
  "created_at_utc": "$created_at",
  "git_sha": "$git_sha",
  "database": "postgres",
  "postgres_dump": "postgres.dump",
  "postgres_sha256": "$db_sha",
  "storage_archive": "storage.tar.gz",
  "storage_archive_sha256": "$storage_sha",
  "storage_file_manifest": "storage-files.sha256",
  "storage_file_manifest_sha256": "$files_sha",
  "storage_file_count": $file_count,
  "encryption": "restic repository encryption"
}
MANIFEST

(
  cd "$work_dir"
  sha256sum postgres.dump storage.tar.gz storage-files.sha256 manifest.json > SHA256SUMS
  sha256sum -c SHA256SUMS
)

log "Uploading encrypted backup to the off-site S3-compatible repository."
restic_backup --tag pinposy --tag staging --host pinposy-staging \
  --exclude-caches --json >/dev/null
# Retention is applied only after a successful new snapshot.
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune
restic check --read-data-subset=5%

log "Full PostgreSQL + Storage backup uploaded and verified."
