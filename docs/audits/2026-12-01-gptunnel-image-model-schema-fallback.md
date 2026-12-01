# AUD-424 — GPTunnel image-model schema fallback is incompatible with provider params[]

**Date:** 2026-12-01  
**Base main:** `2bda98ce709301bdc8a059db6bdc68175b0a8d2e`  
**Implementation HEAD:** `b94e709443996c11e6cf5049958bf66480022442`

## Finding and root cause

The automatic replacement path for retired GPTunnel image models depended on the model catalogue's `params` field.

The provider schema uses an array of parameter descriptors, for example `[{ key: "aspect_ratio", type: "enum", options: [{ value: "1:1" }] }]`. The implementation used `Object.keys(m.params)`, which converts an array into numeric index keys (`"0"`, `"1"`) rather than parameter names. Consequently the catalogue parser discarded the actual `aspect_ratio` capability, and `chooseFallbackImageModel` could not find a valid replacement even when one existed. In addition, selection did not receive the task's requested ratio and could select a model whose declared options excluded that ratio.

This was a real code-path defect in the fallback added on main in `d1b9231ea172901ea87b92288b367a5526b1bd64`; it is distinct from proving that a live provider account currently exposes any particular model.

## Changes published directly to main

| Commit | File | Change |
|---|---|---|
| `fff3d306374bef9189c3daff6ae26e99ecdccb48` | `backend/gptunnel.js` | Parse descriptor-array and object parameter schemas; extract exact aspect-ratio options; filter unsafe fallback candidates |
| `a4b4feeb93252e5373a0eb47bae8eaa49e99bba2` | `backend/index.js` | Pass each generation task's requested aspect ratio into fallback selection |
| `7b239139881a656ee0fd30944eabf27730332efb` | `backend/test/gptunnel-payload.test.js` | Add regressions for provider `params[]` parsing, exact ratio preference and fail-closed behavior when all candidates exclude the ratio |
| `b94e709443996c11e6cf5049958bf66480022442` | `backend/test/test-inventory.json` | Update test inventory from 1,557 to 1,560 declarations; GPTunnel payload tests from 8 to 11 |

The fallback continues to require a different model, positive finite price, non-deprecated status and `aspect_ratio` support. When a model catalogue explicitly lists ratios but none match the task ratio, that model is not selected. The existing quote validation remains the final provider-contract check before recording a billable quote.

## Verification

- Static re-fetch from main confirmed the parser, caller argument, three new regression declarations and inventory values.
- Current test inventory reports 190 files and 1,560 declarations; `gptunnel-payload.test.js` has 11 declarations.
- GitHub Actions runs triggered for the final code/test commits: `46711823274` (Atomic payment fulfillment integration) and `46711823234` (Persisted boards integration checks), both observed **in progress** at the time of this report. Earlier per-commit runs were also in progress.
- Node tests were **not run locally in this session**. No test PASS is claimed until the exact final HEAD's checks complete.
- No live GPTunnel request, credit charge, production database, Pinterest API, deployment, DNS or external service mutation was performed.

## Remaining acceptance

1. Confirm both GitHub Actions runs on exact HEAD `b94e709443996c11e6cf5049958bf66480022442` complete successfully; inspect failed job logs if not.
2. If CI does not provide a complete backend test run, owner runs the focused test and full backend suite from the same HEAD using the instructions in `docs/USER_ACTIONS.md` (UA-098).
3. During a separately authorized Trial demonstration, verify the actual provider catalogue and quote endpoint return a candidate compatible with the chosen image ratio. This report does not claim live provider acceptance.

## AUD-425 correction to the initial inventory statement

The initial static receipt above recorded 1,560 declarations. The subsequent full CI run showed that the baseline itself omitted two already-existing declarations in `ai-provider-base.test.js`; the actual suite count at that point was 1,562. AUD-425 corrected the baseline, and a further role-provisioning regression test raised the current baseline to **1,563 declarations across 190 files**. Therefore, 1,560 must not be used as the current suite count. See `docs/audits/2026-12-01-backend-ci-harness-corrections.md`.

