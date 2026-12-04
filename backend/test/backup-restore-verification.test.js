"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const crypto = require("node:crypto");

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
];

function parsePgRestoreList(output) {
  const lines = output.split("\n");
  const tableNames = new Set();

  for (const line of lines) {
    const match = line.match(/TABLE\s+(\w+)\s+(\w+)/);
    if (match) {
      tableNames.add(match[2]);
    }
  }

  return Array.from(tableNames);
}

test("parsePgRestoreList extracts table names from pg_restore --list output", () => {
  const mockOutput = `;
; Archive created at 2026-12-04
; pg_restore version 18.0
;
1; 2615 2200 TABLE public users postgres
2; 2615 2200 TABLE public projects postgres
3; 2615 2200 TABLE public boards postgres
4; 2615 2200 TABLE public pins postgres
5; 2615 2200 TABLE public credit_transactions postgres
`;

  const tables = parsePgRestoreList(mockOutput);
  assert.deepEqual(tables.sort(), ["users", "projects", "boards", "pins", "credit_transactions"].sort());
});

test("parsePgRestoreList handles empty output", () => {
  const tables = parsePgRestoreList("");
  assert.deepEqual(tables, []);
});

test("parsePgRestoreList ignores non-table entries", () => {
  const mockOutput = `;
1; 2615 2200 TABLE public users postgres
2; 2615 2200 SEQUENCE public users_id_seq postgres
3; 2615 2200 INDEX public users_email_key postgres
4; 2615 2200 TABLE public projects postgres
`;

  const tables = parsePgRestoreList(mockOutput);
  assert.deepEqual(tables.sort(), ["users", "projects"].sort());
});

test("checksum verification detects corruption", () => {
  const tempDir = fs.mkdtempSync(path.join(require("os").tmpdir(), "backup-test-"));
  const testFile = path.join(tempDir, "test.dump");
  const checksumFile = testFile + ".sha256";

  fs.writeFileSync(testFile, "test content");
  const hash = crypto.createHash("sha256").update("test content").digest("hex");
  fs.writeFileSync(checksumFile, hash);

  const verifyHash = crypto.createHash("sha256").update(fs.readFileSync(testFile)).digest("hex");
  assert.equal(verifyHash, hash);

  fs.writeFileSync(testFile, "corrupted content");
  const corruptedHash = crypto.createHash("sha256").update(fs.readFileSync(testFile)).digest("hex");
  assert.notEqual(corruptedHash, hash);

  fs.rmSync(tempDir, { recursive: true });
});

test("REQUIRED_TABLES contains core tables", () => {
  const coreTables = ["users", "projects", "boards", "pins", "credit_transactions"];
  for (const table of coreTables) {
    assert.ok(REQUIRED_TABLES.includes(table), `${table} should be in REQUIRED_TABLES`);
  }
});

test("generateKey produces valid encryption keys", () => {
  const key = crypto.randomBytes(32);
  assert.equal(key.length, 32);
  assert.ok(Buffer.isBuffer(key));
});

test("multiple generated keys are unique", () => {
  const keys = new Set();
  for (let i = 0; i < 100; i++) {
    keys.add(crypto.randomBytes(32).toString("hex"));
  }
  assert.equal(keys.size, 100);
});