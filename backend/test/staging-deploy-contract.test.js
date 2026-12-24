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
  assert.match(example, /^MIGRATION_DATABASE_URL="postgresql:\/\/supabase_admin:[^\n]+@db:5432\/postgres"$/m);
  assert.doesNotMatch(example, /^DATABASE_URL=/m);
  assert.match(compose, /SUPABASE_URL: \$\{SUPABASE_URL\}/);
  assert.match(compose, /DATABASE_URL: ""/);
  assert.match(compose, /env_file:[\s\S]*?\.env\.staging/);
});

test("staging migrations target the shared Supabase postgres database", () => {
  const setup = read("scripts/staging-db-setup.ps1");
  const deploy = read("scripts/deploy-staging.ps1");
  const runner = read("deploy/apply-migrations.cjs");
  const dockerfile = read("deploy/Dockerfile.migrations");
  assert.match(setup, /MIGRATION_DATABASE_URL/);
  assert.match(setup, /must target the shared Supabase database 'postgres'/);
  assert.doesNotMatch(setup, /CREATE DATABASE|DROP DATABASE/);
  assert.match(setup, /if \(\$DryRun\)[\s\S]*?exit 0[\s\S]*?Get-Command psql/);
  assert.match(runner, /process\.env\.MIGRATION_DATABASE_URL/);
  assert.match(runner, /MIGRATIONS_DIR/);
  assert.match(runner, /process\.env\.DATABASE_URL/);
  assert.match(deploy, /--profile tools build migration/);
  assert.match(deploy, /--profile tools run --rm migration/);
  assert.match(dockerfile, /COPY db\/migrations\/ \.\/db\/migrations\//);
  assert.match(dockerfile, /postgresql-client-17/);
  assert.match(dockerfile, /COPY deploy\/apply-migrations\.cjs \.\/deploy\/apply-migrations\.cjs/);
  assert.match(dockerfile, /ENTRYPOINT \["node", "deploy\/apply-migrations\.cjs"\]/);
});

test("the privileged migration URL is isolated to the one-shot migration service", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  const runner = read("deploy/apply-migrations.cjs");
  const deploy = read("scripts/deploy-staging.ps1");
  assert.match(compose, /migration:[\s\S]*?profiles: \["tools"\][\s\S]*?MIGRATION_DATABASE_URL: \$\{MIGRATION_DATABASE_URL:/);
  assert.match(compose, /DATABASE_URL: ""[\s\S]*?MIGRATION_DATABASE_URL: ""/);
  assert.match(compose, /dockerfile: deploy\/Dockerfile\.migrations/);
  assert.match(runner, /checksum/);
  assert.match(runner, /process\.env\.MIGRATION_DATABASE_URL/);
  assert.match(deploy, /--profile tools run --rm migration/);
  assert.doesNotMatch(deploy, /run --rm backend node -e/);
});

test("staging deploy preflight rejects placeholders and production origins", () => {
  const deploy = read("scripts/deploy-staging.ps1");
  assert.equal(deploy.split("function Build-Images").length - 1, 1, "deployment functions must not be duplicated");
  assert.equal(deploy.split("function Wait-Healthy").length - 1, 1, "Wait-Healthy must have one authoritative definition");
  assert.ok(deploy.includes('$content = (Get-Content $Path -Raw).TrimStart([char]0xFEFF)'));
  assert.ok(deploy.includes('$content -split "\\r?\\n"'));
  assert.ok(deploy.includes('Pattern = \'^sandbox$\''));
  assert.ok(deploy.includes('Pattern = \'^(1|true)$\''));
  assert.ok(deploy.includes('Pattern = \'^mailpit$\''));
  assert.ok(deploy.includes('Pattern = \'^http://kong:8000$\''));
  assert.ok(deploy.includes('CADDY_DOMAIN must be a dedicated staging subdomain'));
  assert.ok(deploy.includes('must equal the dedicated staging origin'));
  assert.ok(deploy.includes('PINTEREST_REDIRECT_URI must point to the dedicated staging origin'));
});

test("scheduler smoke fixture refuses to run when other due schedules exist", () => {
  const smoke = read("scripts/staging-smoke-test.ps1");
  assert.ok(smoke.includes("SELECT count(*) FROM public.pin_schedules WHERE status = 'scheduled' AND scheduled_at <= now()"));
  assert.ok(smoke.includes("empty due-schedule queue"));
});

test("database and Supabase infrastructure containers receive only their required secrets", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  for (const service of ["db", "kong", "rest", "auth", "storage"]) {
    const match = compose.match(new RegExp("^  " + service + ":([\\s\\S]*?)(?=^  [a-zA-Z0-9_-]+:|^volumes:)", "m"));
    assert.ok(match, `missing Compose service ${service}`);
    assert.doesNotMatch(match[1], /env_file:/, `${service} must not receive the full staging secrets file`);
  }
});

test("the Supabase Postgres image keeps its bundled configuration and runs init SQL", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  assert.match(compose, /roles\.sql:\/docker-entrypoint-initdb\.d\/init-scripts\/99-roles\.sql/);
  assert.match(compose, /_volumes_settings\.sql:\/docker-entrypoint-initdb\.d\/migrations\/99-pinposy-settings\.sql/);
  assert.match(compose, /config_file=\/etc\/postgresql\/postgresql\.conf/);
  assert.doesNotMatch(compose, /volumes\/db\/postgresql\.conf:\/etc\/postgresql\/postgresql\.conf/);
});

test("Supabase database roles follow least privilege and PostgREST uses authenticator", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  const roles = read("deploy/supabase/volumes/db/roles.sql");
  const grants = read("deploy/supabase/volumes/db/_volumes_settings.sql");
  assert.match(compose, /supabase\/postgres:17\.6\.1\.136/);
  assert.match(compose, /kong\/kong:3\.9\.5/);
  assert.match(compose, /postgrest\/postgrest:v14\.18/);
  assert.match(compose, /supabase\/gotrue:v2\.200\.0/);
  assert.match(compose, /supabase\/storage-api:v1\.112\.8/);
  assert.match(compose, /PGRST_DB_URI: postgres:\/\/authenticator:\$\{POSTGRES_PASSWORD\}@db:5432\/postgres/);
  assert.doesNotMatch(compose, /PGRST_DB_URI: postgres:\/\/supabase_auth_admin:/);
  assert.match(roles, /ALTER USER authenticator WITH PASSWORD/);
  assert.match(roles, /ALTER USER supabase_auth_admin WITH PASSWORD/);
  assert.match(roles, /ALTER USER supabase_storage_admin WITH PASSWORD/);
  assert.match(grants, /ALTER ROLE service_role BYPASSRLS/);
  assert.match(grants, /REVOKE ALL ON ALL TABLES IN SCHEMA public FROM anon, authenticated/);
  assert.doesNotMatch(grants, /GRANT ALL ON ALL TABLES IN SCHEMA public TO anon, authenticated/);
});

test("Kong receives runtime-generated keys and public Supabase routes use Caddy", () => {
  const template = read("deploy/supabase/kong.yml");
  const renderer = read("deploy/supabase/render-kong-config.js");
  const compose = read("deploy/docker-compose.staging.yml");
  const caddy = read("deploy/Caddyfile");
  assert.match(compose, /STORAGE_PUBLIC_URL: \$\{SUPABASE_PUBLIC_URL/);
  assert.match(caddy, /handle \/storage\/v1\/\*/);
  assert.match(caddy, /handle \/auth\/v1\/\*/);
  assert.match(caddy, /handle \/rest\/v1\/\*/);
  assert.match(template, /__ANON_KEY__/);
  assert.match(template, /__SERVICE_ROLE_KEY__/);
  assert.doesNotMatch(template, /ANON_KEY_VALUE_HERE|SERVICE_ROLE_KEY_VALUE_HERE/);
  assert.match(renderer, /JSON\.stringify\(anonKey\)/);
  assert.match(renderer, /JSON\.stringify\(serviceRoleKey\)/);
  assert.match(renderer, /mode: 0o644/);
  assert.match(compose, /command: \["node", "render-kong-config\.js"\]/);
  assert.match(compose, /kong_config:\/usr\/local\/kong:ro/);
});

test("staging waits for API-level Supabase readiness and does not healthcheck workers as HTTP servers", () => {
  const compose = read("deploy/docker-compose.staging.yml");
  const deploy = read("scripts/deploy-staging.ps1");
  assert.match(compose, /supabase-ready:[\s\S]*?curl --fail --silent http:\/\/rest:3000\//);
  assert.match(compose, /http:\/\/auth:9999\/health/);
  assert.match(compose, /http:\/\/storage:5000\/status/);
  assert.match(compose, /test: \["CMD", "postgrest", "--ready"\]/);
  assert.match(compose, /http:\/\/kong:8000\/rest\/v1\//);
  assert.match(compose, /apikey: \$\$ANON_KEY/);
  assert.match(compose, /healthcheck:\s*\n\s*disable: true/);
  assert.match(compose, /axllent\/mailpit:v1\.35\.1/);
  assert.match(compose, /127\.0\.0\.1:8025:8025/);
  assert.match(compose, /http:\/\/mailpit:8025\/api\/v1\/messages/);
  const envExample = read("deploy/.env.staging.example");
  const mail = read("backend/mail.js");
  assert.match(envExample, /MAIL_SMTP_HOST="mailpit"/);
  assert.match(envExample, /MAIL_SMTP_ALLOW_INSECURE="true"/);
  assert.match(mail, /process\.env\.NODE_ENV === "staging"/);
  assert.match(mail, /process\.env\.MAIL_SMTP_HOST === "mailpit"/);
  assert.match(deploy, /\$runningOnly = @\("worker-publish", "worker-account-deletion"\)/);
  assert.match(deploy, /\$services = @\("backend", "supabase-ready",[\s\S]*?"web"\)/);
});

test("staging migration setup does not expose secrets in its log output", () => {
  const setup = read("scripts/staging-db-setup.ps1");
  assert.doesNotMatch(setup, /Write-(?:Host|Log).*\$resolvedUrl/i);
  assert.doesNotMatch(setup, /Write-(?:Host|Log).*\$db\.Password/i);
});
