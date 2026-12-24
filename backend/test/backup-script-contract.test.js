"use strict";

require("./helpers/env");

const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const { spawnSync } = require("node:child_process");

const root = path.join(__dirname, "..", "..");
const backupPath = path.join(root, "deploy", "backup.sh");
const restorePath = path.join(root, "deploy", "restore-staging.sh");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");
const hasBash = spawnSync("bash", ["-c", "exit 0"], { encoding: "utf8" }).status === 0;

test("off-site backup and restore scripts have valid Bash syntax", (t) => {
  if (!hasBash) {
    t.skip("bash is unavailable");
    return;
  }
  for (const file of [backupPath, restorePath]) {
    assert.ok(fs.existsSync(file));
    assert.equal(spawnSync("bash", ["-n", file], { encoding: "utf8" }).status, 0, file);
  }
});

test("backup contains PostgreSQL, Storage files, per-file checksums and a manifest", () => {
  const script = read("deploy/backup.sh");
  assert.match(script, /docker compose -f "\$COMPOSE_FILE" --env-file "\$ENV_FILE"/);
  assert.match(script, /compose exec -T db pg_dump/);
  assert.match(script, /--format=custom --no-owner --no-privileges/);
  assert.match(script, /--volumes-from "\$\{storage_id\}:ro"/);
  assert.match(script, /tar -czf \/backup\/storage\.tar\.gz/);
  assert.match(script, /storage-files\.sha256/);
  assert.match(script, /manifest\.json/);
  assert.match(script, /SHA256SUMS/);
  assert.match(script, /sha256sum -c/);
});

test("backup is encrypted and off-site, applies retention only after upload, and pauses writers", () => {
  const script = read("deploy/backup.sh");
  assert.match(script, /RESTIC_REPOSITORY/);
  assert.match(script, /s3:https:\/\//);
  assert.match(script, /RESTIC_PASSWORD/);
  assert.match(script, /restic\/restic:0\.18\.1/);
  assert.match(script, /compose stop "\$\{running_services\[@\]\}"/);
  assert.match(script, /for service in web backend worker-publish worker-account-deletion schedule-cron storage/);
  assert.match(script, /compose up -d "\$\{running_services\[@\]\}"/);
  assert.ok(script.indexOf("restic_backup --tag") < script.indexOf("restic forget --keep-daily"));
  assert.match(script, /--keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune/);
  assert.match(script, /restic check --read-data-subset=5%/);
  assert.doesNotMatch(script, /echo "\$\{RESTIC_PASSWORD\}"/);
});

test("restore drill uses a disposable database and a separate Storage volume", () => {
  const script = read("deploy/restore-staging.sh");
  assert.match(script, /pinposy_restore_/);
  assert.match(script, /createdb -T template0 -U supabase_admin "\$restore_db"/);
  assert.match(script, /pg_restore -U supabase_admin -d "\$restore_db"/);
  assert.match(script, /docker volume create "\$restore_volume"/);
  assert.match(script, /tar -xzf \/backup\/storage\.tar\.gz/);
  assert.match(script, /sha256sum -c \/backup\/storage-files\.sha256/);
  assert.match(script, /dropdb -U supabase_admin "\$restore_db"/);
  assert.match(script, /docker volume rm "\$restore_volume"/);
  assert.match(script, /schema_migrations/);
  assert.doesNotMatch(script, /dropdb -U supabase_admin postgres/);
});
