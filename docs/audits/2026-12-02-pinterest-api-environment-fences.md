# AUD-436 — Pinterest OAuth and refresh must stay bound to the token's issuing API environment

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Implementation commit: 39f103af3a3892dbc6c705b50995eebdd184de75

## Root causes

### OAuth state did not bind the API environment

The signed OAuth state bound the user, session version, OAuth attempt, generation and browser proof, but not the Pinterest API environment. The consent page remains on Pinterest.com in both environments, while the backend chooses the token host from PINTEREST_ENV. A process/configuration change between link initiation and callback could therefore exchange an authorization code against the other token host.

### Refresh rereads bypassed the account environment fence

resolveAccount validates api_environment, but refreshAccessToken reread the account directly through getAccount after acquiring or waiting for the distributed refresh lease. A concurrent OAuth reconnect could change the row's API environment after the original account snapshot had passed validation.

### Production OAuth unconditionally required the new RPC

The callback unconditionally called commit_pinterest_oauth_attempt_v3. Production deployments that had not yet applied additive migrations 168/169 did not have this RPC, so ordinary production OAuth reconnects could fail while the legacy v2 RPC remained available.

## Changes

- Added apiEnvironment to signed OAuth state and validate it strictly as production or sandbox. The start and callback routes reject states whose issuing environment differs from the current process.
- Added getAccountInCurrentEnvironment; refresh validates its original snapshot and uses the helper for account rereads under the lease and during commit reconciliation. An environment switch detected after lease acquisition aborts before the provider token request.
- OAuth commit tries v3 with the environment marker first. It falls back to v2 only in production and only for explicit function-not-found codes PGRST202 or 42883. The fallback removes p_api_environment. Timeouts, generic DB failures and Sandbox errors never trigger a second credential write.
- No SQL migration, production data, provider credential, deployment variable or live integration was changed by this patch.

## Regression coverage

Four declarations were added:

1. OAuth state carries its issuing API environment and rejects absent/unsupported values.
2. A stale Sandbox state cannot pass production start/callback routes, exchange a token or commit credentials.
3. If the account environment changes after the refresh lease is acquired, refresh aborts without a provider request.
4. Sandbox fails closed when the atomic v3 RPC is absent; production callback scenarios also assert the explicit v3-not-found to v2 fallback.

The existing security-contract test was strengthened to pin the exact missing-function codes and ensure the fallback drops the newer RPC argument.

Backend inventory: 1,594 declarations / 191 test files; per-file count sum equals 1,594.

## Publication and verification boundary

- Published directly to main with parent 2af6b4930c9a2aeae3d4ef62665529cf5ff30ead.
- Implementation SHA: 39f103af3a3892dbc6c705b50995eebdd184de75.
- Reviewed the published diff and the changed state, refresh, OAuth route, regression and inventory files.
- GitHub Actions exact-head lookup returned zero workflow runs from both the commit workflow-runs endpoint and repository /actions/runs?head_sha=... endpoint. No backend Node test PASS is claimed.
- Combined status contains Vercel success only. This is a deployment status, not evidence that backend tests executed.
- Owner-local focused/full Node verification remains pending under UA-102.

## Safety

No production DB, Pinterest live OAuth/API, board creation, pin publication, Prodamus, real user data, DNS, VPS, deployment config or PR #106 branch was touched.
