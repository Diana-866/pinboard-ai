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

test("Pinterest defaults to the fixed production API host", () => {
  assert.equal(resolvePinterestEnvironment({}), "production");
  assert.equal(resolvePinterestApiBase({ NODE_ENV: "production" }), DEFAULT_API_BASE);
  assert.equal(resolvePinterestTokenUrl({ NODE_ENV: "production" }), `${DEFAULT_API_BASE}/oauth/token`);
});

test("sandbox selects the fixed sandbox API and OAuth token endpoints in production", () => {
  const env = { NODE_ENV: "production", PINTEREST_ENV: "sandbox" };
  assert.equal(resolvePinterestEnvironment(env), "sandbox");
  assert.equal(resolvePinterestApiBase(env), SANDBOX_API_BASE);
  assert.equal(resolvePinterestTokenUrl(env), `${SANDBOX_API_BASE}/oauth/token`);
});

test("an unknown Pinterest environment is rejected instead of silently using production", () => {
  assert.throws(
    () => resolvePinterestApiBase({ NODE_ENV: "production", PINTEREST_ENV: "staging" }),
    /PINTEREST_ENV must be either production or sandbox/
  );
});

test("a custom API URL cannot redirect production credentials away from Pinterest", () => {
  assert.equal(
    resolvePinterestApiBase({
      NODE_ENV: "production",
      PINTEREST_ENV: "sandbox",
      PINTEREST_API_BASE_URL: "https://attacker.example/v5",
    }),
    SANDBOX_API_BASE
  );
});
