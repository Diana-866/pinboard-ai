# AUD-428 — GitHub Actions Node 20 deprecation remediation

**Date:** 2026-12-01  
**Main commit:** `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`

## Root cause

Successful backend workflow logs emitted GitHub's Node.js 20 deprecation warning for the pinned `actions/checkout@v4` and `actions/setup-node@v4` revisions. The repository had open Dependabot PRs #8 and #9 proposing upgrades, but both were based on an older main SHA (`e4a1f801...`) and their backend checks failed on that stale base. They were not merged.

## Change

Applied the exact Dependabot-reviewed immutable pins directly to current `main` in one atomic Git commit across all five workflow files:

- `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1` (`v7.0.1`)
- `actions/setup-node@949feb2413d6458794dcd2491c4babbbce0c15c1` (`v7.1.0`)

Updated:
- `.github/workflows/atomic-payment-integration.yml`
- `.github/workflows/persisted-boards-checks.yml`
- `.github/workflows/pinterest-scheduler-cron.yml`
- `.github/workflows/prodamus-checkout-tests.yml`
- `.github/workflows/prodamus-webhook-tests.yml`

The workflow still installs project Node.js 22. The backend checkout retains `fetch-depth: 0` and `persist-credentials: false`; these settings were preserved. Re-fetched all five workflow files and confirmed no old v4 SHA remains and all expected v7 pins are present.

## Verification

- Prodamus checkout/webhook regression workflow `46721931775` completed PASS on the new main commit.
- Persisted boards workflow `46721931737` and PostgreSQL atomicity workflow `46721933342` were in progress when this report was written.
- No application runtime code, lockfile, dependency version, production service, secret, or external account was changed.
- PRs #8 and #9 remain open; their version changes are already applied to main. They were not merged or closed.

## Follow-up

Wait for the two exact-head main workflows to finish. If green, mark the Node 24 action-runtime upgrade accepted. Keep immutable SHA pins for third-party GitHub Actions.

## Final exact-head verification — PASS

All required workflows completed successfully on main code/test HEAD `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`:

- Persisted boards run `46721931737`: backend PASS, frontend PASS; 1,572 backend tests (1,570 pass, 0 fail, 2 skipped); email verification E2E 50/50.
- PostgreSQL atomicity run `46721933342`: PASS.
- Prodamus checkout/webhook regression run `46721931775`: PASS.
- GitHub's Node20 deprecation warning was absent from the new backend run logs.

All five workflow files contain the new immutable v7 pins; no old v4 action SHA remains. The code/test changes are limited to CI workflow pins. PRs #8 and #9 remain open but their proposed action upgrades are already applied on main; neither PR was merged or closed.

### Scheduler workflow scope

The scheduler workflow is a manually dispatched one-shot test workflow, not a production cron. The scheduler job passed on the Dependabot PR heads using the same v7 pins, but those branches were based on an older main SHA; this work period did not obtain an exact-main scheduler dispatch result. No live Pinterest publish or scheduled job was triggered.
