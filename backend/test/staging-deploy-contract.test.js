"use strict";

require("./helpers/env");

const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");

const root = path.join(__dirname, "..", "..");
const read = (file) => fs.readFileSync(path.join(root, file), "utf8");

test("staging runtime uses Supabase API and never enables direct PostgreSQL mode", () => {
  const example = read("deploy/.env.staging.example");
  const compose = read("deploy/docker-compose.staging.yml");
  assert.match(example, /^MIGRATION_DATABASE_URL="postgresql:\/\/postgres:[^\n]+@db:5432\/postgres"$/m);
  assert.doesNotMatch(example, /^DATABASE_URL=/m);
  assert.match(compose, /SUPABASE_URL: \$\{SUPABASE_URL\}/);
  assert.match(compose, /DATABASE_URL: ""/);
  assert.match(compose, /env_file:[\s\S]*?\.env\.staging/);
});

test("staging migrations target the shared Supabase postgres database", () => {
  const setup = read("scripts/staging-db-setup.ps1");
  const deploy = read("scripts/deploy-staging.ps1");
  const dockerfile = read("deploy/Dockerfile.backend");
  assert.match(setup, /MIGRATION_DATABASE_URL/);
  assert.match(setup, /must target database 'postgres'/);
  assert.doesNotMatch(setup, /CREATE DATABASE|DROP DATABASE/);
  assert.match(setup, /if \(\$DryRun\)[\s\S]*?exit 0[\s\S]*?Get-Command psql/);
  assert.match(deploy, /process\.env\.MIGRATION_DATABASE_URL/);
  assert.match(deploy, /001_baseline\.sql/);
  assert.match(deploy, /path\.join\(process\.cwd\(\), 'migrations'\)/);
  assert.match(dockerfile, /COPY db\/migrations\/ \.\/migrations\//);
});

test("the privileged migration URL is isolated to the one-shot migration service", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  const runner = read("backend/migrateStaging.js");
  const deploy = read("scripts/deploy-staging.ps1");
  assert.match(compose, /migration:[\s\S]*?profiles: \["tools"\][\s\S]*?MIGRATION_DATABASE_URL: \$\{MIGRATION_DATABASE_URL:/);
  assert.match(compose, /DATABASE_URL: ""[\s\S]*?MIGRATION_DATABASE_URL: ""/);
  assert.match(compose, /command: \["node", "migrateStaging\.js"\]/);
  assert.match(runner, /pg_advisory_lock/);
  assert.match(runner, /001_baseline\.sql/);
  assert.match(runner, /targetDatabase !== "postgres"/);
  assert.match(deploy, /run --rm --no-deps migration/);
  assert.doesNotMatch(deploy, /run --rm backend node -e/);
});

test("staging migration setup does not expose secrets in its log output", () => {
  const setup = read("scripts/staging-db-setup.ps1");
  assert.doesNotMatch(setup, /Write-(?:Host|Log).*\$resolvedUrl/i);
  assert.doesNotMatch(setup, /Write-(?:Host|Log).*\$db\.Password/i);
});
