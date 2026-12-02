# AUD-438 — exact-main CI regression corrections

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Starting main: f5bccfe8c5719875f1815f2077a700c982349b14

## Evidence and root causes

GitHub Actions run 46951014577 executed the backend suite on the starting main. It reported 1,599 tests: 1,593 passed, 4 failed, 2 skipped.

- Two API-wiring child processes failed before route assertions with `EADDRINUSE`. The fixture selected a port using `34000 + Math.random() * 2000`, a shared range that can collide across parallel processes.
- The migration-chain contract still expected an older textual expression and rejected the current guard's explicit `${#active_migrations[@]} != 160` check.
- Documentation chronology guard found six commits from the Pinterest Sandbox feature series absent from `docs/PLAN_14_DAYS.md`. The six full SHAs and messages were added to that plan; the guard was not weakened.

## Changes published to main

- `70d95103f92446eff4ea44ff16a315f54a9a5f2d`: API-wiring fixture obtains an OS-assigned ephemeral port via a temporary loopback listener, replacing the collision-prone random range.
- `22ddd15a49eab98d51f767bf75edf626f6ad8f38`: migration-chain regression asserts the actual explicit 160-migration count expression.
- `f4ef9abc9391a2202b9d0bab21f0f424e53a37c4`: records all six missing Pinterest Sandbox chronology rows in the plan and triggers exact-head CI.

The two remaining failures in the observed run were the same EADDRINUSE startup failure, not route behavior failures. No production runtime code was changed.

## Verification

- Exact-main run 46951014577: backend failed (1,593 pass / 4 fail / 2 skipped); frontend passed lint, tests and build.
- Source diffs were reviewed through the GitHub file API. No local checkout or local Node execution was available in this session.
- New exact-head workflow results after the chronology documentation commit are required before claiming acceptance. No PASS is claimed for the fixes yet.

## Safety

No production database, live Pinterest OAuth/API, board creation, pin publication, Prodamus, real user data, DNS, VPS, deployment configuration or PR branch was touched. PR #106 remains open and unmerged.
