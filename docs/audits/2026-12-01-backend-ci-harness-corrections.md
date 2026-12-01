# AUD-425 — Backend CI failures: inventory, checkout history, port allocation and PostgreSQL roles

**Date:** 2026-12-01  
**Initial failing code/test HEAD:** `b94e709443996c11e6cf5049958bf66480022442`  
**Current code/test HEAD at report creation:** `8ae1f945b9950bfe6d2d11bbfb2c4c453e450640`

## Initial evidence

GitHub Actions run `46711823234` (Persisted boards integration checks) completed with frontend PASS and backend FAIL. Backend output: 1,567 Node subtests, 1,561 passed, 3 failed, 3 skipped. Three distinct failures were identified:

1. `test-inventory.test.js`: actual declaration count was 1,562 while the inventory baseline recorded 1,560. The existing `ai-provider-base.test.js` contained five declarations while its inventory entry was three. The initial AUD-424 inventory adjustment had failed to account for those two pre-existing declarations.
2. `documentation-integrity.test.js`: eight referenced commit IDs were all confirmed to exist through the GitHub API and to be ancestors of main. The workflow used the default shallow checkout, so `git cat-file -e` could not see those historical commit objects.
3. `api-authenticated-reads.test.js`: one child backend exited before the listen callback; output showed startup diagnostics followed by an uncaught `Error`. The harness selected a random port from a shared 2,000-port range, making cross-process port collision the leading explanation. The exact error code was not visible in the initial log.

Separately, PostgreSQL run `46711823274` failed during migration 039 with the explicit error `role "anon" does not exist`. The disposable service was a plain PostgreSQL instance, not a Supabase cluster, but the migration correctly revokes privileges from Supabase roles.

## Corrections published directly to main

| Commit | Change |
|---|---|
| `f72e866fe41174b901ea7a20e900db89c4bf2b83` | Reconcile the inventory to 1,562 declarations and correct `ai-provider-base.test.js` from 3 to 5 |
| `bcc77d76a086305cc162d1752343f331b603c350` | Allocate a loopback port through the OS instead of choosing from a shared random range |
| `b130d39f3e786988865fe2ddda69760a81beb164`, `8f5727689b93691b432ace8af1ddcb3fbfe2edf6`, `0a9ea3f1eeaa47f0a5908bb5b98d53e8a6f8ede7` | Set `fetch-depth: 0` on backend workflow checkouts so commit-history integrity checks can inspect the main ancestry |
| `3335c4f62bbc70e4743370327856aa30a5d5a56e` | Provision `anon`, `authenticated` and `service_role` as non-login roles in the disposable PostgreSQL service; extend the atomic workflow through migrations 162–167 |
| `b6ede6480d83b46a0c521a61aeb3288c618d225f` | Align the upgrade-fixture comment with workflow role provisioning |
| `d2c2513f858e8e871a0d7bd59ada1bf0ccdc1a39` | Extend the Windows disposable PostgreSQL replay guard to the complete 010–167 chain (158 migrations) |
| `58e174ccb2a9d27175445d1a29a830a7cb550372`, `68a9e963026d9566c036e1ddfdc4e976701a8bd6` | Update CI runner contract and canonical migration-chain tests to require 010–167 |
| `9768d636c41054afd543f1ed8a07391bba3019a6`, `2e4d938d474f1d197e88b20cd86a9e5c1dc06f24` | Safely expose `EADDRINUSE` as an allowlisted diagnostic code and assert it without logging error text |
| `a97c7abd4a02e7f2d47e0a126037498a2ad6038d` | Add a regression test proving Supabase roles are provisioned before the PostgreSQL upgrade fixture |
| `8ae1f945b9950bfe6d2d11bbfb2c4c453e450640` | Update inventory to 1,563 declarations / 190 files after adding the role-provisioning regression test |

The OS-assigned port reduces the collision class but is not a mathematical reservation after the probe socket closes; the fresh CI result remains the acceptance test. Safe logging now makes an actual `EADDRINUSE` visible as a static code without exposing the raw message.

## Verification status

- Static re-fetch confirmed workflow role setup precedes the fixture, migrations 162–167 are included, Windows replay and contract tests target 010–167, and the inventory says 1,563 declarations / 190 files.
- GitHub run `46713030226` (Persisted boards integration checks) and `46713029950` (Atomic payment fulfillment integration) were queued on exact HEAD `8ae1f945b9950bfe6d2d11bbfb2c4c453e450640` at report time. No final PASS is claimed.
- Earlier runs after partial fixes are not acceptance for final HEAD. Run IDs and conclusions are preserved in the GitHub Actions UI.
- No production database, production data, payment, Pinterest API, Storage, DNS or deployment was touched.

## Remaining acceptance

1. Wait for both exact-HEAD runs above and inspect every failed job log. Backend, frontend and PostgreSQL atomicity must all complete successfully.
2. If any run fails, fix the actual cause, add/adjust a regression test, update the inventory and rerun on the new exact HEAD.
3. Confirm the migration runner applies 010–167 in the disposable local verification cluster only when the owner runs UA-098/099; this session did not connect to any database.

## Further CI evidence and correction — disposable concurrency database option

A later atomicity run (`46713029950`) reached the disposable concurrency suite and failed because PostgreSQL's `createdb` rejected `-d postgres` (`invalid option -- 'd'`). The runner was corrected to use the supported `--maintenance-db=postgres` option for both `createdb` and `dropdb` (`6a65708e306545faa98947d0abd0a05996597a3b`). Regression assertions were added. Two successive runs exposed only over-escaped test regexes, not a failure in the shell commands; those assertions have been replaced with exact command-string checks and exact isolation-string checks:
- `3d05d09aa3d79ef510cb0d4bdfc17dcf4e9750d6` and `78e978135cbeede165d9b3018fd454435761230f` — initial regex-based contract assertions.
- `e690cba9aeef39fda39a81a9a0f9f1e13b13ff80` — corrected createdb assertion, but two other over-escaped assertions remained.
- `422524326723ddfd99f920aee9554e58368cefcf` — replaced createdb regex with exact command assertion.
- `8eeb91ca98c462e16f96392c0f77e11105bdbb10` — replaced the remaining over-escaped database-name/cleanup regexes with exact string assertions.

The newest Actions runs on code/test HEAD `8eeb91ca98c462e16f96392c0f77e11105bdbb10` are `46714356167` (Persisted boards integration checks) and `46714356061` (Atomic payment fulfillment integration); both were queued when this addendum was written. No final green status is claimed.

## Further CI evidence and correction — Docker service bridge address

Atomicity run `46714356061` reached the concurrency suite but the shared guard rejected the PostgreSQL server address `172.18.0.2/32`. The workflow connects to its PostgreSQL service through loopback port forwarding, but PostgreSQL reports the server-side Docker bridge address. The guard previously accepted only a loopback *server* address, which is too strict for this isolated service-container topology.

The correction keeps `PGHOST` strictly loopback and changes the server-address check to:
- normalize `inet_server_addr()` with PostgreSQL `host()` (removes the `/32` mask);
- accept a private `172.16.0.0/12` bridge address only when `PINPOSY_ALLOW_DOCKER_BRIDGE=1` is explicitly set;
- set that opt-in only on the GitHub Actions disposable concurrency step;
- continue to reject all other non-loopback server addresses and keep the unique disposable-database guard.

Commits: `92657b3f22c1582e85a5cde356f19ebf3f4fa27d` (private bridge allowlist), `bb022a5c2efdd11b8b6f489f861db73762301171` (CI-only opt-in), `afe4f7cd4df3e01e3d688f25ed67fc58b01dd0ed` (initial regression), `fdf671531740afc70e13f0ba83a81e41aaac0ebf` and `13f87041398c56a945908a9211547b1bc64ec87e` (assertion corrections).

The newest runs on code/test HEAD `6bf2fff8052279a090bad5b1bc443fe57c162996` are `46714948609` (Atomic payment fulfillment integration) and `46714948557` (Persisted boards integration checks). They were in progress/queued at the time of this addendum; no final PASS is claimed.

## Further CI evidence and correction — fixed password-reset token fixture collision

Atomicity run `46715824697` progressed through schema replay, role provisioning, SQL integration fixtures and the disposable database guard. It then failed in `auth-recovery-concurrency.sh` because the script used the constant SHA-256-shaped token hash `aaaa…aaaa`; the cloned integration database already contained that unique `auth_tokens.token_hash` value. This is a test-fixture collision, not evidence of a production token-rotation defect: the script creates a fresh random user but reused a global fixed token hash.

The fixture now derives `TOKEN_HASH` as SHA-256 of the newly generated `USER_ID`, yielding a valid 64-character hash unique to that test user. The contract test rejects the old fixed-hash expression:
- `12cddae5ba4921dcf595ba6eccc616a54212cd82` — derive token hash from unique fixture user.
- `c85bfcf42d1856f3bb7a4fa74fa8e950ed2fe91b` — assert the concurrency fixture uses a user-derived hash.
- `71d47f533e78d5e275cdf2547b57dd1b82a0a1e6` — document fixture isolation beside the workflow step and trigger a fresh CI run.

Newest Actions runs on code/test HEAD `71d47f533e78d5e275cdf2547b57dd1b82a0a1e6`: `46716232359` (Persisted boards integration checks) and `46716232329` (Atomic payment fulfillment integration), queued at report time. No final PASS is claimed.

## Latest backend and PostgreSQL evidence

- PostgreSQL atomicity run `46716979270` completed **successfully** on code/test HEAD `60128eae23684e4baf57ad999382030c29f5a76f`. The workflow replayed migrations 010–167, ran the SQL integration fixtures and completed the disposable concurrency suite. The earlier run `46716232329` also logged all ten concurrency scenarios as passed, including password reset, email verification, subscription activation, duplicate credit webhook, account deletion, generation claim fencing, OAuth callback/disconnect and Pinterest schedule claim races.
- Backend run `46716979329` on the same HEAD completed with frontend PASS and backend FAIL in the documentation chronology guard. The inventory test had been reconciled; the remaining chronology failure listed nine older main commits after the `before-finish` boundary that had not yet been named in the plan. Their full SHAs and reasons are now added to `docs/PLAN_14_DAYS.md`; the chronology matcher now explicitly accepts both short and full SHA references and has a regression test.
- The backend workflow's following E2E step had not yet been reached in that run. Inspection found `test/e2e-email-verify.js` called `auth.register` without the newly mandatory `termsAccepted=true` argument. Updated all three E2E registration flows to provide the explicit consent value; no production consent policy was weakened.
- Newest runs on code/test HEAD `f66d46bc16673445364fcd0b141e98113b6fdc18`: `46717610889` (Persisted boards integration checks) and `46717611382` (Atomic payment fulfillment integration) were queued. These are the current acceptance runs; no final backend PASS is claimed until they finish.

## Further chronology reconciliation and checkout hardening

Backend run `46717610889` on `f66d46bc16673445364fcd0b141e98113b6fdc18` passed frontend and all backend checks except the chronology guard. It identified nine more earlier commits after the `before-finish` boundary; these are now recorded in `docs/PLAN_14_DAYS.md` with their full SHAs and reasons. The full-SHA matcher regression remains in place.

The same run's full backend test phase stopped before the email E2E script because of the chronology failure. The E2E consent calls were already corrected in `c70e40abb9486bfaa4bcac242a4115ca20819312`; the next full backend run will execute that script.

The backend test checkout now sets `persist-credentials: false` while retaining `fetch-depth: 0`. This keeps the full local Git history needed by integrity tests without leaving the workflow token in the checkout's Git configuration. Commit: `e54417979f538bde91bed28f125880aff1bea64f`.

PostgreSQL atomicity run `46717611382` completed **successfully** on `f66d46bc16673445364fcd0b141e98113b6fdc18`; backend run `46717610889` failed only at chronology. New exact-head runs on `e54417979f538bde91bed28f125880aff1bea64f`: `46718224353` (Persisted boards integration checks) and `46718224670` (Atomic payment fulfillment integration) were queued. No final backend PASS is claimed.

## Exhaustive chronology preflight

The GitHub compare API was paged across all **750 commits** after the audit's `SESSION_BASE` boundary. The active plan now contains the full SHA and original subject for every non-documentation implementation/test commit that was absent from the older audit chronology (including the 47 additional commits surfaced in the final pass). The documentation-integrity matcher accepts both abbreviated and full SHA entries and has a dedicated regression test. This is a reconciliation of existing history; no code behavior was changed by these historical entries.

Current code/test HEAD `d1017b78af3d3d94afef983f8862fa1602699cce`; exact-head runs `46719206965` (Persisted boards integration checks) and `46719207118` (Atomic payment fulfillment integration) were queued. These are the current acceptance runs. The previous run `46718756921` is expected to fail because it checked out before the final 47 entries were appended.

### Final exhaustive preflight result

On code/test HEAD `d1017b78af3d3d94afef983f8862fa1602699cce`, a fresh three-page GitHub comparison covered **750 commits** after `SESSION_BASE`. Every non-documentation implementation/test commit was found either in the audit chronology or in `docs/PLAN_14_DAYS.md`: **0 missing commits**. This matches the full-history chronology guard's acceptance contract. The exact-head Actions run remains the final runtime acceptance.

## Email-verification E2E: migration 164 login-lockout mock

Backend run `46719206965` passed the full 1,567-declaration backend suite and the chronology/inventory guards, then failed in `test/e2e-email-verify.js`. The fake Supabase adapter returned `unknown RPC` for migration 164 functions (`login_lock_state`, `record_failed_login`, `clear_login_failures`), causing the fail-closed 503 path and leaving the E2E assertion without `details.code`. The E2E is about email verification, not lockout, so its mock now returns a deterministic unlocked state and implements the three lockout RPC contracts (plus the admin reset RPC shape) without changing production code or weakening lockout behavior.

- `bc43ee52be70d4ccfc2fa2b1548945b67e3195d8` — add the migration 164 login-lockout RPC mock to the email verification E2E.
- Current exact-head runs: `46719849366` (Persisted boards integration checks) and `46719849407` (Atomic payment fulfillment integration), queued/in progress on `bc43ee52be70d4ccfc2fa2b1548945b67e3195d8`. No final backend PASS claimed.

## Email E2E: align assertions with fragment-based token links and idempotent API contract

Backend run `46719849366` passed the 1,567-declaration `npm test` suite and executed the email-verification E2E. After the login-lockout RPC mock was added, the E2E completed 47 checks and exposed three stale expectations:
1. It expected `?token=` query strings, while both verification and password-reset links deliberately use `#token=` fragments. This keeps the raw token out of HTTP request paths/referrer logs.
2. It expected `applyVerification` to return an `already` field on a repeated click, while the public contract intentionally returns only `{ ok: true }` for an idempotently confirmed account.

Updated the E2E assertions to match the implemented fragment-based URL and stable idempotent return contract; no production URL or API behavior was changed. Commit: `7d9714b549d29b31fe38861c8b8744d5fcc8463b`.

Current exact-head runs on `7d9714b549d29b31fe38861c8b8744d5fcc8463b`: `46720487177` (Persisted boards integration checks) and `46720487295` (Atomic payment fulfillment integration) are in progress. No final backend PASS claimed.

### Final chronology preflight on 2026-12-01

- Compared all 750 commits after `SESSION_BASE` in three GitHub API pages against the audit chronology and current plan.
- Result: **0 missing non-documentation implementation/test commits**. The current plan at `0c5dbc708fca4efd1a46211481ba44f5b388ba7e` contains the 7d971 E2E assertion fix and all earlier code changes.

## Final exact-main acceptance — 2026-12-01

<badge>PASS</badge> Both required GitHub Actions workflows completed successfully on code/test HEAD `7d9714b549d29b31fe38861c8b8744d5fcc8463b`:

- **Persisted boards integration:** run `46720487177` — frontend PASS; backend PASS. Backend Node test runner: 1,572 tests, 1,570 passed, 0 failed, 2 skipped, 93.63 seconds. The email-verification E2E completed 50 passed, 0 failed.
- **Atomic payment fulfillment / PostgreSQL:** run `46720487295` — PASS. All 158 migrations 010–167 applied on the disposable service database; SQL integration fixtures passed; all ten concurrency scenarios passed.

This validates the code and test state at the stated code/test HEAD. Subsequent commits in this work period only updated documentation. No production database, real Pinterest API, Prodamus, mail provider, DNS, hosting or infrastructure was touched. Local Windows disposable-cluster verification remains separate and is not claimed.

### Final post-AUD-428 chronology preflight

- Main SHA: `46e9094bdc98a4a21a3f0686cef5677e2eec7e25`.
- Compared all **750 commits** after `SESSION_BASE` against the audit chronology and plan across three pages.
- Result: **0 missing non-documentation implementation/test commits**. The action-runtime update `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8` is recorded.
