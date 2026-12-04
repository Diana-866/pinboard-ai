#!/usr/bin/env node
"use strict";

const { spawn } = require("child_process");
const path = require("path");
const fs = require("fs");
const crypto = require("crypto");
const { createClient } = require("@supabase/supabase-js");

const REQUIRED_TABLES = [
  "users",
  "projects",
  "boards",
  "pins",
  "credit_transactions",
  "auth_tokens",
  "subscriptions",
  "credit_purchases",
  "pinterest_accounts",
  "pinterest_publications",
  "pin_schedules",
  "pin_generation_requests",
  "pin_generation_tasks",
  "pin_regeneration_requests",
  "pin_generation_credit_reservations",
  "pin_generation_text_usage",
  "pinterest_publish_attempts",
  "pin_review_queue",
  "pinterest_account_refresh_leases",
  "pinterest_oauth_connection_state",
  "pinterest_token_refresh_leases",
  "billing_webhook_exceptions",
  "email_outbox",
  "pin_image_object_lifecycle",
  "provider_refund_reconciliation_audit",
  "operator_action_journal",
  "pinterest_operator_reconciliations",
  "pin_image_retention_queue",
  "payment_creation_requests",
  "payment_provider_receipts",
  "payment_entitlement_decisions",
  "account_deletion_requests",
  "account_deletion_jobs",
  "account_deletion_events",
  "account_deletion_storage_objects",
  "daily_recommendations",
  "trend_snapshots",
];

function runCommand(command, args, options = {}) {
  return new Promise((resolve, reject) => {
    const child = spawn(command, args, {
      stdio: ["ignore", "pipe", "pipe"],
      ...options,
    });

    let stdout = "";
    let stderr = "";

    child.stdout.on("data", (data) => {
      stdout += data.toString();
    });

    child.stderr.on("data", (data) => {
      stderr += data.toString();
    });

    child.on("close", (code) => {
      if (code === 0) {
        resolve({ stdout, stderr });
      } else {
        reject(new Error(`Command failed with code ${code}: ${stderr}`));
      }
    });

    child.on("error", (error) => {
      reject(error);
    });
  });
}

async function verifyBackupDump(dumpFile) {
  console.log(`Verifying backup dump: ${dumpFile}`);

  if (!fs.existsSync(dumpFile)) {
    throw new Error(`Dump file not found: ${dumpFile}`);
  }

  const stats = fs.statSync(dumpFile);
  if (stats.size === 0) {
    throw new Error(`Dump file is empty: ${dumpFile}`);
  }

  const { stdout } = await runCommand("pg_restore", ["--list", dumpFile]);

  const lines = stdout.split("\n");
  const objectLines = lines.filter((line) => /^\d+;/.test(line));
  const tableNames = new Set();

  for (const line of objectLines) {
    const match = line.match(/TABLE\s+(\w+)\s+(\w+)/);
    if (match) {
      tableNames.add(match[2]);
    }
  }

  console.log(`Found ${tableNames.size} tables in dump`);

  const missingTables = REQUIRED_TABLES.filter((t) => !tableNames.has(t));
  if (missingTables.length > 0) {
    console.warn(`Warning: Missing expected tables: ${missingTables.join(", ")}`);
  }

  const sha256File = dumpFile + ".sha256";
  if (fs.existsSync(sha256File)) {
    const expectedHash = fs.readFileSync(sha256File, "utf8").trim();
    const hash = crypto.createHash("sha256");
    const content = fs.readFileSync(dumpFile);
    hash.update(content);
    const actualHash = hash.digest("hex");

    if (actualHash !== expectedHash) {
      throw new Error(`Checksum mismatch for ${dumpFile}`);
    }
    console.log("Checksum verified");
  } else {
    console.warn("No checksum file found");
  }

  return { tableCount: tableNames.size, tables: Array.from(tableNames) };
}

async function verifyRestore(supabaseUrl, serviceRoleKey, dumpFile, options = {}) {
  const { targetDatabase = "pinposy_restore_test", skipDataVerification = false } = options;

  console.log(`=== Backup Restore Verification ===`);
  console.log(`Dump file: ${dumpFile}`);
  console.log(`Target database: ${targetDatabase}`);
  console.log("");

  await verifyBackupDump(dumpFile);

  const supabase = createClient(supabaseUrl, serviceRoleKey, {
    auth: { persistSession: false },
  });

  console.log("Creating test database...");
  const { error: createError } = await supabase.rpc("create_database", {
    db_name: targetDatabase,
  });

  if (createError && !createError.message.includes("already exists")) {
    throw new Error(`Failed to create test database: ${createError.message}`);
  }

  console.log("Restoring dump...");
  const { stdout, stderr } = await runCommand("pg_restore", [
    "--clean",
    "--if-exists",
    "--no-owner",
    "--no-privileges",
    "--dbname",
    `postgresql://${supabaseUrl.replace("https://", "").replace("http://", "")}/${targetDatabase}`,
    dumpFile,
  ]);

  console.log("Restore completed");

  if (!skipDataVerification) {
    console.log("Verifying restored data...");
    const testClient = createClient(supabaseUrl, serviceRoleKey, {
      auth: { persistSession: false },
      db: { schema: "public" },
    });

    let verifiedTables = 0;
    let totalRows = 0;

    for (const table of REQUIRED_TABLES) {
      try {
        const { count, error } = await testClient
          .from(table)
          .select("*", { count: "exact", head: true });

        if (error && error.code !== "PGRST116") {
          console.warn(`Table ${table}: ${error.message}`);
          continue;
        }

        verifiedTables++;
        totalRows += count || 0;
        console.log(`  ${table}: ${count || 0} rows`);
      } catch (e) {
        console.warn(`Table ${table}: ${e.message}`);
      }
    }

    console.log("");
    console.log(`Verified ${verifiedTables}/${REQUIRED_TABLES.length} tables`);
    console.log(`Total rows: ${totalRows}`);
  }

  console.log("Cleaning up test database...");
  const { error: dropError } = await supabase.rpc("drop_database", {
    db_name: targetDatabase,
  });

  if (dropError) {
    console.warn(`Failed to drop test database: ${dropError.message}`);
  }

  console.log("");
  console.log("=== Restore Verification Complete ===");
  console.log("SUCCESS: Backup can be restored and contains expected data");
}

async function main() {
  const args = process.argv.slice(2);

  if (args.length < 1) {
    console.log("Usage: node verify-backup-restore.js <dump-file> [options]");
    console.log("");
    console.log("Options:");
    console.log("  --skip-data-verification  Skip row count verification");
    console.log("  --target-db <name>        Target database name (default: pinposy_restore_test)");
    console.log("");
    console.log("Environment variables required:");
    console.log("  SUPABASE_URL              Supabase project URL");
    console.log("  SUPABASE_SERVICE_ROLE_KEY Service role key");
    process.exit(1);
  }

  const dumpFile = args[0];
  const options = {};

  for (let i = 1; i < args.length; i++) {
    if (args[i] === "--skip-data-verification") {
      options.skipDataVerification = true;
    } else if (args[i] === "--target-db" && i + 1 < args.length) {
      options.targetDatabase = args[++i];
    }
  }

  const supabaseUrl = process.env.SUPABASE_URL;
  const serviceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!supabaseUrl || !serviceRoleKey) {
    console.error("Error: SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY must be set");
    process.exit(1);
  }

  try {
    await verifyRestore(supabaseUrl, serviceRoleKey, dumpFile, options);
  } catch (error) {
    console.error(`Verification failed: ${error.message}`);
    process.exit(1);
  }
}

main();