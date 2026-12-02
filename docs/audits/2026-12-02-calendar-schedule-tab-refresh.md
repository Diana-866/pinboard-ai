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

On exact SHA 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8, GitHub Actions frontend passed and Vercel status was success at the last observed status check. Backend and PostgreSQL atomicity were still running at that observation; their final status must be read from the exact-head checks, not inferred.

## Safety

No live publish was triggered. No production database, Supabase data, Pinterest API/OAuth, Prodamus, DNS, VPS or deployment configuration was changed.

## Remaining

- Confirm backend full-suite and PostgreSQL atomicity results after the chronology entries for this session have landed.
- Optional browser/UI smoke test after the next ordinary app session; the regression helper is independently covered in Node tests.
