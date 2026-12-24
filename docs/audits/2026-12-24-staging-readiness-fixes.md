# Staging readiness fixes — 2026-12-24

## Scope and safety boundary

Work was performed on `fix/staging-readiness-20261224` in draft PR #116, based on the audited `main` commit `bb9accd9abf9a38616d7b8259737453afb5fde6c`. The branch has not been merged. No VPS was purchased or provisioned, no DNS was changed, no production database was migrated, and no real Prodamus or Pinterest operation was performed.

## Implemented

### Runtime database and migration isolation

- Runtime backend and workers use the Supabase JS/API path. A privileged PostgreSQL connection is isolated as `MIGRATION_DATABASE_URL` and is exposed only to the one-shot migration service.
- Supabase Postgres, PostgREST, GoTrue, Storage and the application target the same `postgres` database/schema set.
- The migration runner applies the canonical baseline and active migrations through the checksum-protected runner. Dry-run is local-file-only and must not connect to PostgreSQL, create a database, or execute SQL.
- Migration image and runner paths were aligned; migrations are copied into the dedicated image and each migration is applied transactionally.
- Supabase init SQL is mounted through the Supabase Postgres image's init mechanism; roles and grants are configured for least privilege.
- Duplicate Supabase Compose configuration was replaced with a wrapper around the authoritative staging Compose file.

### Compose graph, secrets and readiness

- The stack contains PostgreSQL, Kong, PostgREST, GoTrue, Storage, Mailpit, a Supabase API readiness gate, migration job, backend, persistent publish worker, account-deletion worker and Caddy/web.
- Image versions are pinned as a compatible Supabase/Kong set and checked by CI.
- PostgreSQL has no host-published port. Kong and Mailpit host bindings are loopback-only. Backend/workers receive application secrets only; migration/S3/Restic credentials are masked from runtime containers.
- Kong configuration is rendered from staging secrets into a runtime-only volume. Static API-key placeholders are not committed.
- Healthchecks are defined for dependency services and Caddy/backend. Workers have no fabricated Docker health status; deployment readiness checks their process state while backend and Supabase readiness are checked independently.
- GoTrue public callback/site URLs and SMTP are set for staging. SMTP is routed to Mailpit; staging-only plaintext SMTP is constrained to that sink.
- Deploy preflight parses the env file (including quoted values), rejects empty/placeholder values even when quoted, requires `PINTEREST_ENV=sandbox`, `PRODAMUS_DEMO=1`, staging Mailpit settings, internal `SUPABASE_URL=http://kong:8000`, a dedicated `staging.*` Caddy domain and matching public URLs/callbacks. It refuses to reuse an existing PostgreSQL volume without explicit major-version confirmation.

### Scheduler architecture correction

- Review of `backend/scheduleWorker.js` established that `worker-publish` is already a persistent scheduler: it polls every 30 seconds when idle, uses a 250 ms backlog delay, claims one row per request and prevents overlapping work.
- The extra one-shot `schedule-cron` service was therefore removed from the VPS Compose stack, rather than adding a second polling loop that would compete for the same durable queue.
- `Wait-Healthy` checks the two persistent workers as running processes and checks backend/Supabase readiness separately.
- The smoke test refuses to create its scheduler fixture when other due schedules exist. Its synthetic pin has no Pinterest board, so the worker must fail closed; the test checks that no publish attempt/publication was created.

### Backup and restore

- `deploy/backup.sh` creates PostgreSQL and Storage-file backups, per-file checksums, a manifest and an aggregate checksum file, then uploads the bundle to an encrypted Restic S3-compatible repository with retention and read verification.
- During the snapshot, backend, web, both workers and the Supabase Storage API are stopped. Storage API is restarted by cleanup, including on failure. This prevents file writes while the file volume is archived.
- `deploy/restore-staging.sh` restores to a disposable database created from `template0` and a separate disposable Storage volume. It verifies database tables/migration metadata and Storage checksums, then cleans up unless `--keep` is explicitly supplied.
- The PowerShell wrapper delegates to the canonical Linux scripts through WSL. Local Docker volumes are not treated as off-site backups.
- Pinterest token/JWT key rotation no longer prints key material. Real rotation requires Linux file permissions and a protected output file outside the repository; the file must then be transferred to an approved password manager and securely removed.

### Smoke tests

- The staging smoke test checks health/security headers, CORS preflight, unauthenticated rejection, read-only billing catalog, registration, Mailpit email confirmation, login, credits, authenticated project/board/pin operations, Storage upload/download/delete and scheduler fail-closed behavior.
- It does not call AI generation, initiate a Prodamus payment, connect Pinterest OAuth or publish a pin.
- HTTP status handling captures expected 4xx responses instead of treating them as transport exceptions. Temporary test image files and database fixtures are cleaned up in `finally`.

## Regression fixes found during CI

- Compose config validation initially failed because the `tools` profile was omitted; the validator now includes it.
- A later review found `scripts/deploy-staging.ps1` had six duplicated copies of deployment functions after a previous edit. The file was restored to one canonical body, the staging env validator was rebuilt, and regression tests now require exactly one `Build-Images` and one `Wait-Healthy` definition. The Compose workflow now parses all staging PowerShell scripts with the PowerShell AST parser before validating Compose.
- Backend CI exposed a malformed JavaScript RegExp in the staging contract test; it was corrected.
- Storage public URL misconfiguration was a bare 500; it now reuses the already-localized `image_already_stored` machine code.
- The backup contract test expected a direct `docker compose exec` command, while the implementation intentionally uses a shared Compose wrapper; the assertion now checks the wrapper and actual pg_dump invocation.
- Environment documentation now includes `SUPABASE_PUBLIC_URL`.
- Documentation-integrity guard required chronology entries and explicit exemptions for `docs:` commits that updated env/config templates. The staging commit chronology and allowlist were updated with reasons.
- Compose validation briefly failed after removal of `schedule-cron` because the validator still included it in its secret-isolation loop. That stale reference was removed.

## Verification evidence and limits

- **Confirmed earlier:** staging Compose config validation passed on SHA `4db720ef` before the final scheduler consolidation. It validates interpolation, service graph, secret isolation, exposed ports and pinned images, not runtime startup.
- **Confirmed earlier:** scheduler-specific one-shot adapter checks passed on SHA `9a6d4354`; this covers the retained one-shot adapter and is not evidence that the full VPS stack has been started.
- **Backend suite on SHA `2ecba13b`:** 1,641 pass and 1 fail; the only failure was the documentation-integrity chronology guard reporting 20 missing chronology rows. Those rows were added afterwards.
- **Compose validation on SHA `fcc784b0`:** failed because the CI validator still tried to inspect retired service `schedule-cron`. The stale validator reference was removed in the next commit.
- **Latest code/config changes:** include removing the duplicate scheduler service, making backup stop Storage API during snapshots, restoring a single deploy script body, adding strict staging-origin/secret preflight, and updating smoke/deploy/backup contracts. Exact-head GitHub Actions for the current branch head must complete before calling backend/frontend/Compose/Prodamus/atomicity CI green.
- **Not verified yet:** actual local Docker startup of the full Supabase stack; runtime health of each container; authenticated Storage upload/download/delete against the live stack; external S3 backup; isolated restore drill; staging Mailpit delivery; actual worker execution against the assembled Compose stack; memory/disk/CPU sizing on a VPS.
- **Owner-only remaining:** choose/provision the Russian VPS, supply real staging secrets and S3-compatible credentials, configure DNS, and approve external deployment. These actions have not been performed.

## Decision

The code/config preparation is progressing in draft PR #116. It is not yet a production-ready deployment and not yet runtime-accepted staging. The next gate is exact-head CI, then a local Docker stack/backup/restore acceptance run, then a separately approved VPS deployment.
