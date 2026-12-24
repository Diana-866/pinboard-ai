#!/usr/bin/env node
"use strict";

const crypto = require("crypto");
const fs = require("fs");
const path = require("path");
const { createClient } = require("@supabase/supabase-js");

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

function keyToHex(key) {
  return key.toString("hex");
}

function keyToBase64(key) {
  return key.toString("base64");
}

function writeProtectedSecretFile(outputFile, secretPayload) {
  if (process.platform === "win32") {
    throw new Error("Secret rotation output requires POSIX file permissions. Run on the Linux staging host or use an approved password manager.");
  }
  if (!outputFile) throw new Error("--output-file is required for a real secret rotation.");

  const absolutePath = path.resolve(outputFile);
  const repoRoot = path.resolve(__dirname, "..");
  const relativePath = path.relative(repoRoot, absolutePath);
  const isInsideRepository =
    relativePath === "" ||
    (relativePath !== ".." &&
      !relativePath.startsWith(".." + path.sep) &&
      !path.isAbsolute(relativePath));
  if (isInsideRepository) {
    throw new Error("Secret output file must be outside the Git repository.");
  }

  const directory = path.dirname(absolutePath);
  fs.mkdirSync(directory, { recursive: true, mode: 0o700 });
  fs.chmodSync(directory, 0o700);
  fs.writeFileSync(
    absolutePath,
    JSON.stringify({ generatedAt: new Date().toISOString(), ...secretPayload }, null, 2) + "\n",
    { encoding: "utf8", mode: 0o600, flag: "wx" }
  );
  fs.chmodSync(absolutePath, 0o600);
  return absolutePath;
}

async function rotatePinterestTokenEncryptionKey(supabaseUrl, serviceRoleKey, options = {}) {
  const { dryRun = false, batchSize = 100, outputFile } = options;

  const supabase = createClient(supabaseUrl, serviceRoleKey, {
    auth: { persistSession: false },
  });

  const currentKeyRaw = process.env.PINTEREST_TOKEN_ENCRYPTION_KEY;
  const previousKeyRaw = process.env.PINTEREST_TOKEN_ENCRYPTION_KEY_PREVIOUS;

  if (!currentKeyRaw) {
    throw new Error("PINTEREST_TOKEN_ENCRYPTION_KEY is not set");
  }

  const currentKey = parseEncryptionKey(currentKeyRaw, "PINTEREST_TOKEN_ENCRYPTION_KEY");
  const previousKey = previousKeyRaw ? parseEncryptionKey(previousKeyRaw, "PINTEREST_TOKEN_ENCRYPTION_KEY_PREVIOUS") : null;

  const newKey = generateKey();
  const newKeyHex = keyToHex(newKey);
  const newKeyBase64 = keyToBase64(newKey);
  let protectedFile = null;
  if (!dryRun) {
    protectedFile = writeProtectedSecretFile(outputFile, {
      kind: "pinterest-token-key-rotation",
      previousKey: currentKeyRaw,
      newKeyHex,
      newKeyBase64,
    });
    console.log(`Protected key material written outside the repository: ${protectedFile}`);
  }

  console.log("=== Pinterest Token Encryption Key Rotation ===");
  console.log(`Current key: configured`);
  console.log(`Previous key: ${previousKeyRaw ? "configured" : "not configured"}`);
  console.log("New key: generated (value will not be printed)");
  console.log(`Dry run: ${dryRun}`);
  console.log("");

  let offset = 0;
  let totalProcessed = 0;
  let totalReencrypted = 0;
  let totalErrors = 0;

  while (true) {
    const { data: accounts, error } = await supabase
      .from("pinterest_accounts")
      .select("id, user_id, access_token, refresh_token")
      .range(offset, offset + batchSize - 1);

    if (error) {
      throw new Error(`Failed to fetch pinterest_accounts: ${error.message}`);
    }

    if (!accounts || accounts.length === 0) {
      break;
    }

    for (const account of accounts) {
      totalProcessed++;
      let needsUpdate = false;
      const updates = {};

      try {
        const decryptedAccess = account.access_token
          ? decryptToken(account.access_token, currentKey, previousKey)
          : null;
        const decryptedRefresh = account.refresh_token
          ? decryptToken(account.refresh_token, currentKey, previousKey)
          : null;

        if (decryptedAccess) {
          const reencryptedAccess = encryptToken(decryptedAccess, newKey);
          if (reencryptedAccess !== account.access_token) {
            updates.access_token = reencryptedAccess;
            needsUpdate = true;
          }
        }

        if (decryptedRefresh) {
          const reencryptedRefresh = encryptToken(decryptedRefresh, newKey);
          if (reencryptedRefresh !== account.refresh_token) {
            updates.refresh_token = reencryptedRefresh;
            needsUpdate = true;
          }
        }

        if (needsUpdate) {
          totalReencrypted++;
          if (!dryRun) {
            const { error: updateError } = await supabase
              .from("pinterest_accounts")
              .update(updates)
              .eq("id", account.id);

            if (updateError) {
              console.error(`Failed to update account ${account.id}: ${updateError.message}`);
              totalErrors++;
            }
          }
        }
      } catch (decryptError) {
        console.error(`Failed to decrypt tokens for account ${account.id}: ${decryptError.message}`);
        totalErrors++;
      }
    }

    offset += batchSize;
    console.log(`Processed ${totalProcessed} accounts, re-encrypted ${totalReencrypted}, errors ${totalErrors}`);
  }

  console.log("");
  console.log("=== Rotation Summary ===");
  console.log(`Total accounts processed: ${totalProcessed}`);
  console.log(`Tokens re-encrypted: ${totalReencrypted}`);
  console.log(`Errors: ${totalErrors}`);
  console.log("");

  if (!dryRun && totalReencrypted > 0) {
    console.log("=== Next Steps ===");
    console.log("1. Set the new key as PINTEREST_TOKEN_ENCRYPTION_KEY.");
    console.log("2. Keep the old key as PINTEREST_TOKEN_ENCRYPTION_KEY_PREVIOUS.");
    console.log("3. Restart the backend and verify token decryption before removing the previous key.");
    console.log("4. Import the protected output file into your password manager, then securely delete the temporary file.");
    console.log(`Accounts re-encrypted: ${totalReencrypted}`);
  } else if (!dryRun && totalReencrypted === 0 && totalErrors === 0 && protectedFile) {
    fs.unlinkSync(protectedFile);
    console.log("No encrypted tokens required rotation; temporary key file removed.");
  } else if (dryRun) {
    console.log("=== Dry Run Complete ===");
    console.log("No changes were made. Run without --dry-run to perform the rotation.");
  } else {
    console.log("=== No Changes Needed ===");
    console.log("All tokens are already encrypted with the current key.");
  }

  return { totalProcessed, totalReencrypted, totalErrors, protectedFile };
}

async function rotateJwtSecret(supabaseUrl, serviceRoleKey, options = {}) {
  const { dryRun = false, outputFile } = options;

  const supabase = createClient(supabaseUrl, serviceRoleKey, {
    auth: { persistSession: false },
  });

  const currentSecret = process.env.JWT_SECRET;
  if (!currentSecret) {
    throw new Error("JWT_SECRET is not set");
  }

  const newSecret = crypto.randomBytes(48).toString("base64");
  const protectedFile = dryRun ? null : writeProtectedSecretFile(outputFile, {
    kind: "jwt-secret-rotation",
    previousSecret: currentSecret,
    newSecret,
  });
  if (protectedFile) console.log(`Protected JWT material written outside the repository: ${protectedFile}`);

  console.log("=== JWT Secret Rotation ===");
  console.log("Current secret: configured");
  console.log("New secret: generated (value will not be printed)");
  console.log(`Dry run: ${dryRun}`);
  console.log("");

  if (!dryRun) {
    console.log("=== Next Steps ===");
    console.log("1. Set the new secret as JWT_SECRET and keep the old secret in JWT_SECRET_PREVIOUS during transition.");
    console.log("2. Restart services and verify authentication; existing sessions will be invalidated.");
    console.log("3. Import the protected output file into your password manager, then securely delete the temporary file.");
  } else {
    console.log("=== Dry Run Complete ===");
    console.log("No changes were made. Run without --dry-run to perform the rotation.");
  }

  return { protectedFile };
}

async function main() {
  const args = process.argv.slice(2);
  const command = args[0];
  const dryRun = args.includes("--dry-run");
  const outputIndex = args.indexOf("--output-file");
  const outputFile = outputIndex >= 0 ? args[outputIndex + 1] : process.env.PINPOSY_SECRET_OUTPUT_FILE;

  if (outputIndex >= 0 && !outputFile) throw new Error("--output-file requires a path.");
  if (!dryRun && !outputFile) throw new Error("A real rotation requires --output-file pointing outside the repository.");
  if (!dryRun && process.platform === "win32") throw new Error("Run real secret rotation on Linux so output-file permissions can be enforced.");

  const supabaseUrl = process.env.SUPABASE_URL;
  const serviceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!supabaseUrl || !serviceRoleKey) {
    console.error("Error: SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY must be set");
    process.exit(1);
  }

  try {
    switch (command) {
      case "pinterest-token-key":
        await rotatePinterestTokenEncryptionKey(supabaseUrl, serviceRoleKey, { dryRun, outputFile });
        break;
      case "jwt-secret":
        await rotateJwtSecret(supabaseUrl, serviceRoleKey, { dryRun, outputFile });
        break;
      case "all": {
        if (dryRun) {
          await rotatePinterestTokenEncryptionKey(supabaseUrl, serviceRoleKey, { dryRun: true });
          console.log("");
          await rotateJwtSecret(supabaseUrl, serviceRoleKey, { dryRun: true });
          break;
        }
        const basePath = path.resolve(outputFile);
        const directory = path.dirname(basePath);
        const baseName = path.basename(basePath, path.extname(basePath));
        await rotatePinterestTokenEncryptionKey(supabaseUrl, serviceRoleKey, {
          dryRun: false,
          outputFile: path.join(directory, baseName + ".pinterest.json"),
        });
        console.log("");
        await rotateJwtSecret(supabaseUrl, serviceRoleKey, {
          dryRun: false,
          outputFile: path.join(directory, baseName + ".jwt.json"),
        });
        break;
      }
      default:
        console.log("Usage: node rotate-secrets.js <command> [--dry-run] [--output-file /secure/path/rotation.json]");
        console.log("");
        console.log("Commands:");
        console.log("  pinterest-token-key  Rotate PINTEREST_TOKEN_ENCRYPTION_KEY");
        console.log("  jwt-secret           Rotate JWT_SECRET (invalidates all sessions)");
        console.log("  all                  Rotate both keys");
        console.log("");
        console.log("Options:");
        console.log("  --dry-run            Show what would be done without making changes");
        console.log("  --output-file PATH   Write key material to a mode-0600 file outside the repository");
        process.exit(1);
    }
  } catch (error) {
    console.error(`Error: ${error.message}`);
    process.exit(1);
  }
}

main();