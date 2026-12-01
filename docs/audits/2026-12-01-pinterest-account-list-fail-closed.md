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
