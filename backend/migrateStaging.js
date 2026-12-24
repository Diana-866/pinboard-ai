"use strict";

const fs = require("node:fs");
const path = require("node:path");
const { Pool } = require("pg");

const databaseUrl = process.env.MIGRATION_DATABASE_URL;
if (!databaseUrl) {
  console.error("MIGRATION_DATABASE_URL is required for the migration job.");
  process.exit(1);
}

let targetDatabase;
try {
  targetDatabase = new URL(databaseUrl).pathname.replace(/^\//, "");
} catch {
  console.error("MIGRATION_DATABASE_URL is not a valid PostgreSQL URL.");
  process.exit(1);
}
if (targetDatabase !== "postgres") {
  console.error("Staging migrations must target the shared Supabase database named postgres.");
  process.exit(1);
}

const migrationsDir = path.join(__dirname, "migrations");
const baselinePath = path.join(migrationsDir, "001_baseline.sql");
const pool = new Pool({ connectionString: databaseUrl, max: 1, connectionTimeoutMillis: 10000 });

function readMigrationFiles() {
  if (!fs.existsSync(baselinePath)) throw new Error("Canonical baseline 001 is missing from the image.");
  const files = fs.readdirSync(migrationsDir)
    .filter((name) => name.endsWith(".sql") && /^(\d{3})_/.test(name))
    .map((name) => ({ number: Number(name.slice(0, 3)), name }))
    .filter((item) => item.number >= 10 && item.number <= 169)
    .sort((a, b) => a.number - b.number);
  for (let i = 1; i < files.length; i += 1) {
    if (files[i - 1].number === files[i].number) {
      throw new Error(`Duplicate migration number ${files[i].number}.`);
    }
  }
  return files;
}

async function applyTracked(client, version, filePath, label) {
  const found = await client.query("SELECT 1 FROM public.schema_migrations WHERE version = $1", [version]);
  if (found.rowCount > 0) {
    console.log(`${version} ${label}: already applied`);
    return false;
  }

  const sql = fs.readFileSync(filePath, "utf8");
  await client.query("BEGIN");
  try {
    await client.query(sql);
    await client.query(
      "INSERT INTO public.schema_migrations (version, applied_at) VALUES ($1, NOW())",
      [version]
    );
    await client.query("COMMIT");
  } catch (error) {
    await client.query("ROLLBACK");
    throw error;
  }
  console.log(`${version} ${label}: applied`);
  return true;
}

async function main() {
  const files = readMigrationFiles();
  const client = await pool.connect();
  let locked = false;
  try {
    await client.query("SELECT pg_advisory_lock(2026122401)");
    locked = true;
    await client.query(`
      CREATE TABLE IF NOT EXISTS public.schema_migrations (
        version VARCHAR(10) PRIMARY KEY,
        applied_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
      )
    `);

    let applied = 0;
    if (await applyTracked(client, "001", baselinePath, "canonical baseline")) applied += 1;
    for (const migration of files) {
      const version = String(migration.number).padStart(3, "0");
      const filePath = path.join(migrationsDir, migration.name);
      if (await applyTracked(client, version, filePath, migration.name)) applied += 1;
    }

    const count = await client.query("SELECT count(*)::int AS count FROM public.schema_migrations");
    console.log(`Migration run complete. Newly applied: ${applied}; recorded: ${count.rows[0].count}.`);
  } finally {
    if (locked) {
      await client.query("SELECT pg_advisory_unlock(2026122401)").catch(() => {});
    }
    client.release();
  }
}

main()
  .catch((error) => {
    console.error("Staging migration failed:", error.message);
    process.exitCode = 1;
  })
  .finally(async () => {
    await pool.end();
  });
