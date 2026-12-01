# AUD-430 — Pinterest account-list response must fail closed (2026-12-01)

## Scope and baseline

- Repository: `Diana-866/pinboard-ai`
- Target branch: `main`
- Baseline main HEAD before this change: `1831dfc29ef50e79f16578ee7c2b782198679acd` (documentation-only).
- Implementation was made directly on `main`; no side branch or worktree was created.
- Latest code/test commit in this change set: `61ee7862ee6aaac3c319ffb104953ab3c0aeaae8`.

## Defect and root cause

`backend/pinterest.js#getAccounts` previously awaited the PostgREST query and returned:

```js
return Promise.all((data || []).map(decodeAccountRecord));
```

A successful but malformed PostgREST envelope with `data: null` was therefore converted into a valid empty account list. Callers such as `resolveAccount` and legacy schedule-account recovery could report that Pinterest was not connected even though the database had not supplied a valid account list. This concealed a data-access failure as a user state.

A non-array object could fail later with a generic `map is not a function`, rather than a deliberate service-unavailable response.

## Change

- Require the awaited PostgREST result to be a non-array object.
- Preserve and throw a returned database error before validating the data field.
- Require `data` to be an array; malformed successful envelopes now raise HTTP 503.
- Keep a valid empty array as the legitimate “no connected accounts” result.
- Do not alter OAuth credentials, account rows, external Pinterest calls, database schema or production configuration.

## Regression coverage

Three declarations were added to `backend/test/pinterest-refresh.test.js`:
1. Null envelope, null data and object-valued data are rejected with HTTP 503.
2. A returned database error is preserved by identity.
3. A valid empty array remains accepted.

The inventory was updated from 1,567 to 1,570 declarations across 190 files. Static recomputation from the committed JSON produced 1,570, matching the declared total.

## Commits and file SHAs

| Commit | Path | Blob SHA |
|---|---|---|
| `67191edb24c1a5bab85c2f3bc4c89f7ef7bf61e3` | `backend/pinterest.js` | `d1d8c4ba5635c89c97bcb467207672d567708033` |
| `5c3f43e5bfb1b38aa8bd290c1ba8248a712baa10` | `backend/test/pinterest-refresh.test.js` | `2233e4786b0513f947e079668e783633cc4b64b5` |
| `61ee7862ee6aaac3c319ffb104953ab3c0aeaae8` | `backend/test/test-inventory.json` | `f97b2644fc985e5bc8066545f34f5bfcdd39bc9a` |

## Verification performed

- Re-fetched all three changed files from GitHub `main` after the writes.
- Static assertions confirmed the production fallback is absent and the explicit array guard is present.
- Static assertions confirmed all three regression cases and the test-double response injection are present.
- Recomputed the inventory: 190 files, 1,570 declarations, sum of per-file counts 1,570.
- Exact-head combined GitHub status for `61ee7862ee6aaac3c319ffb104953ab3c0aeaae8` returned no status entries; no workflow runs were returned for that SHA.
- **Runtime tests have NOT been run in this environment.** No test PASS is claimed. Owner-side focused and full-suite commands are recorded in UA-101.

## Safety boundary

No production database, PIN_TRIAL, Supabase project, Pinterest account/API, Prodamus, DNS, VPS, deployment, storage objects or real user data were accessed or changed.

## Remaining work

- Run focused Pinterest refresh/account-list tests locally, then the full backend suite; capture exact exit codes and output.
- If both pass, update the evidence in `docs/PROJECT_STATE.md` and close UA-101.
- Continue the next independent code review after runtime evidence is available; do not merge PR #106 as part of this change.

## AUD-430 follow-up — single-account lookup envelope

A second read path in the same module had the related defect: `getAccount` destructured the result of `.maybeSingle()` without validating the envelope. A malformed success with missing/undefined `data` could be decoded as a missing row; malformed non-object data could be spread into a nonsensical account record. The valid `data: null` result must remain a legitimate “account not found” outcome.

- Added explicit envelope validation and required `data` to be either `null` (valid no-row result) or a non-array object.
- Returned DB errors are still propagated unchanged; malformed envelopes/data return HTTP 503.
- Added two more regressions: malformed single-account envelopes/data and valid missing-row → HTTP 404.
- Updated the test inventory to **1,572 declarations** across 190 files; per-file sum recomputed as 1,572.

Additional commits and blob SHAs:

| Commit | Path | Blob SHA |
|---|---|---|
| `e8284c1bd64732c1d3c51b80bb3ff5b65b7b8b71` | `backend/pinterest.js` | `3f36203958385b370f88d0d3aa026456c48204ba` |
| `d7c8ae9f74f9a2afeb375339d8fae3bb7b36504b` | `backend/test/pinterest-refresh.test.js` | `4a9eaa5f97bf6217a53a1217340199fba3ac9c75` |
| `251e19f8fc5f93d8ebdfcc9971b8b08ef6f6c1a7` | `backend/test/test-inventory.json` | `510279108dc90500176bca0593b14134d0cbae2a` |

The total change now covers both list and single-row Pinterest account reads. Runtime verification remains pending; UA-101 is updated to expect five new regression declarations and the 1,572-declaration inventory.

## Chronology-guard compatibility

The repository's `documentation-integrity.test.js` requires every implementation/test commit after the `before-finish` boundary to be named in `docs/PLAN_14_DAYS.md` or the legacy chronology appendix. All six AUD-430 implementation/test/inventory SHAs have therefore been added to the plan, with their purpose and the runtime-verification boundary. This is a documentation-integrity prerequisite, not a claim that the guard has been executed successfully.

## AUD-430 follow-up — validate account row identity and credentials

Envelope validation alone was not sufficient: a structurally valid array/object could still contain `null`, an empty object, a row belonging to a different user/account, or a row without an access token. Such data must not be decoded and treated as an authenticated Pinterest account.

- Added `hasValidPinterestAccountRow` and apply it to every list row and the single-row lookup.
- Require non-empty account ID, matching `user_id`, matching requested account ID when supplied, and a non-empty string access token.
- Malformed rows now fail with HTTP 503 before decoding. Valid disconnected/missing-row semantics remain unchanged; the list query still controls whether disconnected rows are included.
- Added three regressions: malformed/cross-user/tokenless list rows; valid list row is decoded; malformed/mismatched/tokenless single row is rejected.
- Inventory is now **1,575 declarations** across 190 files; per-file sum is 1,575.

Additional commits and blob SHAs:

| Commit | Path | Blob SHA |
|---|---|---|
| `11aaf88389b2ab0fb77d3594e380a013547e173e` | `backend/pinterest.js` | `dc685d78b5dda928cb6ca97a5c742f3373fccdb6` |
| `26ccfc3cb538e874cde5500687f2b3bdff51a0b2` | `backend/test/pinterest-refresh.test.js` | `75df2e60507b7f9c380e4340408a34a5fdbf67a8` |
| `a90396e3586f4c5ca77d20f4f0f6ff8830ada270` | `backend/test/test-inventory.json` | `e167e01fb1e4c59662692e8fc99cca61b541b520` |

The focused UA-101 test-name pattern covers all eight new regression declarations. Runtime verification remains pending.

## AUD-430 compatibility follow-up — disconnected account inventory

The row validator initially required a non-empty access token for every list response. That is correct for the default active-account lookup, whose query explicitly filters out null tokens, but would incorrectly reject the documented `includeDisconnected: true` mode, where a disconnected row may legitimately have no token.

- Made the access-token requirement conditional: active-account list reads and single-account lookups require a non-empty token; explicit `includeDisconnected: true` list reads do not.
- Account ID and owner identity are still required in both modes.
- Added a regression proving a disconnected row with null access/refresh tokens remains listable when `includeDisconnected: true`.
- Final inventory: **1,576 declarations / 190 files**; per-file sum is 1,576.

Additional commits and blob SHAs:

| Commit | Path | Blob SHA |
|---|---|---|
| `a4621f8efd7440283b245141754349252fddb705` | `backend/pinterest.js` | `c50d009b19f765f8ae786e02848f47435cd95859` |
| `45a3f449f694e315c5aaad3cb59d1948e3bfd936` | `backend/test/pinterest-refresh.test.js` | `6d9a8ab56cd185883a61543096fe0e4cb264647e` |
| `f63aaa4a260be8bc1704dd462ae0b604e78957dd` | `backend/test/test-inventory.json` | `1fb231e27811157b97e02c69db790f387fd44f07` |

AUD-430 now contains nine new regression declarations. UA-101 remains pending runtime verification.
