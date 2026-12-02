const test = require("node:test");
const assert = require("node:assert/strict");
const {
  toPublicPinterestAccount,
  toDisconnectedPinterestAccount,
  isPinterestReauthRequired,
} = require("../pinterestPublicAccount");

const secretAccount = {
  id: "account-1",
  pinterest_user_id: "pinterest-1",
  username: "sample",
  access_token: "access-secret",
  refresh_token: "refresh-secret",
  refresh_state: "uncertain",
  expires_at: "2026-11-07T12:00:00.000Z",
  user_id: "private-user-id",
};

test("public Pinterest account projection exposes metadata but never credentials", () => {
  const result = toPublicPinterestAccount(secretAccount, Date.parse("2026-11-07T11:00:00.000Z"));
  assert.deepEqual(result, {
    id: "account-1",
    pinterest_user_id: "pinterest-1",
    username: "sample",
    expires_at: "2026-11-07T12:00:00.000Z",
    needs_reauth: true,
  });
  assert.equal("access_token" in result, false);
  assert.equal("refresh_token" in result, false);
  assert.equal("user_id" in result, false);
});

test("expired access token with a refresh token remains recoverable without OAuth reconnect", () => {
  const result = toPublicPinterestAccount({
    ...secretAccount,
    refresh_state: "ready",
    expires_at: "2026-11-07T10:00:00.000Z",
  }, Date.parse("2026-11-07T11:00:00.000Z"));
  assert.equal(result.needs_reauth, false);
});

test("expired access token without a refresh token requires OAuth reconnect", () => {
  const result = toPublicPinterestAccount({
    ...secretAccount,
    refresh_state: "ready",
    refresh_token: null,
    expires_at: "2026-11-07T10:00:00.000Z",
  }, Date.parse("2026-11-07T11:00:00.000Z"));
  assert.equal(result.needs_reauth, true);
});

test("disconnect response projection excludes all token material", () => {
  const result = toDisconnectedPinterestAccount(secretAccount);
  assert.deepEqual(result, { id: "account-1", username: "sample" });
  assert.equal(JSON.stringify(result).includes("access-secret"), false);
  assert.equal(JSON.stringify(result).includes("refresh-secret"), false);
});


test("malformed expiry with a refresh token remains eligible for safe token refresh", () => {
  const result = toPublicPinterestAccount({
    ...secretAccount,
    refresh_state: "ready",
    expires_at: "not-a-date",
  }, Date.parse("2026-11-07T11:00:00.000Z"));
  assert.equal(result.needs_reauth, false);
});

test("malformed expiry without a refresh token requires OAuth reconnect", () => {
  const result = toPublicPinterestAccount({
    ...secretAccount,
    refresh_state: "ready",
    refresh_token: null,
    expires_at: "not-a-date",
  }, Date.parse("2026-11-07T11:00:00.000Z"));
  assert.equal(result.needs_reauth, true);
});

test("missing expiry metadata alone does not invent an expired token state", () => {
  assert.equal(isPinterestReauthRequired({ refresh_state: "ready", expires_at: null }, Date.now()), false);
});

test("a future valid token expiry remains healthy", () => {
  assert.equal(isPinterestReauthRequired({
    refresh_state: "ready",
    expires_at: "2026-11-07T12:00:00.000Z",
  }, Date.parse("2026-11-07T11:00:00.000Z")), false);
});


test("production-issued accounts require reconnect before using Pinterest API Sandbox", () => {
  const account = { ...secretAccount, refresh_state: "ready", api_environment: "production" };
  assert.equal(isPinterestReauthRequired(account, Date.now(), "sandbox"), true);
  assert.equal(toPublicPinterestAccount(account, Date.now(), "sandbox").needs_reauth, true);
});

test("sandbox-issued accounts require reconnect when switching back to production", () => {
  const account = { ...secretAccount, refresh_state: "ready", api_environment: "sandbox" };
  assert.equal(isPinterestReauthRequired(account, Date.now(), "sandbox"), false);
  assert.equal(isPinterestReauthRequired(account, Date.now(), "production"), true);
});

test("legacy accounts without an environment marker remain production credentials", () => {
  const account = { ...secretAccount, refresh_state: "ready" };
  assert.equal(isPinterestReauthRequired(account, Date.now(), "production"), false);
  assert.equal(isPinterestReauthRequired(account, Date.now(), "sandbox"), true);
});
