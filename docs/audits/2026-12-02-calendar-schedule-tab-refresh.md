# AUD-433 — Refresh persisted schedule when opening the calendar tab

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Implementation/test commit: 8ea96f7fc561e7d22de83ecf9870187dacf8521d
Type-correction commit: 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8

## User-visible defect and root cause

Background scheduler updates pin_schedules asynchronously. The application loads /schedule when scheduleReloadToken changes, but the active-calendar effect previously only created a 30-second polling interval. Switching to the calendar tab did not change the reload token, so an existing queued/publishing status could remain visible until the first timer tick (or manual page refresh).

## Change

- Added startCalendarSchedulePolling, a pure helper with injected visibility and interval functions.
- When a signed-in user enters the calendar tab, the helper immediately requests a refresh if the browser document is visible.
- It continues polling every 30 seconds only while visible; background interval ticks are ignored.
- Cleanup clears the interval when the effect is disabled/unmounted.
- Existing visibilitychange handling still causes an immediate refresh when the browser tab becomes visible again.
- No backend scheduler, publish retry, database row, worker cadence or external Pinterest operation changed.

## Tests and CI

Four frontend test declarations cover immediate entry refresh, foreground-only ticks, hidden/disabled behavior, cleanup and App wiring.

The first feature commit's frontend lint job failed with four TS2349 diagnostics in the test file: TypeScript could not narrow a callback variable assigned inside the timer-registration closure. Commit 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8 changed the test to use a typed no-op callback and an explicit interval-registration flag.

On exact SHA 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8, GitHub Actions frontend passed (job 143645320529), PostgreSQL atomicity passed (job 143645320474), and Vercel status was success. Backend completed with 1,580 pass, 1 fail and 2 skipped; the only failure was the documentation-integrity chronology guard because the four session SHA entries were not wrapped in backticks. The route fixture and Pinterest 5xx contract failures no longer appeared. AUD-434 records the format correction and CI trigger fix.

## Safety

No live publish was triggered. No production database, Supabase data, Pinterest API/OAuth, Prodamus, DNS, VPS or deployment configuration was changed.

## Remaining

- Backend full suite and PostgreSQL atomicity were confirmed PASS on 77b02003bd94a9089e76ebbac8c8ab66821196f9; see AUD-434.
- Optional browser/UI smoke test remains useful in an ordinary app session; no live publish was triggered.


## Exact backend result and CI trigger correction

Backend job 143645320815 on 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8 ended with 1,580 pass / 1 fail / 2 skipped (1,583 total). The one failing test was the documentation-integrity chronology guard; it reported the three earlier commits because their plan entries were not backtick-wrapped. Frontend and PostgreSQL jobs passed, and Vercel status passed. The workflow previously ignored docs/**, so a docs-only fix would not invoke the test that reads those documents. AUD-434 corrects both issues and ensures documentation changes trigger the persisted-boards gate.


## Exact acceptance result

Persisted-boards workflow 46933217450: frontend job 143647653036 PASS and backend job 143647652884 PASS. PostgreSQL atomicity workflow 46933217480, job 143647653030 PASS. Backend npm test: 1,583 total, 1,581 pass, 0 fail, 2 skipped; chronology guard test 516 passed. Frontend lint, tests and production build passed. Vercel status for the same commit: success.
