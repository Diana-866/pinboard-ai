"use strict";

const fs = require("node:fs");

const anonKey = process.env.ANON_KEY;
const serviceRoleKey = process.env.SERVICE_ROLE_KEY;
if (!anonKey || !serviceRoleKey || anonKey.startsWith("<") || serviceRoleKey.startsWith("<")) {
  console.error("Kong config generation requires non-placeholder ANON_KEY and SERVICE_ROLE_KEY.");
  process.exit(1);
}
if (/[\r\n]/.test(anonKey) || /[\r\n]/.test(serviceRoleKey)) {
  console.error("Kong API keys must not contain line breaks.");
  process.exit(1);
}

const templatePath = "/template/kong.yml";
const outputPath = "/output/kong.yml";
const template = fs.readFileSync(templatePath, "utf8");
if (!template.includes("__ANON_KEY__") || !template.includes("__SERVICE_ROLE_KEY__")) {
  console.error("Kong template is missing one or more required key placeholders.");
  process.exit(1);
}
const rendered = template
  .replaceAll("__ANON_KEY__", JSON.stringify(anonKey))
  .replaceAll("__SERVICE_ROLE_KEY__", JSON.stringify(serviceRoleKey));
if (rendered.includes("__ANON_KEY__") || rendered.includes("__SERVICE_ROLE_KEY__")) {
  console.error("Kong config rendering left unresolved placeholders.");
  process.exit(1);
}
fs.writeFileSync(outputPath, rendered, { mode: 0o600 });
fs.chmodSync(outputPath, 0o600);
console.log("Kong declarative configuration generated.");
