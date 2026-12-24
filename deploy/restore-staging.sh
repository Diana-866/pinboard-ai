#!/usr/bin/env bash
# Isolated restore drill. Restores into a disposable database and Docker volume;
# never points at the live "postgres" database or the active Storage volume.
set -Eeuo pipefail
umask 077

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${PINPOSY_ENV_FILE:-$ROOT_DIR/deploy/.env.staging}"
COMPOSE_FILE="$ROOT_DIR/deploy/docker-compose.staging.yml"
RESTIC_IMAGE="${RESTIC_IMAGE:-restic/restic:0.18.1}"
HELPER_IMAGE="${BACKUP_HELPER_IMAGE:-alpine:3.21}"
POSTGRES_IMAGE="supabase/postgres:17.6.1.136"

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
command -v docker >/dev/null 2>&1 || die "Docker is required."
docker compose version >/dev/null 2>&1 || die "Docker Compose v2 is required."

snapshot="${RESTIC_SNAPSHOT:-latest}"
keep=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --snapshot) [[ $# -ge 2 ]] || die "--snapshot requires an ID"; snapshot="$2"; shift 2 ;;
    --keep) keep=1; shift ;;
    --help|-h)
      echo "Usage: deploy/restore-staging.sh [--snapshot ID] [--keep]"
      echo "Default: restore latest off-site snapshot, verify it, then remove the disposable DB and volume."
      exit 0
      ;;
    *) die "Unknown argument: $1" ;;
  esac
done

compose() {
  docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" "$@"
}
restic_restore() {
  docker run --rm --user "$(id -u):$(id -g)" \
    -e RESTIC_REPOSITORY \
    -e RESTIC_PASSWORD \
    -e AWS_ACCESS_KEY_ID \
    -e AWS_SECRET_ACCESS_KEY \
    -e AWS_DEFAULT_REGION \
    -e RESTIC_CACHE_DIR=/tmp/restic-cache \
    -v "$restore_dir:/restore" \
    "$RESTIC_IMAGE" restore "$snapshot" --target /restore
}

stamp="$(date -u +%Y%m%d%H%M%S)"
restore_db="pinposy_restore_$stamp"
restore_volume="pinposy-restore-storage-$stamp"
[[ "$restore_db" =~ ^pinposy_restore_[0-9]{14}$ ]] || die "Unsafe restore database name."
[[ "$restore_volume" =~ ^pinposy-restore-storage-[0-9]{14}$ ]] || die "Unsafe restore volume name."

db_created=0
volume_created=0
restore_succeeded=0
restore_dir="$(mktemp -d "${TMPDIR:-/var/tmp}/pinposy-restore.XXXXXX")"
chmod 700 "$restore_dir"
cleanup() {
  local exit_code=$?
  if [[ "$keep" -eq 1 && "$restore_succeeded" -eq 1 ]]; then
    log "Keeping verified disposable restore database $restore_db and volume $restore_volume."
  else
    if [[ "$db_created" -eq 1 ]]; then
      compose exec -T db dropdb -U supabase_admin "$restore_db" >/dev/null 2>&1 || log "WARNING: failed to drop disposable restore database."
    fi
    if [[ "$volume_created" -eq 1 ]]; then
      docker volume rm "$restore_volume" >/dev/null 2>&1 || log "WARNING: failed to remove disposable restore volume."
    fi
  fi
  rm -rf "$restore_dir"
  exit "$exit_code"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

db_id="$(compose ps -q db)"
[[ -n "$db_id" ]] || die "Staging PostgreSQL container is not running."

log "Restoring off-site snapshot $snapshot into an isolated temporary directory."
restic_restore
data_dir="$restore_dir/data"
[[ -s "$data_dir/postgres.dump" ]] || die "Snapshot does not contain postgres.dump."
[[ -s "$data_dir/storage.tar.gz" ]] || die "Snapshot does not contain storage.tar.gz."
[[ -f "$data_dir/storage-files.sha256" ]] || die "Snapshot does not contain storage file checksums."
[[ -s "$data_dir/manifest.json" ]] || die "Snapshot does not contain manifest.json."

(
  cd "$data_dir"
  sha256sum -c SHA256SUMS
)

log "Validating PostgreSQL archive format."
docker run --rm --entrypoint pg_restore -v "$data_dir:/backup:ro" "$POSTGRES_IMAGE" --list /backup/postgres.dump >/dev/null

log "Creating disposable restore database $restore_db."
compose exec -T db createdb -T template0 -U supabase_admin "$restore_db"
db_created=1

log "Restoring PostgreSQL dump into the disposable database."
compose exec -T db pg_restore -U supabase_admin -d "$restore_db" \
  --no-owner --no-privileges --exit-on-error < "$data_dir/postgres.dump"

migration_count="$(compose exec -T db psql -U supabase_admin -d "$restore_db" -Atqc "SELECT count(*) FROM public.schema_migrations" | tr -d '\r')"
[[ "$migration_count" =~ ^[0-9]+$ && "$migration_count" -gt 0 ]] || die "Restored database has no recorded migrations."
for table in users projects boards pins credit_transactions; do
  exists="$(compose exec -T db psql -U supabase_admin -d "$restore_db" -Atqc "SELECT to_regclass('public.$table') IS NOT NULL" | tr -d '\r')"
  [[ "$exists" == "t" ]] || die "Restored database is missing required table $table."
done

log "Restoring Storage files into a separate disposable Docker volume."
docker volume create "$restore_volume" >/dev/null
volume_created=1
docker run --rm -v "$restore_volume:/restore" -v "$data_dir:/backup:ro" "$HELPER_IMAGE" \
  sh -ec 'tar -xzf /backup/storage.tar.gz -C /restore; cd /restore; sha256sum -c /backup/storage-files.sha256'

restored_files="$(docker run --rm -v "$restore_volume:/restore:ro" "$HELPER_IMAGE" sh -c 'find /restore -type f | wc -l' | tr -d ' ')"
log "Restore drill passed: database=$restore_db migrations=$migration_count storage_files=$restored_files volume=$restore_volume"
restore_succeeded=1
