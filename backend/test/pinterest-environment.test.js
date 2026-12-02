"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");
const {
  DEFAULT_API_BASE,
  SANDBOX_API_BASE,
  resolvePinterestEnvironment,
  resolvePinterestApiBase,
  resolvePinterestTokenUrl,
} = require("../pinterestEnvironment");

test("Pinterest defaults to its fixed production API host and token URL", () => {
  assert.equal(resolvePinterestEnvironment({}), "production");
  assert.equal(resolvePinterestApiBase({ NODE_ENV: "production" }), DEFAULT_API_BASE);
  assert.equal(resolvePinterestTokenUrl({ NODE_ENV: "production" }), DEFAULT_API_BASE + "/oauth/token");
});

test("Sandbox selects its fixed API and OAuth token endpoints in production", () => {
  const env = { NODE_ENV: "production", PINTEREST_ENV: "sandbox" };
  assert.equal(resolvePinterestEnvironment(env), "sandbox");
  assert.equal(resolvePinterestApiBase(env), SANDBOX_API_BASE);
  assert.equal(resolvePinterestTokenUrl(env), SANDBOX_API_BASE + "/oauth/token");
});

test("an unknown Pinterest environment is rejected rather than defaulted to production", () => {
  assert.throws(() => resolvePinterestApiBase({ NODE_ENV: "production", PINTEREST_ENV: "staging" }),
    /PINTEREST_ENV must be either production or sandbox/);
});

test("a configured arbitrary API host cannot redirect production credentials", () => {
  assert.equal(resolvePinterestApiBase({
    NODE_ENV: "production",
    PINTEREST_ENV: "sandbox",
    PINTEREST_API_BASE_URL: "https://attacker.example/v5",
  }), SANDBOX_API_BASE);
});
