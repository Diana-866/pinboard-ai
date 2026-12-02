# AUD-435 — PR #106 Pinterest Trial sandbox integration blocker

Date: 2026-12-02
Repository: `Diana-866/pinboard-ai`
PR: #106 — Add Pinterest API Trial sandbox support
PR URL: https://github.com/Diana-866/pinboard-ai/pull/106

## Exact source state

- Current `main`: `fe3a808b0da4839a6d75313f28cc12d106c8d62c`.
- PR branch: `fix/pinterest-trial-sandbox`.
- PR head: `9f465410d6331d764ef4c602a7ca001bdc2f4bd3`.
- Common base: `d1b9231ea172901ea87b92288b367a5526b1bd64`.
- Compare `main...PR`: `diverged`, 67 commits ahead on the PR side and 237 commits behind current main; 67 commits in the PR comparison.
- GitHub PR metadata: `state=open`, `merged=false`, `mergeable=false`, `mergeable_state=dirty`, 40 changed files, 859 additions and 105 deletions.
- The PR body claims four workflows on its current head passed. Exact-head status data contradicts that claim.

## Exact-head checks

| Workflow | Run / job | Result |
|---|---|---|
| Persisted boards integration | run `46697285912`, backend job `142820695648` | FAIL — 1,572 passed, 1 failed, 2 skipped |
| Persisted boards integration | run `46697285912`, frontend job `142820694798` | PASS |
| Prodamus webhook tests | run `46697285888`, backend job `142820685718` | FAIL — same single chronology-guard failure |
| Pinterest one-shot scheduler | run `46697285815` | PASS |
| Atomic payment fulfillment / PostgreSQL | run `46697285647` | PASS |
| Vercel preview | PR head status | success |

Both failing backend workflows fail at `backend/test/documentation-integrity.test.js`, subtest 515: `every change of this session has a row, and every row points at a reason`. The backend job reports 1,575 tests, 1,572 passed, 1 failed and 2 skipped. The sole failure is not a Pinterest OAuth assertion or a Prodamus provider regression; it is the missing PR-branch commit chronology. The Prodamus workflow repeats the backend regression suite and fails at the same guard.

## The 14 missing PR-branch chronology rows

The test log enumerates these exact commits as having no row in the PR branch's `docs/PLAN_14_DAYS.md`:

- `a144fb596513b613c25ddc9f230556db20012953` — ci(db): apply Pinterest OAuth environment migration 169
- `b0f1fec271cad5425481a31806db8a48d311dd9b` — test(db): preserve historical migration 159 contract
- `8c1b082cc2453f5945c1a9411653c256190e3404` — test(db): align integration runner contract with migration 169
- `6f6a6bc6713b4799a299d06694ede020431041ca` — test(db): verify migration replay through 169
- `34125fc5c5708ef89bd21a13045922fa905e1877` — test(db): verify migration replay through 169
- `87d26f5bf2ee63ccf04cfcef5aac415ce47068d0` — build(db): extend migration replay through 169
- `7cec6fa9bac01b7899ed5b722462a8300dbc68f7` — build(db): extend migration replay through 169
- `808c2e578b4bb200a30d7f86607dd9a235f7781e` — build(db): extend migration replay through 169
- `fe7735228237bd1c6fa1c7842a33e13b4cb45c9f` — build(db): extend migration replay through 169
- `9968b45e80ec0dc236895c4d78cbb5de625f8c6f` — test(pinterest): fix migration contract path
- `94fd5fd1927e044c85e4f2eb2f533c50cfb4d926` — test(pinterest): enforce atomic environment persistence
- `77abcc5737118279216638342f57b8e21067165d` — test(pinterest): cover atomic sandbox OAuth environment
- `4091492a8b5dd1e4c84ea8984d74728e90b00777` — fix(pinterest): persist OAuth environment atomically
- `19165cc7a92dfc3748903c770e9b465bd870981b` — fix(pinterest): commit OAuth token environment atomically

Do not turn off the guard or add broad exemptions. Each commit needs a truthful reason/row in the branch's own documentation, or the work should be consolidated into a reviewed series of commits with accurate chronology.

## Why no merge or automatic branch update was performed

The PR is 237 commits behind current main and GitHub reports a dirty merge state. The change overlaps files modified on current main during AUD-431–AUD-434, including Pinterest account reads/refresh tests, API route fixtures, the test inventory, documentation-integrity tests, the persisted-boards workflow and project chronology. A blind merge would risk discarding or regressing fail-closed account validation, the empty-token migration fix, the schedule refresh fix or the docs-trigger correction.

The task's execution constraint is direct work on `main`. This audit therefore does not rebase, force-push, update or otherwise mutate the PR branch, and does not merge the PR. The sandbox feature remains an important next implementation/reconciliation item, not a completed or approved change.

## Recommended next technical sequence

1. Reconcile the sandbox feature against current main, preferably by a reviewed port/rebase with explicit conflict resolution for the overlapping paths above; preserve the production/sandbox environment fence and OAuth token/environment atomic transaction.
2. Keep the two migrations (168/169) out of production until isolated replay from the canonical baseline through 169, schema/function grants, rollback behavior and concurrency assertions pass.
3. Add accurate chronology for all 14 commits on the branch/ported change; rerun exact-head backend, frontend, Prodamus webhook, scheduler, payment and disposable PostgreSQL suites.
4. Verify all token-bearing worker paths bind credentials to the recorded API environment before any Trial sandbox testing.
5. Update the PR body only after the latest exact-head checks are green. Do not merge while `mergeable_state=dirty`.

## Safety

No PR mutation, merge, database migration, Pinterest OAuth/API request, live board creation, payment, deployment, DNS, VPS or production action was performed. Vercel was a preview status only.
