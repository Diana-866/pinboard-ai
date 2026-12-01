# Current main and PR #106 verification — 2026-12-01

## Scope and source snapshot

- Repository: `Diana-866/pinboard-ai`
- Branch: `main`
- Main HEAD at inspection: `89ef9992970683766b9c38a42b752789a7e64f7d`
- Last implementation/test commit: `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`
- Commits between implementation HEAD and current HEAD are documentation-only, confirmed from the first 15 commits returned by GitHub.
- Open PR count at inspection: 69. High-impact PR #106 remains open, unmerged; PR #105 and older backlog remain open.

## Main verification evidence

Exact implementation/test HEAD `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`:
- Actions run `46721931737` — Persisted boards integration checks: PASS; backend/frontend job completed; backend reported 1,570 passed, 0 failed, 2 skipped; email E2E 50/50.
- Actions run `46721933342` — Atomic payment fulfillment integration: PASS.
- Actions run `46721931775` — Prodamus checkout and webhook regression tests: PASS.
- Commit check-runs for this exact SHA returned all three required checks completed successfully.
- Current documentation-only HEAD `89ef9992970683766b9c38a42b752789a7e64f7d` has no attached check-runs; no code changed after the verified implementation HEAD.

## PR #106 — Pinterest API Sandbox support

- PR head: `9f465410d6331d764ef4c602a7ca001bdc2f4bd3`; base: `main`; still open and unmerged.
- Scope includes API environment routing, account environment binding, OAuth token/environment atomic commit migration 169, UI test-board controls and migration replay updates through 169.
- The PR's description claims all CI passed, but exact-head GitHub Actions evidence contradicts that statement:
  - run `46697285912` Persisted boards integration checks: backend failed, frontend passed.
  - run `46697285888` Prodamus webhook tests: backend-tests failed.
  - run `46697285815` Pinterest one-shot scheduler checks: passed.
  - run `46697285647` Atomic payment fulfillment integration: passed.
- Failure evidence from job `142820685718`: `documentation-integrity.test.js` subtest 515 failed because the PR's new commits were not recorded in the required chronology. The log lists at least `a144fb59`, `b0f1fec2`, `8c1b082c`, `6f6a6bc6`, `34125fc5` as missing.
- Job `142820695648` ran 1,575 tests: 1,572 passed, 1 failed, 2 skipped. The one failure is the chronology guard, not a production runtime assertion. Frontend build completed; Vite reported a >500 kB chunk warning. The older PR workflow still emitted Node20 action deprecation warnings because it uses v4 action pins, unlike main.
- No PR merge, close, review submission, migration application or external Pinterest call was performed.
- Required next step for PR #106: reconcile its branch chronology with current main, update workflow action pins from main, rerun all exact-head workflows, and update its PR body only after fresh passing evidence. Do not merge until all exact-head checks pass and migration 168/169 plus OAuth environment atomicity have been reviewed.

## Safety / outstanding owner-only work

- No production DB, PIN_TRIAL, DNS, deployment, payment provider, Pinterest account or external service was accessed or modified.
- UA-100 remains owner/local action: run the guarded Windows PostgreSQL 18.6 integration replay on `X:\PinPosy-verify-pg18` at `127.0.0.1:55439`; instructions remain in `docs/USER_ACTIONS.md`.
- Pinterest Trial OAuth and the Standard application screen recording require the owner's Pinterest developer account and explicit authorization.
- Russian VPS migration and production smoke/payment/mail tests remain blocked on explicit owner approval.
- This audit does not claim production readiness.
