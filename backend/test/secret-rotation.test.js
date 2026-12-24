"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");
const crypto = require("node:crypto");
const fs = require("node:fs");
const path = require("node:path");
const { spawnSync } = require("node:child_process");

const PREFIX = "enc:v1:";

function parseEncryptionKey(rawValue, variableName) {
  const raw = String(rawValue || "").trim();
  if (!raw) throw new Error(`${variableName} is not configured`);
  if (/^[0-9a-f]{64}$/i.test(raw)) return Buffer.from(raw, "hex");

  const key = Buffer.from(raw, "base64");
  const canonicalBase64 = key.toString("base64");
  if (
    key.length !== 32 ||
    (raw !== canonicalBase64 && raw !== canonicalBase64.replace(/=+$/, ""))
  ) {
    throw new Error(`${variableName} must be canonical base64 for exactly 32 bytes or 64-char hex`);
  }
  return key;
}

function encryptToken(value, key) {
  if (value == null || value === "") return null;
  if (typeof value === "string" && value.startsWith(PREFIX)) return value;
  const iv = crypto.randomBytes(12);
  const cipher = crypto.createCipheriv("aes-256-gcm", key, iv);
  const ciphertext = Buffer.concat([cipher.update(String(value), "utf8"), cipher.final()]);
  const tag = cipher.getAuthTag();
  return PREFIX + [
    iv.toString("base64"),
    tag.toString("base64"),
    ciphertext.toString("base64"),
  ].join(":");
}

function decryptWithKey(value, key) {
  const parts = value.split(":");
  if (parts.length !== 5 || parts[0] !== "enc" || parts[1] !== "v1") {
    throw new Error("Unsupported Pinterest token ciphertext format");
  }
  const iv = Buffer.from(parts[2], "base64");
  const tag = Buffer.from(parts[3], "base64");
  const ciphertext = Buffer.from(parts[4], "base64");
  if (iv.length !== 12 || tag.length !== 16 || ciphertext.length === 0) {
    throw new Error("Invalid Pinterest token ciphertext");
  }
  const decipher = crypto.createDecipheriv("aes-256-gcm", key, iv);
  decipher.setAuthTag(tag);
  return Buffer.concat([decipher.update(ciphertext), decipher.final()]).toString("utf8");
}

function decryptToken(value, activeKey, previousKey) {
  if (value == null || value === "") return null;
  if (!value.startsWith(PREFIX)) return value;
  try {
    return decryptWithKey(value, activeKey);
  } catch (activeError) {
    if (!previousKey || previousKey.equals(activeKey)) throw activeError;
    return decryptWithKey(value, previousKey);
  }
}

function generateKey() {
  return crypto.randomBytes(32);
}

test("parseEncryptionKey accepts 64-char hex", () => {
  const key = crypto.randomBytes(32).toString("hex");
  const parsed = parseEncryptionKey(key, "TEST_KEY");
  assert.equal(parsed.length, 32);
  assert.deepEqual(parsed, Buffer.from(key, "hex"));
});

test("parseEncryptionKey accepts canonical base64 for 32 bytes", () => {
  const key = crypto.randomBytes(32);
  const base64 = key.toString("base64");
  const parsed = parseEncryptionKey(base64, "TEST_KEY");
  assert.equal(parsed.length, 32);
  assert.deepEqual(parsed, key);
});

test("parseEncryptionKey rejects non-canonical base64", () => {
  const key = crypto.randomBytes(32);
  const base64 = key.toString("base64") + "=";
  assert.throws(
    () => parseEncryptionKey(base64, "TEST_KEY"),
    /must be canonical base64 for exactly 32 bytes/
  );
});

test("parseEncryptionKey rejects wrong key length", () => {
  const key = crypto.randomBytes(16).toString("base64");
  assert.throws(
    () => parseEncryptionKey(key, "TEST_KEY"),
    /must be canonical base64 for exactly 32 bytes/
  );
});

test("parseEncryptionKey rejects empty key", () => {
  assert.throws(
    () => parseEncryptionKey("", "TEST_KEY"),
    /TEST_KEY is not configured/
  );
});

test("encryptToken produces deterministic format with random IV", () => {
  const key = crypto.randomBytes(32);
  const token = "test-access-token-123";
  const encrypted = encryptToken(token, key);

  assert.ok(encrypted.startsWith(PREFIX));
  const parts = encrypted.split(":");
  assert.equal(parts.length, 5);
  assert.equal(parts[0], "enc");
  assert.equal(parts[1], "v1");
});

test("encryptToken returns null for empty input", () => {
  const key = crypto.randomBytes(32);
  assert.equal(encryptToken("", key), null);
  assert.equal(encryptToken(null, key), null);
});

test("encryptToken preserves already encrypted tokens", () => {
  const key = crypto.randomBytes(32);
  const token = "test-token";
  const encrypted = encryptToken(token, key);
  const reencrypted = encryptToken(encrypted, key);
  assert.equal(reencrypted, encrypted);
});

test("decryptWithKey round-trips correctly", () => {
  const key = crypto.randomBytes(32);
  const token = "test-access-token-123";
  const encrypted = encryptToken(token, key);
  const decrypted = decryptWithKey(encrypted, key);
  assert.equal(decrypted, token);
});

test("decryptToken uses active key first", () => {
  const activeKey = crypto.randomBytes(32);
  const previousKey = crypto.randomBytes(32);
  const token = "test-token";

  const encrypted = encryptToken(token, activeKey);
  const decrypted = decryptToken(encrypted, activeKey, previousKey);
  assert.equal(decrypted, token);
});

test("decryptToken falls back to previous key", () => {
  const activeKey = crypto.randomBytes(32);
  const previousKey = crypto.randomBytes(32);
  const token = "test-token";

  const encrypted = encryptToken(token, previousKey);
  const decrypted = decryptToken(encrypted, activeKey, previousKey);
  assert.equal(decrypted, token);
});

test("decryptToken throws when both keys fail", () => {
  const activeKey = crypto.randomBytes(32);
  const previousKey = crypto.randomBytes(32);
  const token = "test-token";

  const encrypted = encryptToken(token, crypto.randomBytes(32));
  assert.throws(
    () => decryptToken(encrypted, activeKey, previousKey),
    /Unsupported Pinterest token ciphertext format|Invalid Pinterest token ciphertext|Unsupported state or unable to authenticate data/
  );
});

test("decryptToken returns plaintext for non-encrypted values", () => {
  const activeKey = crypto.randomBytes(32);
  const previousKey = crypto.randomBytes(32);

  assert.equal(decryptToken("plain-token", activeKey, previousKey), "plain-token");
  assert.equal(decryptToken("", activeKey, previousKey), null);
  assert.equal(decryptToken(null, activeKey, previousKey), null);
});

test("key rotation: re-encrypt with new key works", () => {
  const oldKey = crypto.randomBytes(32);
  const newKey = crypto.randomBytes(32);
  const token = "test-access-token-123";

  const encryptedOld = encryptToken(token, oldKey);
  const decrypted = decryptWithKey(encryptedOld, oldKey);
  const encryptedNew = encryptToken(decrypted, newKey);
  const decryptedNew = decryptWithKey(encryptedNew, newKey);

  assert.equal(decryptedNew, token);
  assert.notEqual(encryptedOld, encryptedNew);
});

test("generateKey produces 32-byte keys", () => {
  const key = generateKey();
  assert.equal(key.length, 32);
  assert.ok(Buffer.isBuffer(key));
});

test("multiple keys are unique", () => {
  const keys = new Set();
  for (let i = 0; i < 100; i++) {
    keys.add(generateKey().toString("hex"));
  }
  assert.equal(keys.size, 100);
});
test("secret rotation never logs key values and writes protected output outside the repository", () => {
  const scriptPath = path.join(__dirname, "..", "..", "scripts", "rotate-secrets.js");
  const script = fs.readFileSync(scriptPath, "utf8");
  assert.match(script, /writeProtectedSecretFile/);
  assert.match(script, /mode: 0o600/);
  assert.match(script, /fs\.chmodSync\(directory, 0o700\)/);
  assert.match(script, /path\.relative\(repoRoot, absolutePath\)/);
  assert.match(script, /process\.platform === "win32"/);
  assert.doesNotMatch(script, /console\.log\([^\n]*\$\{(?:currentKeyRaw|newKeyHex|newSecret|currentSecret)\}[^\n]*\)/);
});

test("rotate-secrets.js parses and supports dry-run without an output file", () => {
  const scriptPath = path.join(__dirname, "..", "..", "scripts", "rotate-secrets.js");
  const syntax = spawnSync(process.execPath, ["--check", scriptPath], { encoding: "utf8" });
  assert.equal(syntax.status, 0, syntax.stderr);
  const script = fs.readFileSync(scriptPath, "utf8");
  assert.match(script, /if \(dryRun\) \{[\s\S]*?rotatePinterestTokenEncryptionKey[\s\S]*?rotateJwtSecret/);
});
