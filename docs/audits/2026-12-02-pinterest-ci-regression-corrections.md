# AUD-432 — Pinterest backend CI regression diagnosis and correction

Date: 2026-12-02
Repository: Diana-866/pinboard-ai
Correction commit: 929cb3421fba20714eadfdd30168b0cd51444e41

## Initial CI evidence

The first backend run on 800de7afd05abfa6addd55e71f3b137d13674e2b reported eight failed tests:

- Seven schedule board-change/retry route tests (test numbers 280, 281, 284–288) returned generic HTTP 503 instead of their expected route outcomes.
- The Pinterest server-error contract test (test 1168) found four newly introduced generic 503 messages for malformed/unavailable account-list and single-account PostgREST reads.

## Root causes

### Schedule fixture mismatch

The shared scheduleRow() fixture supplied Pinterest account ID 99999999-9999-4999-8999-999999999999, while scriptPinterestAccount() supplied PIN_ACCOUNT_ID (77777777-7777-4777-8777-777777777777). The production code correctly rejects a schedule/account identity mismatch before remote-board verification or retry RPC. The test data described a relation that the real database identity model would not produce.

### Generic account-read error contract

AUD-430 intentionally returns 503 when a successful PostgREST response is malformed. Those data-access failures are not errors the customer can repair by reconnecting Pinterest, changing a board or retrying a publication with another destination. A generic retry-later message is the honest user-visible outcome; the source contract test needed to record the reason rather than force a misleading provider/customer-actionable code.

## Corrections

- Changed the shared schedule fixture's default pinterest_account_id to PIN_ACCOUNT_ID. Production identity validation was not changed or weakened.
- Added two explicit exemptions in pinterest-server-error-codes.test.js, each with a reason that explains the malformed/unavailable internal PostgREST read and why a generic response is appropriate.
- Static execution of the scanner pattern against current backend/pinterest.js found 10 uncoded 5xx sites and zero unclassified sites.

## Rerun evidence

On commit 929cb3421fba20714eadfdd30168b0cd51444e41, GitHub Actions backend completed with 1,580 passing tests and one failure: every change of this session has a row, and every row points at a reason in backend/test/documentation-integrity.test.js. The missing implementation commit was 800de7af. The schedule-fixture and uncoded-5xx failures were no longer reported. The PostgreSQL atomicity workflow and frontend workflow passed on that SHA.

The four commits from this session are now listed in docs/PLAN_14_DAYS.md. The new exact-head backend workflow is the acceptance gate; until it completes, full backend acceptance remains pending.

## Commits

- 929cb3421fba20714eadfdd30168b0cd51444e41 — test fixture and contract corrections.
- 800de7afd05abfa6addd55e71f3b137d13674e2b — source change/root cause under review.

## Safety

No production code was modified in this correction commit. No live provider, database, payment, DNS, VPS, deployment configuration or real user data was touched.
