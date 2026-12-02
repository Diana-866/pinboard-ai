# AUD-431 — Pinterest disconnected-account empty-token migration side effect

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Implementation commit: 800de7afd05abfa6addd55e71f3b137d13674e2b

## Root cause

decodePinterestAccountRecord ran lazy key migration when an access token was null because the previous condition treated “not encrypted” as “needs migration”. For a disconnected account with both access and refresh tokens absent, the decoder could still enter the migration branch and issue a Supabase update even though no token could be encrypted. That made a read mutate updated_at and could create avoidable optimistic-write races.

The explicit includeDisconnected: true list path also accepted arbitrary non-string token values. An object or array could reach token decoding/encryption rather than being rejected as malformed database state.

## Changes

- Added a needsKeyMigration predicate that is true only for non-empty string token values that are not encrypted with the active key.
- Empty/null token values remain empty and do not cause an UPDATE; non-empty legacy tokens still use the existing lazy key migration.
- Account-row validation accepts only null or string values for optional access/refresh token fields. The disconnected-list mode continues to allow missing tokens, while active-account reads still require a non-empty access token.
- No SQL schema, stored account, encryption algorithm, production environment or external Pinterest behavior was changed.

## Regression coverage

1. includeDisconnected rejects object access-token and array refresh-token values with 503 and makes no updates.
2. Null/empty access and refresh token pairs decode to null and produce zero Supabase calls.
3. Existing tests continue to cover actual legacy token migration, active-account validation and disconnected-account compatibility.

Backend inventory: **1,578 declarations / 190 test files**. The change adds two declarations; inventory file sum is 1,578.

## Commits

| Commit | Scope |
|---|---|
| 800de7afd05abfa6addd55e71f3b137d13674e2b | Decoder, account-row validation, two regressions, inventory |

## Verification and limits

- GitHub source was inspected before changing the predicate and both test files.
- Test additions and inventory totals were statically checked before committing.
- Exact-head GitHub Actions on a follow-up commit is the authoritative runtime result; no local Windows test execution is claimed here.
- The initial full backend run exposed unrelated fixture and documentation-chronology failures; these are recorded in AUD-432.
- No production DB, Supabase project data, Pinterest live API, account OAuth, publish action, Prodamus, real data, DNS, VPS or infrastructure was accessed or changed.

## Remaining

- Complete the post-chronology exact-main backend and PostgreSQL checks.
- Complete optional local Windows focused test run via UA-101.


## Exact-head runtime result

On 77b02003bd94a9089e76ebbac8c8ab66821196f9, backend full npm test passed: 1,583 total, 1,581 passed, 0 failed, 2 skipped. The two regressions in this report were included in that full run. Frontend lint/tests/build and PostgreSQL atomicity/concurrency also passed. Optional Windows execution remains pending under UA-101.
