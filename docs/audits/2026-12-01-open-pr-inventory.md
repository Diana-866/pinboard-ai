# AUD-427 — Open pull request inventory snapshot

**Date:** 2026-12-01  
**Repository:** `Diana-866/pinboard-ai`  
**Open PR count:** 71 (GitHub API, `state=open`, `per_page=100`)

## Recent/high-impact open PRs

| PR | Title | Current disposition |
|---|---|---|
| #106 | Add Pinterest API Trial sandbox support | Not merged. It implements the separate API Sandbox environment, not the Trial access tier; see AUD-426. Adds migrations 168–169, so CI migration replay must be extended before merge. |
| #105 | Unblock backend and PostgreSQL verification on main | Not merged. Several CI fixes were reviewed and applied individually to main with regression coverage; do not merge wholesale without checking overlap. |
| #104 | Pin generator UX, available models, and provider error handling | Not merged; requires separate product/code review. |
| #103 | HTTPS API fallback for SMTP connection failures | Not merged; any live mail-provider integration requires credential/configuration review and owner authorization. |
| #102 | GPTunnel image aspect-ratio schema and safe 400 diagnostics | Not merged. The schema/ratio root-cause fixes and regressions were applied directly to main under AUD-424; review remaining diff before merge. |
| #101 | Redacted Pinterest provider rejection diagnostics | Not merged; review redaction and logging policy before merge. |
| #100 | AdminVPS Start self-hosted Supabase setup | Not merged; documentation only, no infrastructure actions performed. |
| #99, #98, #97 | Stale upload inventory fail-closed fixes | Three overlapping open PRs; consolidate after reviewing diffs rather than merging duplicates. |
| #96 | Audit, clean-database checks and migration preparation | Not merged; requires careful migration/infrastructure review. |
| #95 | Review-queue malformed reconciliation envelopes | Not merged; review against existing mainline guards and tests. |

The repository has many older open PRs beyond this recent group. This snapshot is not a full 71-PR code review; the complete live list is at https://github.com/Diana-866/pinboard-ai/pulls.

## Actions taken

- Inspected the open PR list and current heads/timestamps.
- Reviewed #106's purpose and checks; reviewed #105's relevant CI patches; checked overlap with the mainline fixes in AUD-424/AUD-425.
- **No PR was merged, closed, rebased, or otherwise mutated.** Mainline changes were committed directly to `main` as requested.
- No deployment, DNS, database, external mail, Pinterest, payment, or infrastructure operation was performed.

## Follow-up

1. Review remaining PRs in batches, starting with #106, #105, #102, #101, and the overlapping #97–99 group.
2. Merge only after current-main rebase, full CI green, migration-chain review, and confirmation that no duplicate fix is introduced.
3. Close stale/duplicate PRs only after confirming their unique commits are already present on main or superseded.

## Follow-up status check

A later GitHub API check after the action pins landed on main reports **69 open PRs**. Dependabot PRs #8 and #9 are now **closed, not merged** (closed at 2026-12-01 19:05:34Z and 19:05:36Z respectively); the action upgrades are present in main commit `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`. No PR was manually closed or merged in this work period.
