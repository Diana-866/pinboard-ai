# AUD-434 — Documentation integrity must run when its inputs change

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Workflow correction commit: 77b02003bd94a9089e76ebbac8c8ab66821196f9

## Root cause

The backend documentation-integrity test reads docs/PLAN_14_DAYS.md, docs/PROJECT_STATE.md and docs/USER_ACTIONS.md. However, .github/workflows/persisted-boards-checks.yml had paths-ignore: docs/** for both push and pull_request. A documentation-only correction therefore bypassed the npm test guard that validates these documents.

A second issue was that the plan mentioned four full commit IDs as plain text. The guard's planMentionsCommit() function matches only backtick-wrapped abbreviated or full hexadecimal SHAs. Thus, the chronology failure was a Markdown-format mismatch rather than an absent commit explanation.

## Changes

- Removed docs/** from paths-ignore for both push and pull_request in persisted-boards-checks.yml. README.md remains ignored.
- Wrapped the four source/test commit SHA entries in docs/PLAN_14_DAYS.md in backticks.
- Added the workflow/configuration commit itself to the plan by this follow-up documentation commit; the follow-up touches only docs/.

## Verification evidence

Exact workflow/configuration commit: 77b02003bd94a9089e76ebbac8c8ab66821196f9.

| Check | Workflow/job | Result |
|---|---|---|
| Backend full npm test | 46933217450 / 143647652884 | PASS — 1,581 passed, 0 failed, 2 skipped (1,583 total); chronology guard test 516 passed |
| Frontend | 46933217450 / 143647653036 | PASS — npm ci, lint, tests and production build |
| PostgreSQL atomicity/concurrency | 46933217480 / 143647653030 | PASS — disposable schema, migration/concurrency and safety checks |
| Vercel | commit status on 77b0200 | success |

Earlier run 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8 had backend 1,580 pass / 1 fail / 2 skipped, with the sole failure being the SHA-format chronology issue. Frontend and PostgreSQL had passed. The failed run is preserved in the record; it is not rewritten as a pass.

## Safety and remaining work

No workflow permissions, secrets, production data or external provider credentials were changed. Only workflow path triggering was changed. No production database, live Pinterest OAuth/publish, Prodamus, DNS, VPS or deployment configuration was touched.

Optional owner-side Windows focused run remains pending under UA-101. Browser UI smoke testing of calendar status refresh is also still optional; no live pin publication was initiated.
