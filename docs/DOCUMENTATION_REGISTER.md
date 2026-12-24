# Documentation register

**Repository:** Diana-866/pinboard-ai  
**Branch:** main  
**Latest code/test change commit (runtime verification pending):** `f63aaa4a260be8bc1704dd462ae0b604e78957dd`  
**Latest documentation commit before this register update:** `08daa1b461b0e37d8185185dcfe3a6b3e60dd314`  
**Inventory refreshed:** 2026-12-01 (supplemental audit receipts appended; full metadata inventory refresh not performed)  
**Scope:** all documentation files under docs/ (Markdown and SQL), excluding this register itself.

## Interpretation

This is a complete path/blob inventory for the recorded source tree, not a claim that every document has been read line-by-line. Each row records the exact path, current Git blob SHA and review category. Historical audit files are evidence of past work, not proof that a finding is currently open or fixed. Proposal SQL is not an applied migration. Runbooks must be checked against current code, actual provider configuration and owner approval before execution.

Current operational status and release gates are in docs/PROJECT_STATE.md; owner tasks are in docs/USER_ACTIONS.md.

## Inventory

| # | Path | Blob SHA | Category / review status |
|---:|---|---|---|
| 1 | `docs/INFRASTRUCTURE_REQUIREMENTS.md` | `9c2bfdd86002df17a9f1a2f7df7f0d638fe4027a` | Requirements/target design; live providers not confirmed |
| 2 | `docs/LAUNCH_CONTROL.md` | `1091ff59ab8e8c0e525e20df2e65b9df0405a148` | Reviewed/reconciled 2026-11-16; see audit reports |
| 3 | `docs/MASTER_REQUIREMENTS.md` | `0891fc83d68de51acb298d1ad4da4f733a0499aa` | Reviewed/reconciled 2026-11-16; see audit reports |
| 4 | `docs/PIN_TRIAL_MIGRATION_STATUS.md` | `2e0f66ccfa1ab9aeb71f80d299a5c4465e347d9e` | Owner-provided DB evidence; incomplete inventory |
| 5 | `docs/PRODUCTION_READINESS_AUDIT.md` | `777ce34d539b3264b10554aa2cd731d436f080e2` | Reviewed/reconciled 2026-11-16; see audit reports |
| 6 | `docs/PROJECT_STATE.md` | `a9b480d0dfd9158e4bb0241f554342b996efa388` | Current operational source of truth; records the latest owner run and nine-fixture correction; SQL integration remains NOT PASSED |
| 7 | `docs/USER_ACTIONS.md` | `e285440b6d181672332b95710a3de7ad194bd17f` | Owner actions; UA-034: sync, rerun Node 47/47, then guarded PostgreSQL rerun |
| 8 | `docs/architecture/pin-image-deletion-claim-protocol.md` | `0957b13bae0632ce8e34a5675b4a06f6ef8477a4` | Inventory only; content review pending |
| 9 | `docs/audits/2026-11-16-account-deletion-runbook-reconciliation.md` | `4d1fa6f8e78162abbb29a3487a776c2b1c3cf319` | Historical audit/evidence; applicability must be checked against current main/tests |
| 10 | `docs/audits/2026-11-16-ci-concurrency-harness-isolation-fix.md` | `dc050c2c7d0aa1415a5585e6820b1a2e8772fbd9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 11 | `docs/audits/2026-11-16-documentation-contradiction-review.md` | `e5a65b21ef8c725d6c0db47f3a268c6fc8170fc6` | Historical audit/evidence; applicability must be checked against current main/tests |
| 12 | `docs/audits/2026-11-16-historical-deletion-runbooks.md` | `d87d54b343d6eaa3dcb49d3762c13c67cb2efc2a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 13 | `docs/audits/2026-11-16-open-pr-and-branch-review.md` | `79266a73755423a28f31c52da49f6f9b04c69189` | Historical audit/evidence; applicability must be checked against current main/tests |
| 14 | `docs/audits/2026-11-16-operational-documentation-reconciliation.md` | `725847d54639a70ae7d63d6adb1e9757cd1408c4` | Historical audit/evidence; applicability must be checked against current main/tests |
| 15 | `docs/audits/AUD-072-gptunnel-billing-lifecycle.md` | `c81eb180617cd6eb5c422e68c8b77a702899a8fc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 16 | `docs/audits/AUD-073-regeneration-provider-accounting.md` | `bde2c80922ecc28f3b75975a2052b44b4474755f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 17 | `docs/audits/AUD-074-multi-pin-provider-accounting.md` | `b0e96227c40d989d1bc1e773a96f970890ba724e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 18 | `docs/audits/AUD-074-multipin-provider-outcomes.md` | `4e1a1588aa1e376bb2ee7602611e2b239ceeddc9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 19 | `docs/audits/AUD-075-exact-provider-quote-reservation.md` | `bc6097ba175bd234dd1ffe35635c1bfc68798d02` | Historical audit/evidence; applicability must be checked against current main/tests |
| 20 | `docs/audits/AUD-075-exact-quote-and-reservation-lifecycle.md` | `85b69332abeb5f113d3161489d2cdc0b133801a8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 21 | `docs/audits/AUD-076-regeneration-exact-price-settlement.md` | `37f46a1ee9a6bac3b50d5cf7bddf594ca9763534` | Historical audit/evidence; applicability must be checked against current main/tests |
| 22 | `docs/audits/AUD-077-gptunnel-text-usage-accounting.md` | `11d15b7abdaaed7e87ffb95f25ac41f1d1487ccb` | Historical audit/evidence; applicability must be checked against current main/tests |
| 23 | `docs/audits/AUD-078-credit-reservation-and-provider-cost-review.md` | `9403bbc321c274b0aeade6aa03712c27b8b3458f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 24 | `docs/audits/AUD-079-prodamus-payment-fulfillment-review.md` | `dee602053fe24ef43c69bc807650078c88c3010f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 25 | `docs/audits/AUD-080-payment-webhook-and-ci-readiness.md` | `51be822e8310ab185176d137e49f697d662e4cb4` | Historical audit/evidence; applicability must be checked against current main/tests |
| 26 | `docs/audits/AUD-081-auth-data-isolation-review.md` | `03b91fa248efafcbe42bfdcdfb8d84b9f62a3c10` | Historical audit/evidence; applicability must be checked against current main/tests |
| 27 | `docs/audits/AUD-082-image-storage-upload-review.md` | `7c44be2baf46f1cbbe19ed7455ebcdf41a28a90f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 28 | `docs/audits/AUD-083-storage-failure-cleanup-review.md` | `588e8ab8e47a33febd47e69ddde0dc38cd39a386` | Historical audit/evidence; applicability must be checked against current main/tests |
| 29 | `docs/audits/AUD-084-storage-deletion-race-review.md` | `e69b8913ef7d258edad9c27ceaff0b97d2e62285` | Historical audit/evidence; applicability must be checked against current main/tests |
| 30 | `docs/audits/AUD-085-provider-refund-reconciliation.md` | `a865c3493cd10296002c64629d38fea152bdf20e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 31 | `docs/audits/AUD-086-legacy-provider-refund-inventory.md` | `9d083c4a134a17b27fc5d8d0ee88ebcd4182ce27` | Historical audit/evidence; applicability must be checked against current main/tests |
| 32 | `docs/audits/AUD-087-credit-reservation-ledger-guard.md` | `e8577bb74404586451c14df3cca6a2e4e5f93ed1` | Historical audit/evidence; applicability must be checked against current main/tests |
| 33 | `docs/audits/AUD-088-legacy-regeneration-reservation-guard.md` | `6b9647a0e106c3f48c7edbe0edcf0c933c56e339` | Historical audit/evidence; applicability must be checked against current main/tests |
| 34 | `docs/audits/AUD-089-prodamus-credit-fulfillment.md` | `540ae34dc603034857b9783dd1d37be3d3cc5d9a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 35 | `docs/audits/AUD-089-prodamus-late-success-credit-fulfillment.md` | `ef00f6f628b5c3ce8cde3404bb98ce30dc0a0472` | Historical audit/evidence; applicability must be checked against current main/tests |
| 36 | `docs/audits/AUD-090-subscription-concurrency-harness.md` | `4553565c056870dddc6cd1c996c2d9dd6a6caaf7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 37 | `docs/audits/AUD-091-prodamus-ambiguous-checkout-outcome.md` | `3ff3b07970b1713b07c9ef65573aa9a1a561af69` | Historical audit/evidence; applicability must be checked against current main/tests |
| 38 | `docs/audits/AUD-092-stale-pending-payment-inventory.md` | `f4904fa02def3053bf0285e2a9749546a9b8fead` | Historical audit/evidence; applicability must be checked against current main/tests |
| 39 | `docs/audits/AUD-093-prodamus-ambiguous-checkout-regression.md` | `ccc0932ffb67f4106676a4d1873be2498edfad70` | Historical audit/evidence; applicability must be checked against current main/tests |
| 40 | `docs/audits/AUD-094-prodamus-checkout-link-recovery.md` | `5f77068120341f517492ff275313ec44416bad13` | Historical audit/evidence; applicability must be checked against current main/tests |
| 41 | `docs/audits/AUD-095-pending-checkout-customer-recovery.md` | `e616c69d1ee93157267cfa7c9209dcf3e3084eaf` | Historical audit/evidence; applicability must be checked against current main/tests |
| 42 | `docs/audits/AUD-096-delayed-payment-webhooks-and-ui-refresh.md` | `1649a0a9d195e6f96ca21043822695e1105ed23a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 43 | `docs/audits/AUD-097-backend-restart-recovery-and-payment-reconciliation.md` | `00672514f3eb3fd3a3460fddfc9a291e3d692e15` | Historical audit/evidence; applicability must be checked against current main/tests |
| 44 | `docs/audits/AUD-098-email-outbox-health-diagnostics.md` | `a0f16d49d8f9df46d3cc36872d9af9046507653c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 45 | `docs/audits/AUD-098-email-outbox-health-monitoring.md` | `84b8f32fb04e8175ce9fa5a2a6a0163d5e9d14b6` | Historical audit/evidence; applicability must be checked against current main/tests |
| 46 | `docs/audits/AUD-099-admin-email-outbox-ui.md` | `e4f6769ebf277dde690d831979af9708c8448a37` | Historical audit/evidence; applicability must be checked against current main/tests |
| 47 | `docs/audits/AUD-100-admin-panel-security-and-demo-data.md` | `9c7274a454cb68086a49ef8583fa153929651d33` | Historical audit/evidence; applicability must be checked against current main/tests |
| 48 | `docs/audits/AUD-101-supabase-rls-and-account-isolation.md` | `6819232696f545be017984de27142c0e6e53eef0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 49 | `docs/audits/AUD-102-extended-table-privileges.md` | `4ad4b198224093ccf7958b2e73d0f3f003626be9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 50 | `docs/audits/AUD-103-storage-visibility-and-bucket-config.md` | `cd504d46f6843e83cd1b041a2613d07aa6d92b25` | Historical audit/evidence; applicability must be checked against current main/tests |
| 51 | `docs/audits/AUD-104-route-authorization-and-object-ownership.md` | `ebb0ac7e31b04b32287864517d1fb35718dd7a6a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 52 | `docs/audits/AUD-105-jwt-and-session-lifecycle.md` | `52bab3894773c28e5bef42433c3eec50396458f0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 53 | `docs/audits/AUD-106-email-verification-security.md` | `545be90df552a865314cd49831dd8603bdf87696` | Historical audit/evidence; applicability must be checked against current main/tests |
| 54 | `docs/audits/AUD-107-password-reset-security.md` | `5ce9aed205dfee75e20cf5a8c4a90b7c939391b0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 55 | `docs/audits/AUD-108-authentication-rate-limit-security.md` | `3498f7bff43e7f8d93dc6ad269c5560121920db5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 56 | `docs/audits/AUD-109-http-security-cors-proxy-headers.md` | `3121b4653d07fa3f8fbfccf604e8a901e06e1fd7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 57 | `docs/audits/AUD-110-url-redirect-oauth-security.md` | `c146978009dab74ec06f01892d9682e98a242446` | Historical audit/evidence; applicability must be checked against current main/tests |
| 58 | `docs/audits/AUD-111-frontend-security-boundaries.md` | `38bbe578ae43448f22bcd5e339006a15b2e8f230` | Historical audit/evidence; applicability must be checked against current main/tests |
| 59 | `docs/audits/AUD-112-dependency-supply-chain-security.md` | `251c540760ed5e86a5184d4188f267346e58481c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 60 | `docs/audits/AUD-113-backend-api-security.md` | `9e027d84fcd78f15fde15b904aafbae750e926d2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 61 | `docs/audits/AUD-114-personal-data-and-retention.md` | `feedda84017bc633dd12a0d743d33413228a740b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 62 | `docs/audits/AUD-115-user-data-inventory-and-processing-flows.md` | `24cb0ece65a80948be659490e816f04bd74098f5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 63 | `docs/audits/AUD-116-user-data-export-and-self-service.md` | `42d020a5d4066332512ff26cc2e0e41391565155` | Historical audit/evidence; applicability must be checked against current main/tests |
| 64 | `docs/audits/AUD-117-user-data-schema-ownership-map.md` | `845881844b48a2d1e7dee9c7688a50b3aea4ac9c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 65 | `docs/audits/AUD-118-user-export-contract-and-field-allowlist.md` | `b72a325e8986cd594cf718e4bcbf1d767b34e9b4` | Historical audit/evidence; applicability must be checked against current main/tests |
| 66 | `docs/audits/AUD-119-credit-and-provider-outcome-ledger-audit.md` | `9d1cf01decccff22447c5c1b1077a7b75c52e815` | Historical audit/evidence; applicability must be checked against current main/tests |
| 67 | `docs/audits/AUD-120-provider-refund-recovery-implementation.md` | `becc7f94de8cdcb266be9881e22fe8924d262075` | Historical audit/evidence; applicability must be checked against current main/tests |
| 68 | `docs/audits/AUD-121-admin-financial-operations-control-plane.md` | `1633324e06af1390e82c3a0e308f0c754c48dcfa` | Historical audit/evidence; applicability must be checked against current main/tests |
| 69 | `docs/audits/AUD-122-read-only-financial-operations-queue.md` | `79302d90996a4869d67913576ba172104c2acf9e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 70 | `docs/audits/AUD-123-admin-financial-operations-staging-readiness.md` | `c13e2885e48ac95781ade3507ce68ce034b43795` | Historical audit/evidence; applicability must be checked against current main/tests |
| 71 | `docs/audits/AUD-124-operator-accountability-for-provider-refunds.md` | `85aa9ec5a6f046571f421f6aae76fa2efe0a69eb` | Historical audit/evidence; applicability must be checked against current main/tests |
| 72 | `docs/audits/AUD-125-immutable-provider-refund-operator-journal.md` | `8f9493fe44866a7329813c1b8acb3e20dcff6387` | Historical audit/evidence; applicability must be checked against current main/tests |
| 73 | `docs/audits/AUD-125-operator-action-journal-migration-design.md` | `0e20fd3e20506e9726a71a6ed48c3f2dd3ed8b49` | Historical audit/evidence; applicability must be checked against current main/tests |
| 74 | `docs/audits/AUD-126-admin-identity-lock-order-review.md` | `50ef40d85953c9b353e5cd0be1b3f2d2a6955bfc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 75 | `docs/audits/AUD-127-migration-078-implementation-contract.md` | `2cba2e0603b8d4ca448d89b18bf616de2667a5a2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 76 | `docs/audits/AUD-128-operator-action-journal-implementation.md` | `bb4f8d7c1f29cc5926d645b34afcf5492f8a4964` | Historical audit/evidence; applicability must be checked against current main/tests |
| 77 | `docs/audits/AUD-129-admin-provider-refund-api.md` | `0ca706b12dbdce37a1cbb94006dc86b92b94264e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 78 | `docs/audits/AUD-130-staging-validation-runbook.md` | `e987cb2390db2797dd5e566c675421575c2b886a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 79 | `docs/audits/AUD-131-stuck-credit-reservation-inventory.md` | `7acd5278d123690da2fa73f187a06904ae1b0d76` | Historical audit/evidence; applicability must be checked against current main/tests |
| 80 | `docs/audits/AUD-132-gptunnel-cost-ledger-completeness.md` | `d0a15afa19e6e6a480a0faf01e1c18d974ea3208` | Historical audit/evidence; applicability must be checked against current main/tests |
| 81 | `docs/audits/AUD-133-prodamus-payment-lifecycle-and-refunds.md` | `4738bc5b20cdf36caf4b7bba8451050090bb5262` | Historical audit/evidence; applicability must be checked against current main/tests |
| 82 | `docs/audits/AUD-133-prodamus-payment-refund-lifecycle.md` | `a75e02379ad99a47be4e06a1e63991c840ef795b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 83 | `docs/audits/AUD-134-subscription-entitlement-lifecycle.md` | `f17c6f9e1948fc6ed91f164c68af6c3e21dfbb59` | Historical audit/evidence; applicability must be checked against current main/tests |
| 84 | `docs/audits/AUD-135-effective-tariff-state-consistency.md` | `415d52a59fff1eceb3e05954f6efc8bb7d8e6ba0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 85 | `docs/audits/AUD-136-admin-tariff-controls-and-stats.md` | `49f85fae953f0aef17766bc2efc8a94c1f283a14` | Historical audit/evidence; applicability must be checked against current main/tests |
| 86 | `docs/audits/AUD-137-tariff-feature-implementation-consistency.md` | `adea4e33fc700fcaaa6c8d571dccb1543bf57e6a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 87 | `docs/audits/AUD-138-pinterest-publishing-action-semantics.md` | `1961f18f1ec560e3b30db10e4f6dfb36b6b45801` | Historical audit/evidence; applicability must be checked against current main/tests |
| 88 | `docs/audits/AUD-139-pinterest-account-board-list-race.md` | `c6057d59c2c7d45d529c89183eb5281e53736078` | Historical audit/evidence; applicability must be checked against current main/tests |
| 89 | `docs/audits/AUD-140-pinterest-token-encryption-key-validation.md` | `34dcf7817e50cc1185fc283068350b1bbe7233c7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 90 | `docs/audits/AUD-141-pinterest-scheduler-recovery-and-cron-prerequisites.md` | `6ce35ae01c7ba5bfee0e80ae4b7b781d76249059` | Historical audit/evidence; applicability must be checked against current main/tests |
| 91 | `docs/audits/AUD-142-pinterest-unknown-publication-reconciliation.md` | `da2680147da9e0a49e559478c01f303141877e1c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 92 | `docs/audits/AUD-143-pinterest-operator-reconciliation-design-and-ci-runner-diagnosis.md` | `830921c055b531ce57b21983cd5ec184391c993c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 93 | `docs/audits/AUD-144-pinterest-publication-board-integrity.md` | `822af1b61ec2f5245b5edf2c1bf54e253a4a184e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 94 | `docs/audits/AUD-145-pinterest-operator-reconciliation-implementation-preflight.md` | `ba4858b0e694af35522b820e278fce678ebd7c8e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 95 | `docs/audits/AUD-146-credit-reservation-lifecycle-and-ci-follow-up.md` | `d70d0c0a7f7d9800f161837b643513c062196465` | Historical audit/evidence; applicability must be checked against current main/tests |
| 96 | `docs/audits/AUD-147-rls-boundary-and-migration-009-data-preservation.md` | `bd83224bc812460f6e9abc5acdd3f145488d4e5c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 97 | `docs/audits/AUD-148-admin-reconciliation-and-migration-009-preflight.md` | `7df7041c7201f8739800b37ed317201b5701454e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 98 | `docs/audits/AUD-159-pinterest-scheduler-recovery-and-operational-visibility.md` | `eefc7de71fe2a96df499a73d20c2024db1180ea9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 99 | `docs/audits/AUD-160-pinterest-operator-visibility.md` | `7f825bb0ac30360193963b74c2ceb47a053c04c0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 100 | `docs/audits/AUD-161-pinterest-read-only-operations-inventory.md` | `42b006d335f4019123114695af407b3f90c3078e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 101 | `docs/audits/AUD-162-pinterest-read-only-inventory-api.md` | `4de8c867eb836b7cf0a123f48499852a809c5b3d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 102 | `docs/audits/AUD-163-pinterest-read-only-admin-ui.md` | `95c8849de6b8fccb17e6b8b5303a5c454d1c7f05` | Historical audit/evidence; applicability must be checked against current main/tests |
| 103 | `docs/audits/AUD-164-pinterest-inventory-data-integrity.md` | `b885a8927920d0acd2e83dbcf6ff9b027a8c19f5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 104 | `docs/audits/AUD-165-pinterest-publication-lifecycle-concurrency.md` | `f264cae97ff3ebd0ac1d888e813714110b494b3e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 105 | `docs/audits/AUD-166-payment-order-identifier-hardening.md` | `4a32a7e100a0c3e0e0689a3c3107c74997486ffd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 106 | `docs/audits/AUD-167-admin-financial-operations-visibility.md` | `ccf875aaf622a23dd059b8ffe044b7c0b1277060` | Historical audit/evidence; applicability must be checked against current main/tests |
| 107 | `docs/audits/AUD-168-verification-email-url-privacy.md` | `38a1ec137bc80997e43962673b74391e7f61d404` | Historical audit/evidence; applicability must be checked against current main/tests |
| 108 | `docs/audits/AUD-169-board-load-error-state.md` | `a73aed3316bc36b936910ad9804f8b06ec9d5a16` | Historical audit/evidence; applicability must be checked against current main/tests |
| 109 | `docs/audits/AUD-169-pin-description-debounce-flush.md` | `f2d17fd513cda5a6a79303f94ea165b7d094cf58` | Historical audit/evidence; applicability must be checked against current main/tests |
| 110 | `docs/audits/AUD-170-pin-description-autosave.md` | `b791449f3e3247723482ac0b87a484994cd04d65` | Historical audit/evidence; applicability must be checked against current main/tests |
| 111 | `docs/audits/AUD-170-unsaved-pin-description-recovery.md` | `ee51e955725b8597504ce73e554de9e8f731b382` | Historical audit/evidence; applicability must be checked against current main/tests |
| 112 | `docs/audits/AUD-171-generation-recovery-storage-resilience.md` | `64670437913d75380f3d184564e8dfad5f7a033f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 113 | `docs/audits/AUD-172-saved-pins-response-integrity.md` | `d1c7d6d239ad55aeacd91a2c7f1b55fe614f842b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 114 | `docs/audits/AUD-173-pin-description-save-race.md` | `a404876aae9ea102aba8b4587c6aaa61f53f67d2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 115 | `docs/audits/AUD-174-flush-description-before-scheduling.md` | `8e8e41531344534f6279faaf1ad9d56e59138755` | Historical audit/evidence; applicability must be checked against current main/tests |
| 116 | `docs/audits/AUD-175-scheduled-pin-title-consistency.md` | `b25dc5636f01e551b2149e44c2e2dfaf804848ab` | Historical audit/evidence; applicability must be checked against current main/tests |
| 117 | `docs/audits/AUD-176-pin-title-keyboard-accessibility.md` | `d048c495c59d395d02236f78d7478b147fb3f7a3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 118 | `docs/audits/AUD-177-aspect-ratio-editor-responsiveness.md` | `c2c7b562c9a8ec454ed317a39675a468211e2c38` | Historical audit/evidence; applicability must be checked against current main/tests |
| 119 | `docs/audits/AUD-178-calendar-duplicate-submit-protection.md` | `5d98a1f0b8af9dc820311ba56c308bae6de54e14` | Historical audit/evidence; applicability must be checked against current main/tests |
| 120 | `docs/audits/AUD-179-calendar-schedule-action-lock.md` | `449b2343aee347953525d2f75c3ce850a96a6c98` | Historical audit/evidence; applicability must be checked against current main/tests |
| 121 | `docs/audits/AUD-180-calendar-load-failure-recovery.md` | `413cfc7c3aeeea9bf6c827eef1b7a8c4392208ac` | Historical audit/evidence; applicability must be checked against current main/tests |
| 122 | `docs/audits/AUD-181-cancelled-pinterest-schedule-status.md` | `5b9e64bd8767c40de7c0fcffe15b131a644abd76` | Historical audit/evidence; applicability must be checked against current main/tests |
| 123 | `docs/audits/AUD-182-pinterest-503-ambiguous-outcome.md` | `f5ce9f75c667d32face3393bd90d60fb01f58f71` | Historical audit/evidence; applicability must be checked against current main/tests |
| 124 | `docs/audits/AUD-183-pinterest-unknown-publication-reconciliation-ui.md` | `d879cd9cf4b169204600096dc50cb53d3840b2ae` | Historical audit/evidence; applicability must be checked against current main/tests |
| 125 | `docs/audits/AUD-184-pinterest-reconciliation-concurrency-conflicts.md` | `21211b13e41df8a23be75ce9febe7eede348fdca` | Historical audit/evidence; applicability must be checked against current main/tests |
| 126 | `docs/audits/AUD-185-pinterest-reconciliation-account-identity.md` | `514f31f95e8b8bbf9da92370bdf5a5f7ee7f97fe` | Historical audit/evidence; applicability must be checked against current main/tests |
| 127 | `docs/audits/AUD-186-pinterest-reconnect-schedule-recovery.md` | `54e89f01ae2002cf7da3534170ef70b74268ce92` | Historical audit/evidence; applicability must be checked against current main/tests |
| 128 | `docs/audits/AUD-187-pinterest-deleted-board-retry-fence.md` | `2aa43de18abbde3d23ab0404633d9829e0da4752` | Historical audit/evidence; applicability must be checked against current main/tests |
| 129 | `docs/audits/AUD-188-pinterest-board-failure-explanation.md` | `f2fcb8dd77b7ce3ad358f5bf92a7440324bb1cee` | Historical audit/evidence; applicability must be checked against current main/tests |
| 130 | `docs/audits/AUD-189-schedule-api-error-redaction.md` | `914af7151661d81d386bbeb5762495087c25038e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 131 | `docs/audits/AUD-190-safe-pinterest-board-reassignment.md` | `206022c839436b9171f6925e6b53e01e014ac66d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 132 | `docs/audits/AUD-191-pinterest-schedule-snapshot-retention.md` | `f7bdf3664ded885ccb6d9955db74705e38460252` | Historical audit/evidence; applicability must be checked against current main/tests |
| 133 | `docs/audits/AUD-192-pin-image-lifecycle-test-repair.md` | `3ea4173a945433955a6a0237af12397f60e42436` | Historical audit/evidence; applicability must be checked against current main/tests |
| 134 | `docs/audits/AUD-193-generation-reservation-crash-recovery.md` | `25a9d855130528e8e87316d8a869f2a5ad3c0b7f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 135 | `docs/audits/AUD-194-completed-image-upload-recovery.md` | `682b32cf59c4b7615319b1b11203bbb45c7d0cb0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 136 | `docs/audits/AUD-195-multi-pin-generation-recovery.md` | `6593095eb0c7e465a6571995316be21c7b030acd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 137 | `docs/audits/AUD-196-persistent-generation-recovery-identity.md` | `51a231b4bef12f3301ddef4e5f8e691fae952969` | Historical audit/evidence; applicability must be checked against current main/tests |
| 138 | `docs/audits/AUD-197-independent-generation-recovery-identities.md` | `fc18b7a93ee8292cc260a76a4032c4b86c46d2e1` | Historical audit/evidence; applicability must be checked against current main/tests |
| 139 | `docs/audits/AUD-198-secure-generation-idempotency-key-compatibility.md` | `5a252007183c5e0c4cb3889b42057f815d3b9fc3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 140 | `docs/audits/AUD-199-authenticated-generation-recovery-endpoint.md` | `8581c9a4918f3a27aa7b19c2d319f13604cb3f42` | Historical audit/evidence; applicability must be checked against current main/tests |
| 141 | `docs/audits/AUD-200-pending-generation-identity-enumeration.md` | `189b04bb0ae0ddb4564b932d81149579697c7ae9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 142 | `docs/audits/AUD-201-generation-recovery-panel.md` | `8e621c258288a55c9590e63f90ad5542b4790d6a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 143 | `docs/audits/AUD-202-generation-recovery-identity-validation.md` | `1746b7c800eae335e008288600a3a050d0926608` | Historical audit/evidence; applicability must be checked against current main/tests |
| 144 | `docs/audits/AUD-203-generated-result-validation.md` | `901959ee05969ecbbf666aa9268474061c545594` | Historical audit/evidence; applicability must be checked against current main/tests |
| 145 | `docs/audits/AUD-204-provider-image-result-url-validation.md` | `0786c66f5213164ebacc6069d9ed319d238efb39` | Historical audit/evidence; applicability must be checked against current main/tests |
| 146 | `docs/audits/AUD-205-quarantined-image-upload-conflict.md` | `187d872654a0ce82061e519ac3bf7c59114e7d7c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 147 | `docs/audits/AUD-206-stale-image-upload-diagnostics.md` | `b295a2915cebc498a0b1ecfc15eedb7e7e3d4f2b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 148 | `docs/audits/AUD-207-quarantined-image-upload-recovery.md` | `9762afd79a08eebca2dd63ac86a9eac05e753821` | Historical audit/evidence; applicability must be checked against current main/tests |
| 149 | `docs/audits/AUD-208-completed-image-public-url-fail-closed.md` | `4f529f5827d2db299442afb05424e0a011936473` | Historical audit/evidence; applicability must be checked against current main/tests |
| 150 | `docs/audits/AUD-209-idempotent-missing-image-deletion.md` | `1e88de0d1108f557499475b8a7fd8f3088a394b3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 151 | `docs/audits/AUD-210-deleted-image-path-tombstones.md` | `56c24c8fd9f7ae44b0a5f0588d357a99a670bd11` | Historical audit/evidence; applicability must be checked against current main/tests |
| 152 | `docs/audits/AUD-211-pricing-checkout-concurrency-guard.md` | `ec14b3ea77172924731576f30a6086657e6e3e67` | Historical audit/evidence; applicability must be checked against current main/tests |
| 153 | `docs/audits/AUD-212-transparent-ai-assistant-preview.md` | `c3bfe3cb52d3b1f8cb49e644588f6331353bc139` | Historical audit/evidence; applicability must be checked against current main/tests |
| 154 | `docs/audits/AUD-213-floating-strategist-demo-honesty-and-navigation.md` | `d9e6ab8f2bd99370efcdf1ae9f6ba4a69eeff54b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 155 | `docs/audits/AUD-214-timezone-preference-validation.md` | `9162ef4c42f41ca0618b1fd27d609f1035424e8f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 156 | `docs/audits/AUD-215-pinterest-publish-account-board-selection.md` | `5d2007e233fc24d25e218dedb89f7347c68270cc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 157 | `docs/audits/AUD-216-pinterest-failure-journal-write-safety.md` | `ac76cf494417783b9e4fc20a97cfdc8623c09fd7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 158 | `docs/audits/AUD-217-malformed-pinterest-token-expiry.md` | `b5efccfbf5d3a334a20e012e85468fae45a03da2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 159 | `docs/audits/AUD-218-pinterest-reauthorization-status-and-reconnect-ux.md` | `4b4bde82e8a5e6c5897ffeac39c2b5e72ad60eed` | Historical audit/evidence; applicability must be checked against current main/tests |
| 160 | `docs/audits/AUD-219-localized-pinterest-reauthorization-guidance.md` | `84f8158be5d16a856564b9e5383513653a9f016a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 161 | `docs/audits/AUD-220-pinterest-oauth-token-expiry-validation.md` | `47233e8e1f2c267e88bea759fc90b70f0927e1be` | Historical audit/evidence; applicability must be checked against current main/tests |
| 162 | `docs/audits/AUD-221-pinterest-worker-batch-resilience.md` | `b40748157d9ebe6e00742bd3d840c838e7578b3a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 163 | `docs/audits/AUD-222-repeatable-pinterest-schedule-reconciliation.md` | `7ccdff01fe26230a7631cfd49d0e710f95a81bdd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 164 | `docs/audits/AUD-223-pinterest-schedule-journal-identity.md` | `b0cc0ab044e013b820e8bd6c0a4761bff7d301dd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 165 | `docs/audits/AUD-224-pinterest-worker-claim-update-confirmation.md` | `7a31c2e7de24d7a782386f10de9a329c0fb57bb1` | Historical audit/evidence; applicability must be checked against current main/tests |
| 166 | `docs/audits/AUD-225-existing-publication-schedule-finalization.md` | `89098f7c11b04fe1e5db4d8b829ad2958f0dbc61` | Historical audit/evidence; applicability must be checked against current main/tests |
| 167 | `docs/audits/AUD-226-pinterest-worker-full-identity-fencing.md` | `7a04831a07c07bab4c754c66549423169e24e398` | Historical audit/evidence; applicability must be checked against current main/tests |
| 168 | `docs/audits/AUD-227-inactive-subscription-schedule-retry.md` | `e4a85ccfba0c3e361afd9a811a99b31bb8250fc8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 169 | `docs/audits/AUD-228-exact-pinterest-stale-schedule-recovery.md` | `2ff8a6b2fdafb86001835628b823c5e1f16b70ac` | Historical audit/evidence; applicability must be checked against current main/tests |
| 170 | `docs/audits/AUD-229-pinterest-schedule-remote-pin-identity-fencing.md` | `84c141805f72c38479d41b24061a632ae70397c6` | Historical audit/evidence; applicability must be checked against current main/tests |
| 171 | `docs/audits/AUD-230-pinterest-failed-board-reassignment-attempt-identity.md` | `a73e0d226d51d2917570793f0bcdd1d2eaf858da` | Historical audit/evidence; applicability must be checked against current main/tests |
| 172 | `docs/audits/AUD-231-pinterest-failed-schedule-retry-identity.md` | `1cb7c8d94b5d112ae0737ce069bd54c38eb40bfe` | Historical audit/evidence; applicability must be checked against current main/tests |
| 173 | `docs/audits/AUD-232-pinterest-retry-immutable-snapshot.md` | `efd2cec889046a26d6365eb76d1bb364e3bd715c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 174 | `docs/audits/AUD-233-pinterest-schedule-claim-token-response.md` | `26740be32726404d38be9470fe197cbcba7f0a76` | Historical audit/evidence; applicability must be checked against current main/tests |
| 175 | `docs/audits/AUD-234-pinterest-stale-worker-recovery-regression.md` | `9f0efdc58c3cdcc9da4bfefc7ef705802c9e7d25` | Historical audit/evidence; applicability must be checked against current main/tests |
| 176 | `docs/audits/AUD-235-pinterest-ambiguous-completion-ledger-recovery.md` | `5f560a146859f68bf29abced7532cef054f2d4bf` | Historical audit/evidence; applicability must be checked against current main/tests |
| 177 | `docs/audits/AUD-236-pinterest-unknown-recovery-creative-context.md` | `b029f27c51798269dcae683dc0a9f595b3c0e030` | Historical audit/evidence; applicability must be checked against current main/tests |
| 178 | `docs/audits/AUD-237-pinterest-schedule-claim-concurrency.md` | `9dc376c1d815797745e549f965d6e40279d4bf15` | Historical audit/evidence; applicability must be checked against current main/tests |
| 179 | `docs/audits/AUD-238-pinterest-cancellation-publication-race.md` | `5412d85f056c1ba3459bead4a80b5404b7e1493d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 180 | `docs/audits/AUD-239-pinterest-late-success-after-disconnect.md` | `f13d2b32af98b4e7ef73c8b0296c80510ff03f96` | Historical audit/evidence; applicability must be checked against current main/tests |
| 181 | `docs/audits/AUD-240-pinterest-stale-oauth-callback-after-reconnect.md` | `bf3ff40dc5adf34f1906183dfc74c2f5d471851e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 182 | `docs/audits/AUD-241-pinterest-refresh-rate-limit-recovery.md` | `bbe654d57f226f0f70f0c87050b0b0d068f30444` | Historical audit/evidence; applicability must be checked against current main/tests |
| 183 | `docs/audits/AUD-242-pinterest-expired-access-token-refresh.md` | `bd980ab24476d5fc2782c7ab7204aed1815cb8db` | Historical audit/evidence; applicability must be checked against current main/tests |
| 184 | `docs/audits/AUD-243-pinterest-retry-after-rate-limit.md` | `4ed4c7030f25a105bdbe51ad791271a5857aa9aa` | Historical audit/evidence; applicability must be checked against current main/tests |
| 185 | `docs/audits/AUD-244-pinterest-board-pagination-guard.md` | `c963e2ccc0f459a5ae0e90ef441ed5641ba6fa2f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 186 | `docs/audits/AUD-245-pinterest-boards-fetch-error-ui.md` | `a22535fe2afdb48e97790688ecebb746944cff8c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 187 | `docs/audits/AUD-246-calendar-slot-context-to-generator.md` | `ea832bfd71297a47092b14712059d45104894ba0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 188 | `docs/audits/AUD-247-publish-now-timezone-format.md` | `70ead1f6d0f85330e73ffdae620b85bb59d87733` | Historical audit/evidence; applicability must be checked against current main/tests |
| 189 | `docs/audits/AUD-248-saved-pin-record-validation.md` | `caac49d5b335b498bd865e8c7e6fe6966789f7c8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 190 | `docs/audits/AUD-249-pin-scoped-description-save-status.md` | `d35c8120ccd0b7531880a4cc42545cc5c3077a84` | Historical audit/evidence; applicability must be checked against current main/tests |
| 191 | `docs/audits/AUD-250-pin-description-editor-limit.md` | `a04be198aa856b9dc0e1c838a37889c49805d8aa` | Historical audit/evidence; applicability must be checked against current main/tests |
| 192 | `docs/audits/AUD-251-gif-pin-upload-mime-filter.md` | `6efe87abb4a52e95978d1751c6a6e56e6a2e9dbc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 193 | `docs/audits/AUD-252-pin-image-upload-error-responses.md` | `43081d0fa50d85be0aea8594c7b95de06bcae02f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 194 | `docs/audits/AUD-253-ipv6-upload-rate-limit-bypass.md` | `de3a3ba0fdb836bd9089807811c88b8074101c83` | Historical audit/evidence; applicability must be checked against current main/tests |
| 195 | `docs/audits/AUD-254-multipart-upload-limits.md` | `363a551e658dbc0b3d3f8af161d07ef98f2c6801` | Historical audit/evidence; applicability must be checked against current main/tests |
| 196 | `docs/audits/AUD-255-concurrent-pin-image-replacement.md` | `278210e6fd45849ca2e01a6e09904658980ca883` | Historical audit/evidence; applicability must be checked against current main/tests |
| 197 | `docs/audits/AUD-256-cryptographic-pin-image-paths-and-ci.md` | `05416a89575c18633e827496e55f03c9be094e3e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 198 | `docs/audits/AUD-257-image-path-database-compatibility.md` | `7ae9147627a6120f97d6f55cb2a3fd2ed3473a94` | Historical audit/evidence; applicability must be checked against current main/tests |
| 199 | `docs/audits/AUD-258-quarantined-image-inventory.md` | `24e8f203367dae45586a6530ffade69496fadce6` | Historical audit/evidence; applicability must be checked against current main/tests |
| 200 | `docs/audits/AUD-259-storage-delete-404-classification.md` | `e0b02a9339083d0dda378f554956b74ab6f8a200` | Historical audit/evidence; applicability must be checked against current main/tests |
| 201 | `docs/audits/AUD-260-idempotent-pin-image-finalization.md` | `e4fd24e976fd493b08717bf35587e089b2d7eee2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 202 | `docs/audits/AUD-261-failed-pin-image-deletion-recovery.md` | `8d5079506aeaab531d6300479b2b3e5ec3d0d7b2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 203 | `docs/audits/AUD-262-128-bit-image-deletion-claim-compatibility.md` | `08e04d53afa7d335945251de7a0a6dcc501d188b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 204 | `docs/audits/AUD-263-generated-image-journal-retention.md` | `b19a0fc111d0cdefe81525172edcabc7840d9179` | Historical audit/evidence; applicability must be checked against current main/tests |
| 205 | `docs/audits/AUD-264-generated-image-retention-inventory.md` | `d92e0db406f8aad36ec336b239fe35b14dbbd855` | Historical audit/evidence; applicability must be checked against current main/tests |
| 206 | `docs/audits/AUD-265-regeneration-replay-image-reference-guard.md` | `2ec656a47b4a1a72df65baf9c3108a9969020dcc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 207 | `docs/audits/AUD-266-replay-expiry-tombstones-and-retention-queue.md` | `0d7e88df28dd9868f93b44e646b6608493aeb592` | Historical audit/evidence; applicability must be checked against current main/tests |
| 208 | `docs/audits/AUD-268-upload-reservation-replay-reference-guard.md` | `28168ad3be3d4653e3c1d60c9bf76e5be72f8ee3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 209 | `docs/audits/AUD-269-transactional-expired-replay-reference-retirement.md` | `9833a3355b016bbf6bb4630218d28e45ff0b1ab6` | Historical audit/evidence; applicability must be checked against current main/tests |\n| 210 | `docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md` | `f1da6b17b49aecd6cbaf5a6dc1f0af5679133036` | Current SQL test 38 incident audit; source diagnosis and owner runtime evidence |
| 210 | `docs/audits/AUD-270-fenced-image-retention-queue-worker.md` | `b07db3b4f01a6c39e21a1e2e1cb030009682a7db` | Historical audit/evidence; applicability must be checked against current main/tests |
| 211 | `docs/audits/AUD-271-blocked-image-retention-queue-diagnostics.md` | `b0143068e85ebe9fa81f4e1729e3e60f28f0545d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 212 | `docs/audits/AUD-272-board-creation-retry-feedback.md` | `0548d24406f5d7dddeccaff29f98847895e34a77` | Historical audit/evidence; applicability must be checked against current main/tests |
| 213 | `docs/audits/AUD-273-resilient-board-loading.md` | `097747e9da4956661a4890f8c4852ae0bca5b5d3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 214 | `docs/audits/AUD-274-idempotent-board-creation.md` | `c1291bbb07e00b2d53fd04600a5b061a4005a451` | Historical audit/evidence; applicability must be checked against current main/tests |
| 215 | `docs/audits/AUD-275-board-description-patch.md` | `8f88f4fb500c1f1a2924378d4a67692ef2acc1e2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 216 | `docs/audits/AUD-276-pin-editing-race-safety.md` | `500df9dd2e0baf228ce8038391981bd0591951b3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 217 | `docs/audits/AUD-277-strict-board-and-pin-patch-fields.md` | `875ed628c43ab1f857ec0f09b964eedbb7af9143` | Historical audit/evidence; applicability must be checked against current main/tests |
| 218 | `docs/audits/AUD-278-board-update-delete-race.md` | `dcfec4cebf0ac7ca5d2f94129df1e0ef667ce168` | Historical audit/evidence; applicability must be checked against current main/tests |
| 219 | `docs/audits/AUD-279-localized-pin-description-save-feedback.md` | `6de0b66f7aa5e34b44bd2aa85124ac29bdbe2acf` | Historical audit/evidence; applicability must be checked against current main/tests |
| 220 | `docs/audits/AUD-280-pin-description-label-association.md` | `6988f7322a9d0dd1d1b25935b2597e3e039f6728` | Historical audit/evidence; applicability must be checked against current main/tests |
| 221 | `docs/audits/AUD-281-per-pin-save-queue.md` | `f53e25aee6a508a3fec008036a45776b260e48de` | Historical audit/evidence; applicability must be checked against current main/tests |
| 222 | `docs/audits/AUD-282-freeze-pin-edits-during-scheduling.md` | `aaf88b936cc2fb63226a7ec65cab93058a1860d4` | Historical audit/evidence; applicability must be checked against current main/tests |
| 223 | `docs/audits/AUD-283-reconcile-ambiguous-schedule-creation.md` | `0dd2cda8af9f592dd34bad97eb2a142f7fe92610` | Historical audit/evidence; applicability must be checked against current main/tests |
| 224 | `docs/audits/AUD-284-reconcile-lost-schedule-mutations.md` | `6976955acbe5dec0886ad46650a03cd05c6f3d0a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 225 | `docs/audits/AUD-285-idempotent-schedule-cancellation.md` | `3f4532177e46ffad3e43894a66b85c21b964c229` | Historical audit/evidence; applicability must be checked against current main/tests |
| 226 | `docs/audits/AUD-286-worker-claim-aware-schedule-reconciliation.md` | `627ade8e74ae553de7fe7621c265de7f3019c2d5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 227 | `docs/audits/AUD-287-reconcile-ambiguous-schedule-cancellation.md` | `3d73ce2a8463410c583868e2237fccf687195e5b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 228 | `docs/audits/AUD-288-strict-schedule-list-validation.md` | `6b91740763754bd50cffbcfe25573de7d48e65b0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 229 | `docs/audits/AUD-289-safe-calendar-restoration.md` | `8bd4a98badb3619367a936de7c548a34d8373ab0` | Historical audit/evidence; applicability must be checked against current main/tests |
| 230 | `docs/audits/AUD-290-failed-publication-retry-explanations.md` | `c27d0554cf2c9ed14b2bd9c3f9b8a3a60c6ca6c7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 231 | `docs/audits/AUD-291-owner-scoped-pinterest-retry-metadata.md` | `f22b8b075789b5e3c70376a0b921e170167943ec` | Historical audit/evidence; applicability must be checked against current main/tests |
| 232 | `docs/audits/AUD-292-pinterest-completion-claim-release.md` | `8bc83032eecb32fd116bcb4dbec2330749e9ffae` | Historical audit/evidence; applicability must be checked against current main/tests |
| 233 | `docs/audits/AUD-293-strict-pinterest-publication-ledger-identity.md` | `5904d81dd8bc44eecfbbac513f3a6e5fe52e8258` | Historical audit/evidence; applicability must be checked against current main/tests |
| 234 | `docs/audits/AUD-294-pinterest-reconciliation-response-integrity.md` | `37c2354a15bb3d0dcc3940ba4d0da47ce69eb5ea` | Historical audit/evidence; applicability must be checked against current main/tests |
| 235 | `docs/audits/AUD-295-pinterest-admin-inventory-stale-response.md` | `24dd59b5e37d38ae122b74e1437cc908fcf0fa83` | Historical audit/evidence; applicability must be checked against current main/tests |
| 236 | `docs/audits/AUD-296-repair-idempotent-board-migration.md` | `751057f626d37a358ae13dceaf57f88d806fdfd9` | Historical audit/evidence; applicability must be checked against current main/tests |
| 237 | `docs/audits/AUD-297-board-response-metadata.md` | `a467203b9c8f1cf24b1dd7176701787c5540f3fc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 238 | `docs/audits/AUD-298-project-response-owner-identity.md` | `6b70a39e39c6a479b44b0362e303258fa4d06f3a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 239 | `docs/audits/AUD-299-single-flight-project-provisioning.md` | `34fe3afdb76560a5bb4b91d82907884182877af7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 240 | `docs/audits/AUD-300-deterministic-project-provisioning-order.md` | `9038e504bdc5a2cbd858a4967e3a6b2c8ce64780` | Historical audit/evidence; applicability must be checked against current main/tests |
| 241 | `docs/audits/AUD-301-pinterest-generator-user-switch.md` | `95becc8374729408050601a752a022da9385467d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 242 | `docs/audits/AUD-302-pin-description-save-board-switch-race.md` | `2f442689ec0b630dd3ee3446861074ddfeea16ce` | Historical audit/evidence; applicability must be checked against current main/tests |
| 243 | `docs/audits/AUD-303-pending-pin-description-card-switch.md` | `e0cb24654cd76f245c0f89004d1f26d87cd1cd4a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 244 | `docs/audits/AUD-304-pin-title-confirmed-rollback.md` | `70a8b1e066b7c1a09baf8e86af14d0f888ea7dda` | Historical audit/evidence; applicability must be checked against current main/tests |
| 245 | `docs/audits/AUD-305-pin-aspect-ratio-confirmed-rollback.md` | `76523bcc90b618346889ae6164f03ad5a1d6b154` | Historical audit/evidence; applicability must be checked against current main/tests |
| 246 | `docs/audits/AUD-306-calendar-account-switch-isolation.md` | `dd148076e20256648913f11d043bcadecd405f78` | Historical audit/evidence; applicability must be checked against current main/tests |
| 247 | `docs/audits/AUD-307-manual-review-queue-account-isolation.md` | `a381521f9b2cf7c0d8fb8656e6a024ea48bf02a3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 248 | `docs/audits/AUD-308-payment-idempotency-key-release.md` | `55b10ca52c57d865c21013a53b7fd460c168ef01` | Historical audit/evidence; applicability must be checked against current main/tests |
| 249 | `docs/audits/AUD-326-authentication-registration-session-review.md` | `2c247ecee480e274aeb0e109c2a709a37333d3ef` | Historical audit/evidence; applicability must be checked against current main/tests |
| 250 | `docs/audits/AUD-327-cross-account-api-isolation-review.md` | `50757bc59f12e3cca67624abe7cc96119e9f2a71` | Historical audit/evidence; applicability must be checked against current main/tests |
| 251 | `docs/audits/AUD-328-credit-payment-financial-integrity-review.md` | `2df26d0fc1dafd2d9b3fc6fb47e01662a65619a3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 252 | `docs/audits/AUD-329-gptunnel-generation-spend-controls-review.md` | `f7efe5b1501d08bb9325312787ec504992b7495b` | Historical audit/evidence; applicability must be checked against current main/tests |
| 253 | `docs/audits/AUD-330-ai-provider-entrypoint-spend-control-inventory.md` | `5fe2c3cfa19f317e48f4f2f36633ff28f0c11323` | Historical audit/evidence; applicability must be checked against current main/tests |
| 254 | `docs/audits/AUD-331-durable-text-operation-accounting-design.md` | `f3f628a19b5d0243bec337d4681348b607b2f9a7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 255 | `docs/audits/AUD-332-frontend-legacy-text-routes-compatibility.md` | `bd13caad1e058b4fae0ee7e0759d5e2ac9601890` | Historical audit/evidence; applicability must be checked against current main/tests |
| 256 | `docs/audits/AUD-333-backend-legacy-text-endpoint-consumer-review.md` | `ad1bd5192231c397e13107da565e9dec8f46f1aa` | Historical audit/evidence; applicability must be checked against current main/tests |
| 257 | `docs/audits/AUD-334-bounded-gptunnel-text-output-validation.md` | `81d3e2f0f0e1e98541b74a4bb71f0c350b5aca03` | Historical audit/evidence; applicability must be checked against current main/tests |
| 258 | `docs/audits/AUD-335-schema-compatibility-parser-tests.md` | `30f406fbe882475b08305d812640a8c76077e2dd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 259 | `docs/audits/AUD-336-backend-ci-validation-coverage.md` | `d1cd586d2ff66a4baac329bd7697491b21b76212` | Historical audit/evidence; applicability must be checked against current main/tests |
| 260 | `docs/audits/AUD-337-ai-generation-callsite-spend-review.md` | `9236481723d41df3f93c2b30f21829a2881bbc34` | Historical audit/evidence; applicability must be checked against current main/tests |
| 261 | `docs/audits/AUD-338-bounded-pin-plan-validation.md` | `6275b0bc77ff11b98ccfd816d6c2f74a5866593e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 262 | `docs/audits/AUD-339-gptunnel-missing-text-cost-policy.md` | `b5b7cfa474c42897487cd4f747030a6522aba31d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 263 | `docs/audits/AUD-340-ci-postgres-integration-coverage.md` | `488317bdce3d795d72f9f71d2220779b604ef1c2` | Historical audit/evidence; applicability must be checked against current main/tests |
| 264 | `docs/audits/AUD-340-gptunnel-usage-numeric-coercion.md` | `05b0789f4edeb2e2fb4c45d209cba5b499119027` | Historical audit/evidence; applicability must be checked against current main/tests |
| 265 | `docs/audits/AUD-341-text-usage-journal-failure-boundary.md` | `44124642cc849c440c70f04603ed1f8f35a89e83` | Historical audit/evidence; applicability must be checked against current main/tests |
| 266 | `docs/audits/AUD-342-pin-generation-recovery-boundaries.md` | `c1dd8ff95734d718adbd8a34939cc5f62bd7bd49` | Historical audit/evidence; applicability must be checked against current main/tests |
| 267 | `docs/audits/AUD-343-atomic-text-plan-journal.md` | `fefaae9665a03926a02018d5f51332c1851d9f0a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 268 | `docs/audits/AUD-344-gptunnel-text-request-recovery-contract.md` | `f09c385952f88e2750bea48b5a0bcf37cd2d3524` | Historical audit/evidence; applicability must be checked against current main/tests |
| 269 | `docs/audits/AUD-345-restart-recovery-reservations-and-pinterest-worker.md` | `b25c9c70bd9ec8e42240d14e509204698d1c3202` | Historical audit/evidence; applicability must be checked against current main/tests |
| 270 | `docs/audits/AUD-346-prodamus-payment-credit-and-refund-integrity.md` | `c881a41dca14059f71bb83dc423c964ed9de1601` | Historical audit/evidence; applicability must be checked against current main/tests |
| 271 | `docs/audits/AUD-347-supabase-data-access-and-backup-readiness.md` | `e542c852585a6f147e990e8bd9e7c4335468bbe5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 272 | `docs/audits/AUD-348-disaster-recovery-and-failure-scenarios.md` | `47c966824e03f14bc192ac5febd8466285edc82c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 273 | `docs/audits/AUD-349-capacity-performance-and-horizontal-scaling.md` | `cdd94325f539d2ea5e2859949761e6f2092dbd66` | Historical audit/evidence; applicability must be checked against current main/tests |
| 274 | `docs/audits/AUD-350-privacy-data-lifecycle-and-disclosure-review.md` | `3f6d52b0e5a582b949627ad68c0764ff218a6ceb` | Historical audit/evidence; applicability must be checked against current main/tests |
| 275 | `docs/audits/AUD-351-logging-redaction-and-operational-data-retention.md` | `23b6bf23d2525d284a64ff101af2b335c8cc1ccb` | Historical audit/evidence; applicability must be checked against current main/tests |
| 276 | `docs/audits/AUD-352-safe-structured-logging-foundation.md` | `fb43e1f98980847ac184180b838497af80678183` | Historical audit/evidence; applicability must be checked against current main/tests |
| 277 | `docs/audits/AUD-353-payment-pinterest-and-auth-log-migration.md` | `930044ffa714b451fddd2cb050ef811f4377a0cc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 278 | `docs/audits/AUD-354-remaining-backend-log-sweep.md` | `4acf40c089946396d89c511877ee9e994baf67a8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 279 | `docs/audits/AUD-355-request-correlation-and-worker-log-hardening.md` | `ead606b4992afb280f8f4a4290bd1db2d411224c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 280 | `docs/audits/AUD-356-background-dispatch-correlation-context.md` | `a2954d8244fd73754e05f3f36c5e45ebde82fc97` | Historical audit/evidence; applicability must be checked against current main/tests |
| 281 | `docs/audits/AUD-357-logger-input-validation-and-output-channels.md` | `a5e8a4ab407d3d31425da7424782bd4b50452007` | Historical audit/evidence; applicability must be checked against current main/tests |
| 282 | `docs/audits/AUD-358-alternate-logging-and-process-diagnostics.md` | `f0094583812a06a8932eda1a25f31969c69e2b5f` | Historical audit/evidence; applicability must be checked against current main/tests |
| 283 | `docs/audits/AUD-359-fatal-process-handling.md` | `87c27fd629456700b69ea6179b815b32e931e040` | Historical audit/evidence; applicability must be checked against current main/tests |
| 284 | `docs/audits/AUD-360-process-startup-and-shutdown-audit.md` | `5a076821d3b2011e476ca3f95bd110d3cf2e2872` | Historical audit/evidence; applicability must be checked against current main/tests |
| 285 | `docs/audits/AUD-361-background-worker-and-queue-observability.md` | `ea011d513898ed569e4c78d21b6ad110e64366e7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 286 | `docs/audits/AUD-362-pinterest-scheduler-heartbeat-integration.md` | `b8afa55468b1001e6a127251e9667a49d9bb08e7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 287 | `docs/audits/AUD-363-pinterest-scheduler-route-and-heartbeat-fencing.md` | `5e478a622142f9e255f0112ec2212c77ef003314` | Historical audit/evidence; applicability must be checked against current main/tests |
| 288 | `docs/audits/AUD-364-pinterest-publication-recovery-sql-contracts.md` | `5510ec917532eae6c56fbe625103192564580401` | Historical audit/evidence; applicability must be checked against current main/tests |
| 289 | `docs/audits/AUD-365-pinterest-backend-security-boundaries.md` | `e43219d118aabc4b5f2ca88e66916de50b8d0757` | Historical audit/evidence; applicability must be checked against current main/tests |
| 290 | `docs/audits/AUD-366-data-access-and-admin-boundaries.md` | `34b5f630eda7a81e2fae2e9ba4f93597d82cf646` | Historical audit/evidence; applicability must be checked against current main/tests |
| 291 | `docs/audits/AUD-367-prodamus-payment-integrity.md` | `04d798bbb96430b947365cf062d6010519eea868` | Historical audit/evidence; applicability must be checked against current main/tests |
| 292 | `docs/audits/AUD-368-generation-financial-integrity.md` | `2f8d846fc793a8ea34a2c2a056ff880be057cd79` | Historical audit/evidence; applicability must be checked against current main/tests |
| 293 | `docs/audits/AUD-369-storage-recovery-and-retention.md` | `edc0ffdbaa7e23bbce7ad78115688bd4c9b9ba5e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 294 | `docs/audits/AUD-370-independent-backup-and-restore-readiness.md` | `e36332a4b0d04181758e3eca336483a031dda514` | Historical audit/evidence; applicability must be checked against current main/tests |
| 295 | `docs/audits/AUD-371-migration-chain-integrity.md` | `16397918a8fa2874ea97d8dad3afd955d6ffcc90` | Historical audit/evidence; applicability must be checked against current main/tests |
| 296 | `docs/audits/AUD-371-pinterest-key-rotation-and-escrow-readiness.md` | `b5ae1a9dddc53e70dbe323dde9b5c19c9231781e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 297 | `docs/audits/AUD-372-account-deletion-and-data-lifecycle.md` | `4360ff291eb586b1ae0a1d0c7201ecd00c4d9f41` | Historical audit/evidence; applicability must be checked against current main/tests |
| 298 | `docs/audits/AUD-373-financial-ledger-and-balance-reconciliation.md` | `aa92009e8d352ec7872641c3a2391cca1dbea8cd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 299 | `docs/audits/AUD-374-authentication-recovery-and-session-lifecycle.md` | `e2a5c8bc142081bc8c8d70d0a58e200eee573ab7` | Historical audit/evidence; applicability must be checked against current main/tests |
| 300 | `docs/audits/AUD-375-user-data-access-and-public-image-privacy.md` | `ba778c135c739b0c61ae23309612b85709d15cee` | Historical audit/evidence; applicability must be checked against current main/tests |
| 301 | `docs/audits/AUD-376-background-workers-and-queue-recovery.md` | `5f63f185463f1e328c31f9517dae6ac48e7d5f9d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 302 | `docs/audits/AUD-377-gptunnel-generation-and-image-recovery.md` | `ca428a9e7feab2f0cb086e03dae58f5ea50252be` | Historical audit/evidence; applicability must be checked against current main/tests |
| 303 | `docs/audits/AUD-378-frontend-api-contracts-and-session-failures.md` | `fa4a0b91e4fe96d8a127cc9bd1a2072b88deb788` | Historical audit/evidence; applicability must be checked against current main/tests |
| 304 | `docs/audits/AUD-379-pin-editing-drafts-and-concurrency.md` | `42f6625b90fc2bb9791bf18c9dad6cd8a2c7b9bb` | Historical audit/evidence; applicability must be checked against current main/tests |
| 305 | `docs/audits/AUD-380-calendar-schedule-lifecycle-and-mutation-contract.md` | `692243167a7c2f5e0ba46cce771f269b9f83369a` | Historical audit/evidence; applicability must be checked against current main/tests |
| 306 | `docs/audits/AUD-381-calendar-interactions-and-dst-edge-cases.md` | `3404475810df2e582821e203babd7b310023741d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 307 | `docs/audits/AUD-381-pinterest-account-recovery-and-image-retention.md` | `bd95fbe62fbd73ada71ae730c7d48b9024a9a9d5` | Historical audit/evidence; applicability must be checked against current main/tests |
| 308 | `docs/audits/AUD-382-pinterest-account-lifecycle-and-reconnect-ux.md` | `645ad07c351af625353a96ac03d6f18988cafa8c` | Historical audit/evidence; applicability must be checked against current main/tests |
| 309 | `docs/audits/AUD-383-pinterest-disconnect-ui-reconciliation.md` | `09a882cd47427caf3a2003c62f1bed75897a3698` | Historical audit/evidence; applicability must be checked against current main/tests |
| 310 | `docs/audits/AUD-384-pinterest-publish-outcome-classification.md` | `d945025f571cf0947a62a95a43f52352664e9ba8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 311 | `docs/audits/AUD-385-pinterest-ambiguous-publication-recovery.md` | `02aaa71c2267de69b9bd069236ae15e0e0331432` | Historical audit/evidence; applicability must be checked against current main/tests |
| 312 | `docs/audits/AUD-386-pinterest-scheduler-worker-resilience.md` | `ac65a29c89db378dc6721a4a915773e2d779140d` | Historical audit/evidence; applicability must be checked against current main/tests |
| 313 | `docs/audits/AUD-387-cross-system-backup-consistency.md` | `f116714168c1e5d594fcb1c5e5c557d42bd74a82` | Historical audit/evidence; applicability must be checked against current main/tests |
| 314 | `docs/audits/AUD-388-financial-ledger-restore-reconciliation.md` | `40334b89fd4ec154165d43df4338abdafc70bcab` | Historical audit/evidence; applicability must be checked against current main/tests |
| 315 | `docs/audits/AUD-389-account-deletion-lifecycle.md` | `188258302fb70cfd8cbddaa39cd60848f9f36f07` | Historical audit/evidence; applicability must be checked against current main/tests |
| 316 | `docs/audits/AUD-390-account-lifecycle-architecture.md` | `e3b8687f6eac6275fcb7de47dfa216698bd0bacd` | Historical audit/evidence; applicability must be checked against current main/tests |
| 317 | `docs/audits/AUD-391-auth-lifecycle-deletion-gates.md` | `1b729659ae9bf3cde66a529ae51868eec1776295` | Historical audit/evidence; applicability must be checked against current main/tests |
| 318 | `docs/audits/AUD-391-authentication-and-deletion-gates.md` | `9b78ae86b6de376ca28fc4ccaa10faaea00a7572` | Historical audit/evidence; applicability must be checked against current main/tests |
| 319 | `docs/audits/AUD-392-financial-settlement-deletion-fencing.md` | `f13a8f563d20124ba43d0bad5ac5f7ec65f8c29e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 320 | `docs/audits/AUD-393-generation-deletion-spend-fencing.md` | `7a022d03a7538663a9197000a389397e1bde8af8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 321 | `docs/audits/AUD-394-pinterest-deletion-fencing.md` | `7b2cc4ac9808365fc585a20ccf8597b21773bb50` | Historical audit/evidence; applicability must be checked against current main/tests |
| 322 | `docs/audits/AUD-395-account-data-inventory-and-erasure-boundaries.md` | `9dbbd900adac25c13a6515ed4c7fa65ef38871f3` | Historical audit/evidence; applicability must be checked against current main/tests |
| 323 | `docs/audits/AUD-396-executable-account-deletion-workflow-architecture.md` | `6c38b6f9f2fcc70c64d343acca609e832d0e7d63` | Historical audit/evidence; applicability must be checked against current main/tests |
| 324 | `docs/audits/AUD-397-account-deletion-postgres-schema-design.md` | `6c785321aa3f12db97cd5aba435f83df3c8a94a8` | Historical audit/evidence; applicability must be checked against current main/tests |
| 325 | `docs/audits/AUD-398-account-deletion-rpc-and-concurrency-contract.md` | `a87f70c24628035d5c6f70b1f7df9d220b12aa24` | Historical audit/evidence; applicability must be checked against current main/tests |
| 326 | `docs/audits/AUD-399-cross-domain-lock-order-map.md` | `5dba6141af8dfc5befdee214129b7baf1dee0fdc` | Historical audit/evidence; applicability must be checked against current main/tests |
| 327 | `docs/audits/AUD-400-prodamus-receipt-entitlement-contract.md` | `22b8bf937dde4d1d9caf66281316de88550d140e` | Historical audit/evidence; applicability must be checked against current main/tests |
| 328 | `docs/audits/AUD-401-supabase-preflight-and-payment-deletion-race-harness.md` | `c96abfb6e0e170422ec1671621ea8c96400b16ca` | Historical audit/evidence; applicability must be checked against current main/tests |
| 329 | `docs/backend-audit/01-core-modules.md` | `90e7412dc5ed23b1b6f4ad5b979eb67d7091203d` | Thematic backend audit; runtime gates separate |
| 330 | `docs/backend-audit/02-auth-account-lifecycle.md` | `f9e857fcc24d8939009e0299f2af4af36d39e38d` | Thematic backend audit; runtime gates separate |
| 331 | `docs/backend-audit/03-billing-credits-prodamus.md` | `e8648abf1a975261c8773ea3ac97bb1a7ea06032` | Thematic backend audit; runtime gates separate |
| 332 | `docs/backend-audit/04-gptunnel-pinterest-admin.md` | `30772514fc553aa27bae709b32299e1fb7201ed1` | Thematic backend audit; runtime gates separate |
| 333 | `docs/backend-audit/05-pinterest-oauth-account.md` | `53aac08f197d35914930d247a4940a76eb6379e6` | Thematic backend audit; runtime gates separate |
| 334 | `docs/backend-audit/06-pinterest-scheduler-worker.md` | `6d8a9f9b92c1ef10e6398767a9ad21f84f1beea1` | Thematic backend audit; runtime gates separate |
| 335 | `docs/backend-audit/07-image-storage-lifecycle.md` | `b47a2abebd24b9bf9f425e46e678a651977cf58f` | Thematic backend audit; runtime gates separate |
| 336 | `docs/backend-audit/08-project-board-pin-account-deletion.md` | `61b0aaa4e24426111fe96f7e83898a3047d59e81` | Thematic backend audit; runtime gates separate |
| 337 | `docs/backend-audit/09-index-api-map.md` | `afe668bf7b8164cafaa3ea74389a9c1d4aadb502` | Thematic backend audit; runtime gates separate |
| 338 | `docs/backend-audit/10-platform-primitives.md` | `8533d2d34d3b81094e6814dc0bf2523d52f53b17` | Thematic backend audit; runtime gates separate |
| 339 | `docs/backend-audit/11-rpc-contracts.md` | `e412434a3a20d6c1584e0d15845eb240ef0e401a` | Thematic backend audit; runtime gates separate |
| 340 | `docs/backend-audit/12-verification-script-migration-replay.md` | `333e6ff06e7b4dd23532662258e722097262ca34` | Thematic backend audit; runtime gates separate |
| 341 | `docs/backend-audit/13-sql-migration-static-review.md` | `bfe71e29410fa7cbff6a33c31b4dacbcbce2cd07` | Thematic backend audit; runtime gates separate |
| 342 | `docs/backend-audit/14-sql-integration-test-inventory.md` | `4216cb86f871b101c21243c3458bf482ea655f1a` | Thematic backend audit; runtime gates separate |
| 343 | `docs/backend-audit/15-verification-workflow-and-concurrency-review.md` | `25dd0298cb57782c03254aede0c2216837946bd0` | Thematic backend audit; runtime gates separate |
| 344 | `docs/database.md` | `78fd6259c9784841ed79e3cb15ac703181960a7d` | Reviewed/reconciled 2026-11-16; see audit reports |
| 345 | `docs/domain-setup.md` | `db3fd2a252a7562dc71d0df94bdd451e62eab705` | Reviewed/reconciled 2026-11-16; see audit reports |
| 346 | `docs/email-setup.md` | `7d47c08c48490b34735424086767eee6efa2f5d0` | Reviewed/reconciled 2026-11-16; see audit reports |
| 347 | `docs/frontend-audit/01-auth-shell-api.md` | `80bbcde3fc6c99eb2b11163ca92f44f4e5e74979` | Thematic frontend audit; current UI/tests must be checked |
| 348 | `docs/frontend-audit/02-session-hydration-and-board-contracts.md` | `84452b6ba7ea9b7daef08db03036b0e1d9edb16b` | Thematic frontend audit; current UI/tests must be checked |
| 349 | `docs/frontend-audit/03-generation-recovery-and-pin-editing.md` | `89d2674f88b5960f5fe67c3ae55043878ea07bc2` | Thematic frontend audit; current UI/tests must be checked |
| 350 | `docs/frontend-audit/04-pinterest-publishing-and-account-lifecycle.md` | `32392067f86940ccf64bc026b11c487acdbc76a3` | Thematic frontend audit; current UI/tests must be checked |
| 351 | `docs/frontend-audit/05-calendar-scheduling-and-owner-fencing.md` | `0c0d438b7a4ae1b34eeed0c762810ca96d7133a0` | Thematic frontend audit; current UI/tests must be checked |
| 352 | `docs/frontend-audit/06-billing-credits-and-checkout.md` | `3c0f11915df2faee83be269c60dcbf9624c75767` | Thematic frontend audit; current UI/tests must be checked |
| 353 | `docs/frontend-audit/07-admin-account-privacy-legal.md` | `fb72d9c2746de6659966856ac63ae3fa4b900eb8` | Thematic frontend audit; current UI/tests must be checked |
| 354 | `docs/frontend-audit/08-api-error-localization.md` | `4411234ebebb713e6b8b066db3673e86c1291819` | Thematic frontend audit; current UI/tests must be checked |
| 355 | `docs/frontend-audit/09-board-category-localization.md` | `99d38d4d8ba1707796717fefa4b8c8a5fa37ce11` | Thematic frontend audit; current UI/tests must be checked |
| 356 | `docs/launch-steps.md` | `538d074c2bccd0eb24b2aa550b1b3d2c2340de83` | Reviewed/reconciled 2026-11-16; see audit reports |
| 357 | `docs/payments-prodamus.md` | `5a82dc7d9d045e2ed56960cd2ce69ff8d37769fe` | Reviewed/reconciled 2026-11-16; see audit reports |
| 358 | `docs/pinterest/application-description.md` | `8fdbf4da245df4a8971d0e778a0f7f506adae1ce` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 359 | `docs/pinterest/demo-video-script.md` | `2d92a1e45a7d3dd1cff54105fcfaaadf86ba7e63` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 360 | `docs/pinterest/multi-account-architecture.md` | `5eb15d0590cf2196b1b6e5d672713e5cfd5023e3` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 361 | `docs/pinterest/scheduler-setup.md` | `614d3f61ad9c3c3961f1ad35df82235c3f4b887e` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 362 | `docs/pinterest/scopes-justification.md` | `c016c77e455915f7430b4ca6e26e6391faa97f6d` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 363 | `docs/pinterest/submission-checklist.md` | `5e572600b39fd3cabefa97835033405cbb40c2eb` | Pinterest product/API/submission; live OAuth/approval requires verification |
| 364 | `docs/proposals/account-deletion-lock-order-aud-399.md` | `0265018a48ac2c3292d9c10a0297953e414124b0` | Proposal/design; not an applied migration |
| 365 | `docs/proposals/account-deletion-rpc-contracts-aud-398.md` | `72dcca97b5aac32b1eff6ad3338d6e6e610643e9` | Proposal/design; not an applied migration |
| 366 | `docs/proposals/account-deletion-schema-aud-397.sql` | `1dea3ef0039aaccdd9af15491022059030b33089` | Proposal/design; not an applied migration |
| 367 | `docs/proposals/prodamus-deletion-race-test-contract-aud-401.md` | `70e250f52fabd547fb640bf385453a9f559d0278` | Proposal/design; not an applied migration |
| 368 | `docs/proposals/prodamus-receipt-entitlement-sql-contract-aud-400.md` | `fe6f402b64772f364034cb845e47b38da8855132` | Proposal/design; not an applied migration |
| 369 | `docs/runbooks/account-data-deletion-manifest-aud-395.md` | `227320988f3aaf702fcf3f25dd5884c980c2bce9` | Operational runbook; code/environment/approval review required |
| 370 | `docs/runbooks/account-deletion-aud-372.md` | `95dbb3b22ee052704ac3dd8ed0edb738288dc1ea` | Operational runbook; code/environment/approval review required |
| 371 | `docs/runbooks/account-deletion-aud-389.md` | `4cecf1f2b658dd7bea892c8be6f3dd14215d4e27` | Operational runbook; code/environment/approval review required |
| 372 | `docs/runbooks/account-deletion-design.md` | `1fd5bf98ebfac6d11e69e8bb3ae75ec1874d926f` | Operational runbook; code/environment/approval review required |
| 373 | `docs/runbooks/account-deletion-rpc-concurrency-aud-398.md` | `eaa0f8394673e42c3d467ab4d7362d3b46db59e9` | Operational runbook; code/environment/approval review required |
| 374 | `docs/runbooks/account-deletion-schema-review-aud-397.md` | `9b85d6cacd5d4cf5049bc6507ecb27865908d813` | Operational runbook; code/environment/approval review required |
| 375 | `docs/runbooks/account-deletion-workflow-aud-396.md` | `f61f37beed9fdab90afa6a1eb6129bf922230266` | Operational runbook; code/environment/approval review required |
| 376 | `docs/runbooks/authentication-deletion-gates-aud-391.md` | `d66874203e61d7d3897e7aab7cff8a90eeff983f` | Operational runbook; code/environment/approval review required |
| 377 | `docs/runbooks/authentication-recovery-aud-374.md` | `1d059c968b477202ae5bf91157f6c2b0ea2ac4b8` | Operational runbook; code/environment/approval review required |
| 378 | `docs/runbooks/background-queue-operations-aud-376.md` | `96c0f2c8dfa3a7b4940389bfdd95ea13623e54ac` | Operational runbook; code/environment/approval review required |
| 379 | `docs/runbooks/backup-restore-aud-370.md` | `13218a00967a1aaea25059f0f5211f325ba74fb6` | Operational runbook; code/environment/approval review required |
| 380 | `docs/runbooks/backup-restore-aud-387.md` | `9f826a48002fd7a577247e5363ef7edef64c3818` | Operational runbook; code/environment/approval review required |
| 381 | `docs/runbooks/calendar-timezone-and-interaction-aud-381.md` | `d4dad9274d5ffbcc943a230be697722bf1a479bc` | Operational runbook; code/environment/approval review required |
| 382 | `docs/runbooks/cross-domain-lock-order-remediation-aud-399.md` | `c8923e550c0ca654bb17e15ee8ce752e0cbf10aa` | Operational runbook; code/environment/approval review required |
| 383 | `docs/runbooks/financial-balance-reconciliation-aud-373.md` | `d2ec4c4f55b9f8f6414402646144c3828cee859c` | Operational runbook; code/environment/approval review required |
| 384 | `docs/runbooks/financial-deletion-fencing-aud-392.md` | `0f0e526ea26848cd586d4c2573154bb4ee0b4ef1` | Operational runbook; code/environment/approval review required |
| 385 | `docs/runbooks/financial-restore-reconciliation-aud-388.md` | `40bee7aa1695edf0190310bf70b60b48c0434c0a` | Operational runbook; code/environment/approval review required |
| 386 | `docs/runbooks/frontend-auth-and-api-recovery-aud-378.md` | `b2d08ee3a5e8d075a86db0b7a224ceea9efbad17` | Operational runbook; code/environment/approval review required |
| 387 | `docs/runbooks/generation-deletion-fencing-aud-393.md` | `cbd45b15da4e527179e1d772be60a78498d657ac` | Operational runbook; code/environment/approval review required |
| 388 | `docs/runbooks/gptunnel-generation-recovery-aud-377.md` | `69e850e153af708fab38587456d0bef4b78cba68` | Operational runbook; code/environment/approval review required |
| 389 | `docs/runbooks/pin-editing-and-image-lifecycle-aud-379.md` | `564d93932391eeaf262a94d1d4040a62b75006d3` | Operational runbook; code/environment/approval review required |
| 390 | `docs/runbooks/pinterest-ambiguous-publication-recovery-aud-385.md` | `ec30fc05311ffe78a6722cf8a9cae74d0bd058fc` | Operational runbook; code/environment/approval review required |
| 391 | `docs/runbooks/pinterest-calendar-recovery-aud-380.md` | `88bb2af59eb8900bf5a85a9b0f959f60f66732c7` | Operational runbook; code/environment/approval review required |
| 392 | `docs/runbooks/pinterest-deletion-fencing-aud-394.md` | `ff0a3113e7a44e6c52d4d9d4c8e1a2daab552456` | Operational runbook; code/environment/approval review required |
| 393 | `docs/runbooks/pinterest-disconnect-and-reconnect-aud-382.md` | `5b1c4f7e312036ab0782abea7588fa9a85502ce8` | Operational runbook; code/environment/approval review required |
| 394 | `docs/runbooks/pinterest-disconnect-ui-recovery-aud-383.md` | `87691d8c0a312a8bf90ec68780178b703d78424c` | Operational runbook; code/environment/approval review required |
| 395 | `docs/runbooks/pinterest-key-rotation-aud-371.md` | `7c03dc58ab11bc1cc6c5665c8ee9468e71449a58` | Operational runbook; code/environment/approval review required |
| 396 | `docs/runbooks/pinterest-publication-outcome-recovery-aud-384.md` | `113697f825e656a48c470e74bbd2187b0fb7164b` | Operational runbook; code/environment/approval review required |
| 397 | `docs/runbooks/pinterest-reconnect-and-image-retention-aud-381.md` | `0fee6629d159465829a9969d67f6bd79089e8f20` | Operational runbook; code/environment/approval review required |
| 398 | `docs/runbooks/pinterest-scheduler-operations-aud-386.md` | `18b02f92a935f92e07321afe6be9f01543315e39` | Operational runbook; code/environment/approval review required |
| 399 | `docs/runbooks/prodamus-deletion-race-aud-401.md` | `822ef2d4856617e3dfc4428954b7d393ebb556dc` | Operational runbook; code/environment/approval review required |
| 400 | `docs/runbooks/prodamus-receipt-entitlement-aud-400.md` | `2fe426d7cea8fbaa1f0c64852830689464b3fcf1` | Operational runbook; code/environment/approval review required |
| 401 | `docs/runbooks/prodamus-refunds.md` | `cd16fe41c735f0325f6a206d859c79c9482fa65a` | Operational runbook; code/environment/approval review required |
| 402 | `docs/runbooks/public-pin-image-handling-aud-375.md` | `170db484f694b13c3fad66334611e73211787edc` | Operational runbook; code/environment/approval review required |
| 403 | `docs/runbooks/release-line.md` | `ca56773268024b6c851b61600be5a8b16373a4de` | Operational runbook; code/environment/approval review required |
| 404 | `docs/storage-lifecycle.md` | `870605f72ea42835d9784120ba0b4ed6d6bb6c69` | Inventory only; content review pending |
| 405 | `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md` | `ba261b16cb5531af089aee7ef5bac54a43a79add` | Execution evidence; includes exact owner-provided migration replay procedure and PASS evidence |
| 413 | `docs/audits/2026-11-17-postgres-integration-test-28-approved-pin-fixture-and-runner-contract.md` | `69644726ac758451bc1455b9a16f9f2ab319e1e2` | Follow-up audit: migration-148 approved-pin fixture requirement, stale 10–152 Node contract, exact owner evidence and rerun gates |

## Inventory findings

- Files registered: 404.
- Markdown: 403; SQL: 1.
- Repeated AUD identifiers: 40; do not rename/delete automatically because historical links may depend on them.

| Audit ID | Files sharing the ID |
|---|---|
| AUD-125 | `docs/audits/AUD-125-immutable-provider-refund-operator-journal.md`; `docs/audits/AUD-125-operator-action-journal-migration-design.md` |
| AUD-133 | `docs/audits/AUD-133-prodamus-payment-lifecycle-and-refunds.md`; `docs/audits/AUD-133-prodamus-payment-refund-lifecycle.md` |
| AUD-169 | `docs/audits/AUD-169-board-load-error-state.md`; `docs/audits/AUD-169-pin-description-debounce-flush.md` |
| AUD-170 | `docs/audits/AUD-170-pin-description-autosave.md`; `docs/audits/AUD-170-unsaved-pin-description-recovery.md` |
| AUD-340 | `docs/audits/AUD-340-ci-postgres-integration-coverage.md`; `docs/audits/AUD-340-gptunnel-usage-numeric-coercion.md` |
| AUD-370 | `docs/audits/AUD-370-independent-backup-and-restore-readiness.md`; `docs/runbooks/backup-restore-aud-370.md` |
| AUD-371 | `docs/audits/AUD-371-migration-chain-integrity.md`; `docs/audits/AUD-371-pinterest-key-rotation-and-escrow-readiness.md`; `docs/runbooks/pinterest-key-rotation-aud-371.md` |
| AUD-372 | `docs/audits/AUD-372-account-deletion-and-data-lifecycle.md`; `docs/runbooks/account-deletion-aud-372.md` |
| AUD-373 | `docs/audits/AUD-373-financial-ledger-and-balance-reconciliation.md`; `docs/runbooks/financial-balance-reconciliation-aud-373.md` |
| AUD-374 | `docs/audits/AUD-374-authentication-recovery-and-session-lifecycle.md`; `docs/runbooks/authentication-recovery-aud-374.md` |
| AUD-375 | `docs/audits/AUD-375-user-data-access-and-public-image-privacy.md`; `docs/runbooks/public-pin-image-handling-aud-375.md` |
| AUD-376 | `docs/audits/AUD-376-background-workers-and-queue-recovery.md`; `docs/runbooks/background-queue-operations-aud-376.md` |
| AUD-377 | `docs/audits/AUD-377-gptunnel-generation-and-image-recovery.md`; `docs/runbooks/gptunnel-generation-recovery-aud-377.md` |
| AUD-378 | `docs/audits/AUD-378-frontend-api-contracts-and-session-failures.md`; `docs/runbooks/frontend-auth-and-api-recovery-aud-378.md` |
| AUD-379 | `docs/audits/AUD-379-pin-editing-drafts-and-concurrency.md`; `docs/runbooks/pin-editing-and-image-lifecycle-aud-379.md` |
| AUD-380 | `docs/audits/AUD-380-calendar-schedule-lifecycle-and-mutation-contract.md`; `docs/runbooks/pinterest-calendar-recovery-aud-380.md` |
| AUD-381 | `docs/audits/AUD-381-calendar-interactions-and-dst-edge-cases.md`; `docs/audits/AUD-381-pinterest-account-recovery-and-image-retention.md`; `docs/runbooks/calendar-timezone-and-interaction-aud-381.md`; `docs/runbooks/pinterest-reconnect-and-image-retention-aud-381.md` |
| AUD-382 | `docs/audits/AUD-382-pinterest-account-lifecycle-and-reconnect-ux.md`; `docs/runbooks/pinterest-disconnect-and-reconnect-aud-382.md` |
| AUD-383 | `docs/audits/AUD-383-pinterest-disconnect-ui-reconciliation.md`; `docs/runbooks/pinterest-disconnect-ui-recovery-aud-383.md` |
| AUD-384 | `docs/audits/AUD-384-pinterest-publish-outcome-classification.md`; `docs/runbooks/pinterest-publication-outcome-recovery-aud-384.md` |
| AUD-385 | `docs/audits/AUD-385-pinterest-ambiguous-publication-recovery.md`; `docs/runbooks/pinterest-ambiguous-publication-recovery-aud-385.md` |
| AUD-386 | `docs/audits/AUD-386-pinterest-scheduler-worker-resilience.md`; `docs/runbooks/pinterest-scheduler-operations-aud-386.md` |
| AUD-387 | `docs/audits/AUD-387-cross-system-backup-consistency.md`; `docs/runbooks/backup-restore-aud-387.md` |
| AUD-388 | `docs/audits/AUD-388-financial-ledger-restore-reconciliation.md`; `docs/runbooks/financial-restore-reconciliation-aud-388.md` |
| AUD-389 | `docs/audits/AUD-389-account-deletion-lifecycle.md`; `docs/runbooks/account-deletion-aud-389.md` |
| AUD-391 | `docs/audits/AUD-391-auth-lifecycle-deletion-gates.md`; `docs/audits/AUD-391-authentication-and-deletion-gates.md`; `docs/runbooks/authentication-deletion-gates-aud-391.md` |
| AUD-392 | `docs/audits/AUD-392-financial-settlement-deletion-fencing.md`; `docs/runbooks/financial-deletion-fencing-aud-392.md` |
| AUD-393 | `docs/audits/AUD-393-generation-deletion-spend-fencing.md`; `docs/runbooks/generation-deletion-fencing-aud-393.md` |
| AUD-394 | `docs/audits/AUD-394-pinterest-deletion-fencing.md`; `docs/runbooks/pinterest-deletion-fencing-aud-394.md` |
| AUD-395 | `docs/audits/AUD-395-account-data-inventory-and-erasure-boundaries.md`; `docs/runbooks/account-data-deletion-manifest-aud-395.md` |
| AUD-396 | `docs/audits/AUD-396-executable-account-deletion-workflow-architecture.md`; `docs/runbooks/account-deletion-workflow-aud-396.md` |
| AUD-397 | `docs/audits/AUD-397-account-deletion-postgres-schema-design.md`; `docs/proposals/account-deletion-schema-aud-397.sql`; `docs/runbooks/account-deletion-schema-review-aud-397.md` |
| AUD-398 | `docs/audits/AUD-398-account-deletion-rpc-and-concurrency-contract.md`; `docs/proposals/account-deletion-rpc-contracts-aud-398.md`; `docs/runbooks/account-deletion-rpc-concurrency-aud-398.md` |
| AUD-399 | `docs/audits/AUD-399-cross-domain-lock-order-map.md`; `docs/proposals/account-deletion-lock-order-aud-399.md`; `docs/runbooks/cross-domain-lock-order-remediation-aud-399.md` |
| AUD-400 | `docs/audits/AUD-400-prodamus-receipt-entitlement-contract.md`; `docs/proposals/prodamus-receipt-entitlement-sql-contract-aud-400.md`; `docs/runbooks/prodamus-receipt-entitlement-aud-400.md` |
| AUD-401 | `docs/audits/AUD-401-supabase-preflight-and-payment-deletion-race-harness.md`; `docs/proposals/prodamus-deletion-race-test-contract-aud-401.md`; `docs/runbooks/prodamus-deletion-race-aud-401.md` |
| AUD-074 | `docs/audits/AUD-074-multi-pin-provider-accounting.md`; `docs/audits/AUD-074-multipin-provider-outcomes.md` |
| AUD-075 | `docs/audits/AUD-075-exact-provider-quote-reservation.md`; `docs/audits/AUD-075-exact-quote-and-reservation-lifecycle.md` |
| AUD-089 | `docs/audits/AUD-089-prodamus-credit-fulfillment.md`; `docs/audits/AUD-089-prodamus-late-success-credit-fulfillment.md` |
| AUD-098 | `docs/audits/AUD-098-email-outbox-health-diagnostics.md`; `docs/audits/AUD-098-email-outbox-health-monitoring.md` |

## Review sequence

1. Current owner-facing and release-critical docs.
2. Operational runbooks: validate each procedure against current implementation, migration prerequisites, destructive effects and approvals.
3. Backend/frontend audit packages: map each report to current source/tests.
4. Historical AUD reports: retain evidence and add current resolution pointers.
5. Proposals: compare with migrations now in main; label implemented, superseded or still proposed.
6. Refresh blob SHAs after documentation edits; do not mark inventory as content review.

- `scripts/verify-integration.ps1` — guarded PostgreSQL SQL integration runner; identity check normalizes `inet_server_addr()` via `host(...)`; blob `1fe066227a40d1dfef1df55a63babfec9d56403f`; includes per-migration progress, expanded pre-018 catalog diagnostics and verbose SQL errors. Owner retest passed identity guard but stopped at migration 018 constraint collision; disposable DB cleanup confirmed.
- `backend/test/postgres-integration-runner-contract.test.js` — contract test includes inet/CIDR identity normalization assertion; blob `c7b449c128154d7f0cc87170d6cabab5f0e9c87e`; asserts expanded catalog diagnostics and verbose SQL errors are present.

- Latest verification note: successful migration replay (`001_baseline.sql` + `010–148`, 139 migrations) remains PASS. Separate SQL integration runner passed identity guard, created and cleaned disposable DB, then stopped at `018_preferred_language.sql` because `users_preferred_language_check` already exists. Inline assertions and 46 SQL tests remain NOT RUN. See `docs/PROJECT_STATE.md`, `docs/USER_ACTIONS.md`, and the PowerShell audit.

- Owner supplied the complete PowerShell transcript for the successful `verify.ps1 -MigrationsOnly` replay: canonical baseline plus 139 migrations, disposable database cleanup, explicit `MIGRATION REPLAY PASSED`. Full guarded procedure is now recorded in `PROJECT_STATE.md` and the PowerShell audit. Do not conflate it with the separate SQL integration runner / 46 tests.

- Migration 018 collision owner transcript and static investigation recorded in `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`; latest audit blob `ee0b19a86883ef6bbd909198e0252938af030eee`.

- Owner retest on `2ced4164` showed no matching constraint rows immediately before migration 018 despite the duplicate-constraint error; expanded catalog/verbose error diagnostics are committed but untested. SQL integration remains blocked; 46 SQL tests NOT RUN.


- `scripts/verify-integration.ps1` — fixed read-only pre-018 diagnostic concatenation by casting PostgreSQL catalog `contype` and `relkind` fields to text; source change not yet runtime-tested.
- `backend/test/postgres-integration-runner-contract.test.js` — added assertion for explicit catalog-field casts; not yet executed.
- Owner retest at `d48fdde9`: diagnostic query itself failed with `text || "char"` before migration 018; disposable DB cleanup confirmed; inline assertions and 46 SQL tests NOT RUN. Full sequence recorded in project journal, UA-004 and audit section 9.


### 2026-11-17 follow-up verification of diagnostic type fix

- Current `scripts/verify-integration.ps1` blob: `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; commit: `da8e094521b261ea7e7cef5831077dace38f3160`.
- Current `backend/test/postgres-integration-runner-contract.test.js` blob after regex-literal correction: `e13642f1f1b89c16308a0cd5905b7e6324ab5d6f`; latest commit: `86030613b17984237576f0974359785a4c4c947d`. The source assertion requires both explicit casts; test execution remains unverified.
- Current audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md` blob: `341b36e21e3a87491328639b20e7f0dff3a66df9`; commit: `a53fbb5475bf45f39805f8e28bbfc76536fef248`.
- Current `docs/PROJECT_STATE.md` blob: `8f5ee24ecf3e1b00b512aec6e9718bb6ea2ce989`; commit: `3fa1173ba69a45807cb431a8f53461fb301f4959`.
- Current `docs/USER_ACTIONS.md` blob: `ce3c499ceac7236db4a97544464a8c3dd6ae386d`; commit: `b3b3b75c4af6e6c4afcb58aef1c84f263f1ee117`.
- The diagnostic query's PostgreSQL internal-char concatenation failure, owner transcript, successful disposable-database cleanup, exact assistant source changes and non-executed checks are recorded in audit section 9, project journal and UA-004.


### 2026-11-17 owner contract retest and stale assertion correction

- Owner evidence: Node contract suite at `844514ab` = 9/10 (one stale diagnostic-heading expectation); PowerShell Parser API = PASS. No integration runner was invoked in this retest.
- Corrected test commit: `a4472b204bf6c66f02c0adb8c9d1db79579c47ea`; current test blob: `902a0d700a1b145d7e48ad5f0cc856c5bd6f99a1`.
- Current runner blob (unchanged in this action): `74c128b4c6933b8b5aba888e4abeb01200df2ab6`.
- Current `docs/PROJECT_STATE.md` blob: `2420a185371423e34bf0d6cc8776f0eef96c24f8`; `docs/USER_ACTIONS.md` blob: `a08b2fa6935034448233acde93a66d82655840e2`; audit blob: `fa1a0c3539960eb23eb689e1a5c20e248cdd489e`.
- Documentation commits: audit `87774a5a71e32df31e5462dc2983de2e3cde5fcf`; project state `25dfa968a426f381c1c044c82692e8dcaca2b397`; owner actions `7482053cda2a3e5a816480a84bb1fc7ba420e427`.
- Corrected contract test has not yet been run. Integration gate remains blocked and must not be reported as passed.


### 2026-11-17 owner contract retest — all 10 Node checks pass

- Owner pulled local `main` from `844514ab` to `7f0084ca`; clean status was shown before pull.
- Owner Node contract test: **10/10 PASS**. This is source-contract validation only; no PostgreSQL runner, migrations, inline assertions or 46 SQL integration tests were executed in this transcript. PowerShell Parser API has not yet been rerun on this revision.
- Current runner blob: `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; current contract test blob: `902a0d700a1b145d7e48ad5f0cc856c5bd6f99a1`.
- Updated project state blob: `85c7714d45501c12a9966ec6002845f7c03de52e`; commit `4bd6cc3cd6f2070f5185f7307a1728e2f79a331c`.
- Updated owner action log blob: `9877a7c40832a11d8c399377484b454e897cd782`; commit `60b44756632af4c0f370fb1ebd7918631eb86df2`.
- Updated PowerShell audit blob: `79259954dbcc9173abeae9a809aa13ee65304d58`; commit `2c796056ae507e518cfe831470cc6ed4aef27b8c`.
- The three documents record the transcript, exact results, assistant retrieval/documentation actions, scope limits and next gate. SQL integration remains NOT PASSED pending a fresh parser check and full guarded run.


### 2026-11-17 owner PowerShell Parser API retest — PASS

- Owner ran `System.Management.Automation.Language.Parser::ParseFile` on `scripts/verify-integration.ps1`; observed output: `PASS: PowerShell parser`. This is syntax-only and does not execute the integration runner or SQL tests.
- Source files checked from current GitHub `main`: runner blob `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; Node contract test blob `902a0d700a1b145d7e48ad5f0cc856c5bd6f99a1` (owner previously reported 10/10 Node contract checks passing).
- Updated `docs/PROJECT_STATE.md`: blob `211af8e6f65cdfa5c9e6c26d9fb6c66a2eac7c2f`, commit `5723804046062bfffb9e15dcefb8e974ef88a28f`.
- Updated `docs/USER_ACTIONS.md`: blob `5dd62234e6e7cda721dd9ac9d32532a35d59e4c6`, commit `3fd024e2f58aaf71be3f936aa4bf53b4d2ccd778`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `e59353eb22ef58dc2eff1dd278b522d730193baf`, commit `fcb3414b40d2787d973583b5d0908bf80fa45cd9`.
- All three chronological documents record the owner transcript, why this check was performed, exact result, what it does not prove, assistant retrieval/documentation actions, and next step. SQL integration remains NOT PASSED pending a full guarded run and confirmed cleanup.


### 2026-11-17 runner launch blocked by execution policy

- Owner's direct `.\scripts\verify-integration.ps1` invocation was rejected before script body execution: `PSSecurityException / UnauthorizedAccess`, scripts disabled by system execution policy. No database or SQL test stage was reached.
- Current source reviewed: runner blob `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; contract test blob `902a0d700a1b145d7e48ad5f0cc856c5bd6f99a1`.
- Updated `docs/PROJECT_STATE.md`: blob `af6d7c0310f8360770eca142ba4b5441b20a6724`, commit `c436b55ec9c9628dcad065f3d8aa020ef7bef8b0`.
- Updated `docs/USER_ACTIONS.md`: blob `b36b978b7ce50904b38abda73f19cb7f4c117140`, commit `1927e29f01638664debdb36c66bf3e236603f2ec`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `c2383332a5612c992e8d28efe7c27fa8e7d5d35b`, commit `7687f11667a2e56fb86699b1db2eb0b907e7613d`.
- The chronology includes the owner error transcript, assistant retrieval and source-inspection actions, why the script did not run, security boundaries and process-scoped retry command. Retry: `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-integration.ps1`; no persistent policy changes, no secrets in command line/chat. SQL integration remains NOT PASSED.


### 2026-11-17 runner blocked by local main synchronization guard

- Owner's process-scoped invocation fetched `origin/main` from `7f0084ca` to `b8d04ffc`, then stopped because local HEAD `7f0084ca8ff0681b56c214c3f7020f9d029c2ef5` differed from origin/main `b8d04ffc9636fb7f4bc506aaf06f9bd6c86241cc`.
- Runner source blob inspected: `74c128b4c6933b8b5aba888e4abeb01200df2ab6`. Guard order confirms the comparison occurs before secure password prompt and disposable database creation; no PostgreSQL or SQL test stage ran.
- Updated `docs/PROJECT_STATE.md`: blob `0fdeb823c82722832bb702bf31ca359d4fa2e90c`, commit `ad62012c4e0f21d75957dd99cf64a2c680537a58`.
- Updated `docs/USER_ACTIONS.md`: blob `b90f530b7957d9f4583786065e18b79c66a34411`, commit `8e7638748e46fe12d8bc2b8b8131eaa8868e204d`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `5df7b1df04995c0b6ef8addaf0dfc4a3f53da3b4`, commit `9050a6e0dcd4d5b79a5a2926f69b7b5db80e3e76`.
- Documentation records both direct and process-scoped invocations, exact Git hashes, assistant source inspection, the reason for the guard, and the safe fast-forward-only next step. SQL integration remains NOT PASSED.


### 2026-11-17 owner confirms synchronized checkout

- Owner's `git status --short` was empty; `git pull --ff-only origin main` fast-forwarded local main to `95b7aa3c`; `git rev-parse HEAD` and `git rev-parse origin/main` both returned `95b7aa3cadfdb0b5d213ec65d2d61cf47ffcf990`.
- Runner source blob inspected: `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; Node contract test blob: `902a0d700a1b145d7e48ad5f0cc856c5bd6f99a1`.
- Updated `docs/PROJECT_STATE.md`: blob `beb2d57081131d66651042c561512cd071e364e9`, commit `596c06489b73e7d46facecf54cd5ee6aa66f4e84`.
- Updated `docs/USER_ACTIONS.md`: blob `d1f522ab22ba7cd16b5ffa2d49c01dde99b2dc3d`, commit `50469b50a89a9f56a38d3242d0ef6b3a88bff30e`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `00f5cfb24c2e77a9f8ac7c68def926bf1ec77bb0`, commit `720743a6c9c543b976bff64b6c351d890f088f8f`.
- Recorded owner transcript, exact Git result, assistant retrieval/source-inspection/documentation steps and next gate. Git synchronization is PASS; SQL integration remains NOT PASSED pending a successful guarded run and confirmed cleanup.


### 2026-11-17 second stale-main stop — assistant sequencing mistake recorded

- Owner's runner fetch moved remote from `95b7aa3c` to `a98f8821`; local HEAD remained `95b7aa3cadfdb0b5d213ec65d2d61cf47ffcf990`. The runner correctly stopped at its synchronization guard before password prompt or DB creation.
- Assistant accountability: documentation commit `a98f8821` was created after the owner's previous pull; assistant then incorrectly instructed an immediate rerun without another pull. This avoidable sequencing error is documented; user followed assistant's instruction.
- Runner source blob inspected: `74c128b4c6933b8b5aba888e4abeb01200df2ab6`.
- Updated `docs/PROJECT_STATE.md`: blob `845e33d31cf5ee403ebd1b1a03f3486ba0b16868`, commit `cb872c0ec6ad2f7d738421b57a80d752c5e86675`.
- Updated `docs/USER_ACTIONS.md`: blob `8b9a411914297ab9d1953b4790dc39f0b32b855c`, commit `a39e11efb0ec36329f838a2dc56504037af5797d`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `44eb7367c71e2cc66492b8df5632ad9c94746235`, commit `c2c472365d517777bfc40ca8532458720cd369d9`.
- Corrective sequence is now explicit: after this documentation commit, owner must fast-forward local main, verify HEAD equals origin/main, then run the guarded script without an intervening assistant commit. Each later assistant commit to main requires a fresh pull before another runner invocation. SQL integration remains NOT PASSED.


### 2026-11-17 — integration attempt reached migration 018; disposable DB cleanup confirmed

- Owner local main and origin/main matched at `13166c8cd476a13a787e9584f5b914430f702cc1`. Guarded runner verified temporary server identity, applied fixture and migrations 010–017, then failed during migration 018. No inline assertions or SQL integration tests ran.
- Disposable DB `pinposy_sqlint_318fd598c73448c5` was explicitly dropped and absence confirmed by runner message `Removed disposable database ...`.
- Root cause remains unresolved: supplied PowerShell output is mojibake and shows SQLSTATE 00000 NOTICE from `DROP CONSTRAINT IF EXISTS`, not a reliable actual ERROR. Do not treat the NOTICE as the failure or make speculative migration edits.
- Inspected source blobs: runner `74c128b4c6933b8b5aba888e4abeb01200df2ab6`; migration 018 `4f524034d8504c3111e376fb91b30e65a8b86884`; fixture `49a817c5e238eda201b8821a9c052585f36e0217`; SQL manifest `aa773d020841f6925b4f63f4a6d96fb95cf4e3a6`; baseline `105a13cfba4746206191dcf2bd68d5514912f08c`.
- Updated `docs/PROJECT_STATE.md`: blob `e6b73e120349295e50e08e3b341c7d4cc88e9b29`, commit `6beaa951ec797c97dd6551b122d550afe505f49c`.
- Updated `docs/USER_ACTIONS.md`: blob `450ce57b14b16274628425ceec77676ba9b8d586`, commit `f6c987c6ed8c3517574bdd407e3401201b89a36e`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `4eccd5a7a562d5f65769346a11a9c8cce80df358`, commit `e2318da231a6f783ea82d9e3803009e3d45ec70b`.
- Next step: improve diagnostic fidelity to preserve exact psql ERROR/SQLSTATE and inspect catalog state around each migration 018 statement, then rerun only via guarded disposable DB. SQL integration remains NOT PASSED.


### 2026-11-17 — psql native stderr and UTF-8 diagnostics patch

- Diagnosis: with script-wide `$ErrorActionPreference = 'Stop'`, Windows PowerShell 5.1 may promote native `psql.exe` stderr NOTICE records to terminating PowerShell errors before `$LASTEXITCODE` is inspected. Owner's previous exception surfaced SQLSTATE 00000 NOTICE instead of the runner's `psql failed (exit N)` wrapper; garbled Cyrillic indicated output decoding mismatch. This is a high-confidence runner diagnosis pending guarded runtime verification, not proof of a migration 018 SQL defect.
- Runner updated to temporarily set error preference Continue and Console.OutputEncoding UTF-8 for the psql invocation, capture merged output and native exit code, then restore both settings in finally. Runner commit `b5b43c86213209e1cacefd8807fce188439dc11d`; blob `d1137519b254f31a8d669405d355956b1fb23ddf`.
- Added two Node contract tests for stderr/exit-code/restoration and UTF-8/restoration. Test commit `e24511b5219315928baefb3563ef959c16cc86ec`; blob `088c23d854c9be56320b2728f1e4cbe6b107f8a5`. Source inspection confirms 12 test declarations; tests have NOT been executed.
- Updated `docs/PROJECT_STATE.md`: blob `19961060f7cf3cb57d03fd67d1c64115c269f140`, commit `b188384f4f8937089520eb57d368c97461d363f2`.
- Updated `docs/USER_ACTIONS.md`: blob `86f4269af47e9255000508c79c61e4a3a82c432b`, commit `cac6ebf1f4c8615e9dcfa9d761f1afe852570765`.
- Updated audit `docs/audits/2026-11-17-powershell-runner-utf8-bom-fix.md`: blob `907ca3901be6bb28b5dd974949ee5f491a701fbb`, commit `cbe06c671877548e19b95b64e5fff11f3df678cb`.
- Next: owner must pull after all docs commits, execute `node --test backend/test/postgres-integration-runner-contract.test.js`, run PowerShell parser check, then guarded disposable integration runner. SQL integration remains NOT PASSED.


### 2026-11-17 owner integration run — first SQL test exposes Pinterest reconciliation defect

- Owner sync: local `HEAD` = `origin/main` = `c047f44cce666e6dbe844cf318a4b314dd60040c`; clean worktree before pull.
- Node runner contract: 12/12 PASS; PowerShell Parser: PASS.
- Guarded runner: fixture PASS; migrations 010–148 (139) PASS; both inline assertions PASS; SQL test 1/46 failed at `pinterest-unknown-schedule-reconciliation.integration.sql:110` with `schedule remote pin identity conflict incorrectly promoted schedule`, psql exit 3.
- Disposable DB `pinposy_sqlint_b39373fd69614fe7` cleanup confirmed by runner's explicit removal message. SQL tests 2–46 NOT RUN; overall SQL integration NOT PASSED.
- Source blobs inspected: test `20f04be636298e0cdb33ce1725cd2558e4121e9e`; migrations 091 `6da23cf6851e28e8fbecbf4d7a3831008ab9c86b`, 092 `acca458a7c4abb236ea056e18c46c0628355ceb4`, 093 `03d126ad051bd192d32a64d06ac0f5b9e007e895`, 148 `5bdad254de1d4bb19d68bd9618561da55216f9b8`.
- Static migration 093 appears to contain the expected guard against replacing a pre-existing schedule remote pin ID, but runtime test says the schedule was promoted. Root cause unresolved; next action is to expose actual post-call values and `pg_get_functiondef` in the failing test, then inspect later overrides. No speculative migration edit.
- New audit: `docs/audits/2026-11-17-pinterest-unknown-schedule-reconciliation-test-failure.md`; created in commit `d0733ff55659b9d54adc2fc6a7df2b5a2084c26f`.

### 2026-11-17 — Pinterest reconciliation runtime diagnostics

- Updated failing SQL test `backend/test/pinterest-unknown-schedule-reconciliation.integration.sql`: blob `95d01cccc1e8ec722b5c101e9a7939cda1b393c0`, commit `aa1eb96daaf4b2d3148f596372850e43b5052b7a`. Failure output now includes reconciliation row count, actual schedule status/remote ID, and effective `pg_get_functiondef()`; expected behavior unchanged. Runtime execution pending.
- Updated `docs/PROJECT_STATE.md`: blob `7ccc0e744641e70fd2df61038212ce8569fa7f63`, commit `fbbb4ec6f02cf4411a8ce2bff0dfc05aee886545`.
- Updated `docs/USER_ACTIONS.md`: blob `9691d0c097fad7b2ae39e4a8676e61629b40fd32`, commit `9e5905db2a0cf2595da188bf2c64b1c2f4de35ad`.
- Updated audit `docs/audits/2026-11-17-pinterest-unknown-schedule-reconciliation-test-failure.md`: blob `51387b8125d7bcfcfa843bf54b18332afe57ff1d`, commit `14b130ffbce6011cdd1eb585222ccb3fd9b8ec87`.
- Assistant performed GitHub source reads/updates only; did not run SQL, Node, PowerShell or PostgreSQL. SQL integration remains NOT PASSED.


### 2026-11-17 — PostgreSQL integration fixture correction

- `db/migrations/001_baseline.sql` defines `public.users.is_admin boolean default false`; the CI workflow fixture and `backend/test/postgres-integration-upgrade-fixture.sql` both omitted it. The owner run reached SQL test 3/46 and failed on this fixture/schema mismatch; disposable DB cleanup was confirmed.
- Workflow blob: `b1e054a50fc7a8ad3c742a2fecc94a41e0d5bf9c` (commit `763f91a0e58a505df9823f37479a08a08856f388`).
- Standalone upgrade fixture blob: `3cc57549972b13d2d83bd2ec58330eae1d8c527f` (commit `698bcb4b07df2b636a4378679dbbc1de55f69ac2`).
- Runner contract test blob: `ff9fdd0b166093cbb78c6dd9426cb3d98fcbb239` (commit `7a9a53f9bae5fdce29d4941295e17ce8b802985a`); adds an explicit baseline-column assertion and retains workflow/fixture equality.
- Incident audit: `docs/audits/2026-11-17-postgres-integration-fixture-is-admin-missing.md`, created in commit `918f0bbf97d51514f1ed74b5785c4bbebdfc7210`.
- Runtime verification of the fixture correction is pending owner execution; SQL integration remains NOT PASSED.

- Follow-up corrected contract-test regex blob: `54c0ba51ce8a3ac2e5a6b677be6a3b6950a1448c`, commit `89d5fd4baf14f790141fe1cb244a6f282d68e004`. Workflow/fixture equality was checked by source extraction; runtime tests remain pending.


- Follow-up documentation count correction: contract test has **13** top-level `test(...)` declarations (counted from source lines), not 14. Audit blob `c8cd969e38b23de0e8f1cd059078e0713f10be31`, commit `1f01069382dcf17b8328a7c74b9b8b4ad32c2632`; project state blob `8e5940e649c407792e23a84d5cad06f513039418`, commit `032c750daa0aa341f0c8c64785f6ccd35a67fa07`; owner actions blob `6965846b3d8c87668bdbb2a75f135b55062ea51c`, commit `787efdc38a503f01f6455319e6a42da862c99123`.


### 2026-11-17 owner integration run — schedule cancellation SQL type mismatch

- Owner evidence: synchronized checkout at `5617a53095249ce45aafe4bdad17ad39781b668e`; Node runner contract suite 13/13 PASS; guarded runner applied fixture, migrations 010–149 and two inline assertions, then SQL tests 1/46 and 2/46 passed; test 3/46 failed with `text = uuid`. Disposable DB `pinposy_sqlint_004e2422a382484b` cleanup was confirmed. Tests 4–46 did not run; SQL integration NOT PASSED.
- Root cause source evidence: migration 015 declares `pin_schedules.user_id text`; cancellation race test compared it to UUID variable without cast in two UPDATE predicates.
- Corrected SQL test: blob `adb8b7669052021ce2537b5a2985786bab13a4d7`, commit `c0db3c5e5f4cc2ead97443693b78bdd79622be53`.
- Added contract test for both casts: blob `ba228cbaef5ea83ff7d9c22221b3921f8087f4dd`, commit `de1d765e53e30e0617ec7994f1e22bdeaff4e025`.
- Added incident audit `docs/audits/2026-11-17-postgres-integration-schedule-user-id-type-mismatch.md`, commit `0c3b54e62b269f9e47e0be37b7de8a8abea0d2fa`.
- Updated `docs/PROJECT_STATE.md`: blob `e2bc4c765825ef6b73469b47d566c5512d4eae62`, commit `c6726d6677253b4db2cbf99a85aed908f07d0a22`.
- Updated `docs/USER_ACTIONS.md`: blob `9ea7871ff54b1b69d2ccf0a38fcb4ad340fe6d19`, commit `cad69c38d381dc731329283e54bffce67c3f99fd`.
- Assistant source inspection and GitHub file updates only; no local Node/PowerShell/psql/PostgreSQL execution. Contract assertion and SQL test fix await owner runtime verification.


- Follow-up exact documentation blobs after adding the 14-test source count: audit `888291577fa128a3b87aa698ab2679b7cb0768f8` (commit `e438ff1f65154cc5cee8597964ffa4f3598bd970`); project state `33976e5228fd09a543d763a50fff2df7f6a6b009` (commit `34183bf6ce292a135f7239d0a7dd88f7019abddc`); owner actions `eef47a29ffb78e36c8fda15a3d1e9a73f33e51f5` (commit `ed47292dc4ccdae789920c5c33c93357ee7a3832`).


### 2026-11-17 — account-deletion re-auth integration test FK cleanup

- Owner evidence: checkout synchronized at `8ebae45ed1dd141b8ca08a0104c8127041ea2a62`; Node contract suite 14/14 PASS; guarded runner applied fixture, 140 migrations 010–149 and two inline assertions; SQL tests 1–5/46 PASS; test 6/46 failed with FK RESTRICT `account_deletion_jobs_request_id_fkey` during manual deletion of the request. Disposable DB `pinposy_sqlint_88f6d6f8b1654c23` cleanup confirmed; tests 7–46 not run; SQL integration NOT PASSED.
- Root cause: migration 130's accepted-request RPC inserts durable job and append-only event rows referencing request; RESTRICT FK and immutable-event trigger make the old manual DELETE cleanup invalid.
- Updated `backend/test/account-deletion-reauth-version.integration.sql` to wrap the test in BEGIN/ROLLBACK and remove manual DELETEs: blob `90486cf3499f54f36a4bda50f88f326f52e5bf0a`, commit `61e508df37ed1a3ff6c0c6c57622dfa65b6c1b26`.
- Added contract test for rollback isolation/no direct cleanup deletes: blob `3801da4c55a12aa7668eb940f3ab1cbd753bab2c`, commit `2860d0df79c2eb0d7bef7a727171a45b79202402`.
- Audit `docs/audits/2026-11-17-postgres-integration-reauth-test-fk-cleanup.md`, created in commit `44d405bdc13f5a08c9dc8797796cdf98767c6c66`.
- Updated `docs/PROJECT_STATE.md`: blob `adaced82120adbb94b27b03318552152c1345954`, commit `9430f116c9ed2ff4f96c2ef904e2fe669c05e869`.
- Updated `docs/USER_ACTIONS.md`: blob `d1c524d3275acbe2f18aee3bea3a0823e2ca48a5`, commit `1a71a0742d7155d464b888cba1e9f5df83e704b3`.
- Assistant used GitHub source inspection and updates only; no local test execution. Current contract suite has 15 test declarations by source inspection, not runtime verification. Owner must pull, run contract suite, then guarded runner; PASS requires all 46 SQL tests and confirmed cleanup.

- Final follow-up source review corrected over-escaped contract-test regexes to literal string/index checks before owner execution: contract blob `4681aa4ab8155a0c5c8b649e35bfdd3085fd8d2f`, commit `ace9c270f8ad789a0135cdbe4c0b1bceac768e4e`. Audit updated: blob `249928f59d15ff901fd38b8dc1f5abfb82bdab7c`, commit `511313d757a440849316919c57b466c241284265`; project state updated: blob `8ecfbe2aea79a28042aeb18880ff89efc53e9b54`, commit `f90f88aa24ea9ae92477b6281918e71c670bb463`; user actions updated: blob `16e71c08da768f21dcfe5f56e896182799adad5b`, commit `8c5f27af1fc2cadad787548720f0d1be22281882`.


## Latest documentation delta — 2026-11-17

The following files were added or updated after the inventory snapshot above. These blob IDs are the exact versions published for the durable-queue Storage-manifest investigation:

| Path | Blob SHA | Reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-durable-queue-storage-manifest-guard.md` | `8cd8fbbb9db25e40e8d1a6fc8eb623083099e006` | New incident audit: owner run, source-level root cause, test-only correction, verification limits and next step |
| `docs/PROJECT_STATE.md` | `eadc404bc351d7460145d93e7ece7547541e89c8` | Current project state and chronological record of the 2026-11-17 owner run and assistant changes |
| `docs/USER_ACTIONS.md` | `c2d2b94ac5b8510513377e496ac0f461a9dfd8e7` | Owner transcript, safety boundaries and exact next verification commands |


### 2026-11-17 — SQL integration test 8/46: boards.cover_url fixture mismatch

- Owner evidence: synchronized checkout `546492915c1861b834098a1dace2e5c585e847d9`; Node contract suite 16/16 PASS; guarded runner applied fixture, all 140 migrations 010–149 and two inline assertions; SQL tests 1–7/46 PASS; test 8/46 failed because `boards.cover_url` was absent. Disposable DB `pinposy_sqlint_452f781659d544cd` cleanup confirmed; tests 9–46 not run; SQL integration NOT PASSED.
- Source diagnosis: baseline blob `105a13cfba4746206191dcf2bd68d5514912f08c` contains `boards.cover_url text`; both fixtures omitted it. Migration 141 blob `5726de6afb213dc1757d22bea19f7862efca7579` reads the column when materializing board-cover Storage objects.
- Added column to CI workflow fixture: blob `959399fc34989298ac060bd42a605312d7c86073`, commit `5b91890019f8a2758686946fcf85ce9de9f2eb5e`.
- Added column to standalone upgrade fixture: blob `e57795b598e16939952f180ac36bc942336d0444`, commit `1783ba84a3d30454445c909459dfc559510128bb`.
- Added contract assertion and corrected over-escaped regex draft before owner execution. Final contract blob `fe2a1ce4cfb0ca7e06ff0c2b4d087d40943db66a`, commit `91d787eb945d2065a89a98e38ac51679f2461ed4`; follow-up source review corrected the split delimiter before owner execution; 17 top-level tests by source inspection, not yet run.
- Incident audit `docs/audits/2026-11-17-postgres-integration-storage-manifest-board-cover-fixture.md`, final blob `2456287051f079b1c3cb35f2cd0a5a455f829a79`, initial creation commit `6d2230a98fab683d67e1cecd54cb966e68f02223`.
- Assistant did GitHub source inspection and edits only; no local test execution. Project state, owner action log and this register were updated after the source commits; re-fetch verification follows.

### Final source/documentation verification snapshot — 2026-11-17

- CI workflow fixture: `.github/workflows/atomic-payment-integration.yml`, blob `959399fc34989298ac060bd42a605312d7c86073`.
- Standalone upgrade fixture: `backend/test/postgres-integration-upgrade-fixture.sql`, blob `e57795b598e16939952f180ac36bc942336d0444`.
- Contract test: `backend/test/postgres-integration-runner-contract.test.js`, final blob `fe2a1ce4cfb0ca7e06ff0c2b4d087d40943db66a`, 17 top-level tests by source inspection; not executed by assistant.
- Incident audit: `docs/audits/2026-11-17-postgres-integration-storage-manifest-board-cover-fixture.md`, blob `2456287051f079b1c3cb35f2cd0a5a455f829a79`.
- Project state: `docs/PROJECT_STATE.md`, blob `1dd82264d1e0178cc67d102cedb5b77c1727e75a`.
- Owner action log: `docs/USER_ACTIONS.md`, blob `25f923c24aaa24cb83ab0b5a2abc700ae0bb8b0d`.
- This register was updated last after re-fetching the source and documentation files. Assistant source verification confirms both fixture definitions include `cover_url text`, the contract assertion uses the corrected SQL table terminator, and the current contract test count is 17. These are GitHub source inspections, not test execution.


### 2026-11-17 — SQL integration test 8/46: upgrade fixture cascade mismatch and contract regex

Owner run at synchronized commit `758eba5efdceb4f76c99b9d0077301e7c3fe58d8`: Node contract suite 16 PASS / 1 FAIL (17 total) because the cover_url assertion assumed a single space; guarded SQL runner was nevertheless run. Fixture, 140 migrations 010–149 and both inline assertions passed; SQL tests 1–7/46 passed; test 8/46 failed because deletion of an owned project was blocked by `boards_project_id_fkey`. Disposable DB `pinposy_sqlint_a28d8185bc44448f` cleanup was confirmed (0 sessions, DROP DATABASE, explicit removal message). SQL integration remains NOT PASSED.

Source inspection established that migration 137 relies on canonical cascading relationships when deleting a project. Both CI and standalone upgrade fixtures lacked `ON DELETE CASCADE` on `boards.project_id` and `pins.board_id`. Corrected both fixtures; normalized table-definition comparison confirms the three relevant table definitions (projects, boards, pins) match between the CI fixture and standalone fixture.

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-upgrade-fixture.sql` | `bf9aad94a6b4381777586a97a88f3dc6eab373a6` | `b22ed9e255fe799fd3be91caf36b5c71f03a1387`; add project→board and board→pin cascade FKs |
| `.github/workflows/atomic-payment-integration.yml` | `ad8d456eed5829c7aba0c8b9bfea314516b3e9d4` | `0724225a5ad324ba2eb9107ddaf202745d8761a4`; same CI fixture corrections |
| `backend/test/postgres-integration-runner-contract.test.js` | `9e03e2448dca977c25114185ecd12bd46408e5e7` | `edadd964bcd82246051f4934298038e76e909fb2`; add cascade contract and make cover_url whitespace regex correct |
| `docs/audits/2026-11-17-postgres-integration-storage-manifest-project-board-cascade-fixture.md` | `e1af66f2fb03338293da17cd371137e91abffc9b` | `9775d4df9ba1990ef305fc92677cd4d0eb43acd7`; incident audit with owner transcript, root cause, exact changes and limits |
| `docs/PROJECT_STATE.md` | `3d6400fd239faec9d972ee7ab161cd1c8e6573cc` | `089652be17d269278637d6632898f4fbfa9f30dc`; chronological project record |
| `docs/USER_ACTIONS.md` | `94c9671aec13ed40edadc2997220e6ca04557a32` | `f668b18834c7f0c244eecc6f820cbf9ac23f578f`; owner run transcript summary and next commands |

Final source re-fetch checks: CI and standalone fixture table definitions for projects/boards/pins match after indentation normalization; both cascade FKs are present; cover_url contract regex has one literal regex escape and accepts SQL whitespace; cascade contract assertion is present; contract file has **18** top-level tests by source inspection. Documentation audit, project state and owner action log all contain this incident. These checks inspect GitHub source only; assistant did not run Node, PowerShell, psql or PostgreSQL. The corrected 18-test suite and SQL integration are still awaiting owner execution.


### 2026-11-17 — STOP review: PostgreSQL upgrade fixture schema contract

Owner run at synchronized commit `c92cb6d402686abbca583ecb8871e7b2f9c1fc8f`: Node contract suite 17 PASS / 1 FAIL (18 total), due to double-escaped whitespace regex in the cascade assertion. Owner nevertheless ran the guarded SQL runner; fixture, 140 migrations 010–149 and both inline assertions passed; SQL tests 1–7/46 passed; test 8/46 failed because `users.subscription_tier` was absent during `finalize_account_deletion`. Disposable DB `pinposy_sqlint_bb8532df036144f0` cleanup confirmed (0 sessions, DROP DATABASE, explicit removal message). Tests 9–46 did not run; SQL integration remains NOT PASSED.

Read-only source comparison found that canonical baseline `001_baseline.sql` contains `subscription_tier`, `name`, `surname`, `onboarded`; the standalone upgrade fixture and CI inline fixture omit all four; migration 138 updates all four during account finalization. This is a repeated schema-fixture mismatch pattern after earlier omissions of `is_admin`, `boards.cover_url` and cascade FKs. The recommended next step is a complete schema-contract inventory before any further source fix or SQL rerun. The owner run also violated the documented gate order by invoking the SQL runner after the Node suite failed; future runs must wait for full contract PASS.

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-stop-and-review.md` | `13fd0937f053d5a25534450e51434ee63f813b7f` | `ba0f779d60bcddfd429520b5688f103ceb9af965`; read-only stop review, owner transcript, source evidence, process assessment and recommended next sequence |
| `docs/PROJECT_STATE.md` | `9dcbc20473f74500156cf1c4abeee3586576666a` | `db2a71e98abbb7deb47dc185f1e8d726cdb98bca`; append current owner result and mark work PAUSED |
| `docs/USER_ACTIONS.md` | `b0d4e9c6aa324b9e42b7487829b3f9735c625f19` | `46b0de0b3d2fadd46aa2565d1a0b12a14e07c806`; preserve owner transcript, gate deviation, cleanup and pause instructions |

Assistant actions for this review: fetched current GitHub baseline, migrations 127/137/138, standalone fixture, CI workflow, SQL test 8, contract test and project documents; compared the baseline users columns with fixture columns and finalization UPDATE; reviewed the contract regex and prior gate instructions; created this audit and appended the project state and owner action log. No application code, migration, fixture, CI workflow, SQL test or database was changed. Assistant did not run Node, PowerShell, psql or PostgreSQL. Documentation register was updated last after the other documentation writes. Overall SQL integration remains NOT PASSED and work is PAUSED pending owner review.


## 2026-11-17 — schema-contract review and fixture timestamp alignment

| 406 | `docs/audits/2026-11-17-postgres-upgrade-fixture-timestamp-contract.md` | `80fb5cee760c0abee2c6087f2c7b61ced826e74c` | `9f4928b5b274985a63990f07e13c62e978e2b414`; static schema-contract review, timestamp fixture corrections, migration-023 assertion follow-up and verification limits |
| 407 | `backend/test/postgres-integration-upgrade-fixture.sql` | `0d1236b722193fb18e4bbd2d0bd258c018d4cd77` | `dd518aed667e5a7657617e4c40cbdcd9e0e04b77`; aligned legacy timestamp types with canonical baseline |
| 408 | `.github/workflows/atomic-payment-integration.yml` | `b8bee6bba38d25afdaaa015f8027c4aefd722346` | `a09dfea5051c563b5bad3509adf928ff21463720`; kept CI inline upgrade fixture aligned with standalone fixture |
| 409 | `backend/test/postgres-integration-runner-contract.test.js` | `daceb31d99230b409c487cc39d10dc3ee1ef7102` | `565e8775d5af05f486f8cc1ac75f15edba74aa35`; asserts auth_tokens.created_at timestamptz and migration-023 token_version introduction |
| 410 | `docs/PROJECT_STATE.md` | `72f95b790693103ee86341bf8c40f2d191c7eb9a` | `ad08033e39e982d2fdcb12e63dfc32eddb3559a3`; records schema-contract review, changes, evidence and runtime limits |
| 411 | `docs/USER_ACTIONS.md` | `c2141b0bd6e852ae32d0aeb2b304555dfea75512` | `808b069944c972cd9a53c3b93e7ce112c7b9d9a9`; adds UA-005 for Node and guarded SQL verification |

| 412 | `docs/PROJECT_STATE.md` | `ff49594c143b8f23011356fe6f15ba9c2d19f3dd` | `252ddef022086fb2d7fed82d6c2fabdd26384417`; records final source-level verification, current main HEAD, Vercel build-rate-limit status, pending runtime gate and migration-023 assertion follow-up |

## 2026-11-17 — schema-contract inventory: corrected migration chronology and current runtime gate

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `daceb31d99230b409c487cc39d10dc3ee1ef7102` | `565e8775d5af05f486f8cc1ac75f15edba74aa35`; assert token_version first appears in migration 023 and is reasserted in 055; 20 top-level tests |
| `docs/audits/2026-11-17-postgres-upgrade-fixture-timestamp-contract.md` | `27ef50d870805e7e67b0f8563785592e0465150e` | `20575ae33c5cac24f59cbd06a5c5592c0c5c9d8a`; full 140-migration/46-test source inventory, fixture contract and CI evidence |
| `docs/PROJECT_STATE.md` | `68e15ff104744678db3f20717d099e22b28b1a53` | `20575ae33c5cac24f59cbd06a5c5592c0c5c9d8a`; corrected schema-contract chronology, CI state and open runtime gate |
| `docs/USER_ACTIONS.md` | `57253a891ad243501d606c7299d28de793714a71` | `20575ae33c5cac24f59cbd06a5c5592c0c5c9d8a`; UA-006 supersedes stale UA-005 test count and pinned HEAD |
| `backend/test/postgres-integration-upgrade-fixture.sql` | `0d1236b722193fb18e4bbd2d0bd258c018d4cd77` | `dd518aed667e5a7657617e4c40cbdcd9e0e04b77`; complete legacy baseline columns and aligned timestamps |
| `.github/workflows/atomic-payment-integration.yml` | `b8bee6bba38d25afdaaa015f8027c4aefd722346` | `a09dfea5051c563b5bad3509adf928ff21463720`; CI fixture parity and complete migrations 010–149 |

### 2026-11-17 — GitHub Actions rerun pre-step blocker and final documentation update

| Path | Blob SHA | Commit / reason |
|---|---|---|
| docs/audits/2026-11-17-postgres-upgrade-fixture-timestamp-contract.md | 67cd7cca096c52cb618810491a2c341926613703 | 72bafc7a1a0e1921e4155eacc6d38df610f39780; records attempt-2 reruns with no steps/logs |
| docs/PROJECT_STATE.md | 44c92810bd4b859d7810938bc150df3262d36b54 | 72bafc7a1a0e1921e4155eacc6d38df610f39780; current CI blocker and unresolved runtime gate |
| docs/USER_ACTIONS.md | 021da72468e855b6d9cf34db96b0537b0fc2b1a9 | 72bafc7a1a0e1921e4155eacc6d38df610f39780; adds hosted CI troubleshooting note to UA-006 |
| backend/test/postgres-integration-runner-contract.test.js | daceb31d99230b409c487cc39d10dc3ee1ef7102 | 565e8775d5af05f486f8cc1ac75f15edba74aa35; 20 top-level declarations; token_version chronology checked against 023 and 055 |

The two GitHub Actions workflows were rerun once (attempt 2) on 565e877.... Both again failed before any visible step; job APIs returned steps: null and logs_url: null. This is an unresolved hosted-CI pre-step blocker, not a test result. Vercel reports build-rate-limit on current commits. Node, PowerShell and PostgreSQL runtime verification remain owner-gated; SQL integration remains NOT PASSED.


### 2026-11-17 — fixture parity contract assertion: asymmetric header-comment filtering

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `03fc5d1973fcbc376367755009f310475e7cde44` | `e3517cdc717476bdba8e6d1f5f9fa289fb28be8f`; retain shared CI fixture header comment in actual-side comparison; fix 19/20 owner-run false failure |
| `docs/audits/2026-11-17-postgres-integration-fixture-header-contract-test.md` | `571aa58c2a115b8392ee7100ba55ba49e4829539` | `07584d1f8c5254fc83164513e2afc9602fc70274`; owner transcript, diagnosis, exact change, verification limits and next step |
| `docs/PROJECT_STATE.md` | `843fb448d36a5ce62dba2c1e73320dbcf418d36c` | records owner result 19/20, root cause, source commit/blob, audit and pending runtime gate |
| `docs/USER_ACTIONS.md` | `2d82b17e85039c2c2870bba013da0790681b4f79` | UA-007: owner synchronization and repeat Node gate; runner remains blocked until full Node PASS |

Owner evidence: clean synchronized checkout at `72bafc7a1a0e1921e4155eacc6d38df610f39780`; Node suite 19 PASS / 1 FAIL (20 total). The failing comparison retained the same header comment in CI expected but removed it from standalone actual. Only the contract assertion was changed. Assistant published the correction and audit through GitHub; it did not execute Node/PowerShell/PostgreSQL. The rerun is pending; SQL integration remains NOT PASSED.


### 2026-11-17 — Node PostgreSQL runner contract gate: owner runtime PASS

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-node-contract-20-pass.md` | `2fd8aeceeb969939d778fce6d4250359ee914633` | `deb944f51a065bb0c2a6e7e4a7a4b282e402a67d`; owner transcript, 20/20 Node PASS, exact next Parser gate and safety limits |
| `docs/PROJECT_STATE.md` | `bccae420bd1cc6958ede39297f49ba59daba9b75` | `027227b3a78447f0ad39ee59d0dc9aae0090cacf`; records synchronized owner checkout and 20/20 runtime result |
| `docs/USER_ACTIONS.md` | `610cd65e26a232ac4150e5af79cfb6ae5db5b9f6` | `a2cf68841a6aba499b9ceb30a6160fa08576bde6`; UA-008 Parser API check, next guarded runner gate and STOP rules |

Owner evidence: clean checkout synchronized at `9beca59b21c1f41c330bc7df03abb3189866766e`; `node --test backend/test/postgres-integration-runner-contract.test.js` returned 20 PASS / 0 FAIL. Node contract gate is now closed. PowerShell Parser API check remains pending; SQL integration remains **NOT PASSED**. Assistant did not execute local Node, PowerShell, psql or PostgreSQL; it inspected GitHub sources and updated documentation only. No production database, migrations, runner target or persistent verification cluster was modified.


### 2026-11-17 — PowerShell Parser API gate: owner PASS

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-powershell-parser-pass.md` | `e1de9f6f97463ffd406875c233f9d5b66255b567` | `d7c7d529334a418e1246857ec7e6f8c474829c05`; owner transcript, Parser PASS (0 syntax errors), runner source review and safety boundary |
| `docs/PROJECT_STATE.md` | `bbd8cadae193f03d5081ba4c52ccd9af737c341f` | `79604e6e42bab238718428acd2df8a1943daacda`; records owner Parser PASS and next gate |
| `docs/USER_ACTIONS.md` | `edcdc3ee2b56b1012a05d0a812962999f3d2429a` | `f93edc19876d6cccb4e7dec4c091d4464f6f0268`; UA-009 guarded runner instructions and stop conditions |

Owner evidence: clean synchronized checkout at `3f5549990ce71c2e4ff86a393eabbf1d2776f944`; Parser API returned `syntax errors: 0`. Node contract remains 20/20 PASS. Parser check does not execute runner or SQL. PostgreSQL SQL integration remains **NOT PASSED**. Assistant reviewed current runner source and project instructions, updated documentation, and did not execute PowerShell/psql/PostgreSQL or modify source/DB.

### 2026-11-17 — PostgreSQL integration test 15/46: TEXT/UUID assertion mismatch

Owner's guarded run confirmed fixture, migrations 010–149, two inline assertions and tests 1–14/46 passed. Test 15 failed because two assertions compared TEXT `credit_transactions.user_id` with UUID `v_user`. The canonical baseline and migrations 010/075 define/use this ledger user ID as TEXT. Only the two test predicates were corrected to compare `user_id=v_user::text`; no production code, migration, fixture, workflow, runner or database was changed. The runner cleanup confirmed 0 sessions and removal of disposable DB `pinposy_sqlint_99741a5f1e5a47e6`. SQL integration remains NOT PASSED pending rerun and tests 16–46.

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `backend/test/legacy-regeneration-reservation-guard.integration.sql` | `198a1714ce805e77a39c6e8a4334122b6a5fe09f` | `9f2648d0ac18f1b3e40c59accb68e5274df6985a`; cast UUID test variable to TEXT in both ledger assertions |
| `docs/audits/2026-11-17-postgres-integration-test-15-text-uuid-mismatch.md` | `c3f22112b3af2ed96c74494244a504608d07f03b` | `38db89adce46fc543196d853de7fd55f17adca4c`; owner transcript, source diagnosis, exact correction, cleanup and verification limits |
| `docs/PROJECT_STATE.md` | `17014b7a20fbe8d5c008bcdb34365efc4df1e2ac` | `53a45e4573d9726f21b855cc32e76fa4ce88c603`; chronological incident record and next step |
| `docs/USER_ACTIONS.md` | `1ad648e9ad296830241162e09004b45cf865dee9` | `902393454ab41667ef5ecca77568ba775a03f2dc`; UA-010 owner rerun instructions and safety constraints |

Assistant performed GitHub source fetches, compared canonical baseline/migration types with the failing test, committed the narrow SQL-test-only correction, created the incident audit, updated project state and owner action log, and is updating this register last. Assistant did not execute local PowerShell, psql or PostgreSQL. The corrected SQL test and remaining 31 SQL tests are not yet runtime-verified.


### 2026-11-17 — PostgreSQL integration test 18/46: invalid pin-count test input

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/provider-refund-reconciliation-guard.integration.sql` | `1ae496bdd596c848d18dc33a8f50e90de7b9cb78` | `ea2016eed79de2854785f53d9d77a0d485d57d76`; replace empty completion payload with one valid pin so test reaches migration-072 refund guard |
| `docs/audits/2026-11-17-postgres-integration-test-18-invalid-pin-count-test-input.md` | `d0747716d6fe177b1b6896e22e628b50fb371212` | `55c47764a6015316fc77c50a14f8c6d60474a106`; detailed owner transcript, root cause, source evidence, correction, cleanup and verification limits; normalize Windows path examples |
| `docs/PROJECT_STATE.md` | `498eb6c16be8f044c5791641c805e2ddfa9a1458` | `0dbd2695e18b24a123c2631fe37dd2953d6bbff0`; chronological test-18 incident and next gate |
| `docs/USER_ACTIONS.md` | `3d58151a0d741817f4bedba7fb902592467a6ae6` | `21e83dea3642629bd27f044647b47f28fccaddc0`; UA-011: sync, rerun Node contract gate first, then guarded PostgreSQL runner only after PASS |

Owner runtime evidence: clean synchronized checkout at `0d31c813e39e420e26c5ebee0edadea1928df00d`; fixture, 140 migrations 010–149 and two inline assertions passed; SQL tests 1–17/46 passed; test 18 failed with `invalid pin count`; tests 19–46 did not run. Cleanup of disposable DB `pinposy_sqlint_ca5527ced768460b` was confirmed. Root cause was test-only: empty pin array was rejected by the save function before request status update and migration-072 trigger. No production code, migration, CI fixture/workflow, runner or database changed. Assistant performed source fetches/review, one SQL test correction, incident audit, state/action updates and documentation-register update; assistant did not execute local Node/PowerShell/psql/PostgreSQL. The corrected test and tests 19–46 remain runtime-unverified; SQL integration is **NOT PASSED**.


### 2026-11-17 — повторный Node contract gate после test 18 correction: owner PASS

| Path | Blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-node-contract-after-test18-fix-pass.md` | `9f758b061d4e770c379ad6e6faaff1c9d030dd19` | `dea86db006aff98fde94d21f2bf55a1e04d665d6`; owner transcript, clean synchronized HEAD, Node 20/20 PASS, verification limits and next guarded SQL gate |
| `docs/PROJECT_STATE.md` | `f7f191885aaa9d6af0d78e6a89a65e0c0fa9583c` | `180d80fc9b1a52a4f7e5271353cde9cffd3eb428`; chronological record of owner Node 20/20 PASS after test-18 test-only correction |
| `docs/USER_ACTIONS.md` | 4ae132e3bb840a752cba317284d852eee4d3ef0b | 6dbfa3ca9f0dc2ed60b16cb226205e653f813e0e; UA-012: guarded PostgreSQL rerun instructions and stop/SQL-PASS criteria |

Owner evidence: clean synchronized checkout at `6d982d1414490ed210502f834018a1a1a6d9d8a2`; Node contract suite returned 20 PASS / 0 FAIL. The PowerShell Parser API gate had previously returned 0 syntax errors and the runner source has not changed since that check. PostgreSQL SQL integration remains **NOT PASSED**: test 18 correction and tests 19–46 still require guarded runtime execution. Assistant did not execute local Node/PowerShell/psql/PostgreSQL.


### 2026-11-17 — PostgreSQL integration test 19/46: regeneration claim token NOT NULL; additive migration 150

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/077_finalize_reconciled_provider_failures.sql` | `d5163b696157e73da1b09a4a98f6cf23da59ab66` | `74e0120e160617ea335795d8570d8f938196c9e5`; restored original historical migration unchanged |
| `db/migrations/150_preserve_regeneration_claim_token_on_refund_finalization.sql` | `316510e0a4172c986a8b74559b25c03be140e945` | `d68bc21d185e7df957af65b63556033e5214d4f9`; additive correction preserves NOT NULL regeneration claim token |
| `backend/test/provider-refund-reconciliation-workflow.integration.sql` | `7f10ecebec93f8d6267cfcdb084f34bdcb17dc42` | `c4d39a15478128976dd8d5199df6de26c1703ae6`; assert terminal status and exact claim-token preservation |
| `backend/test/postgres-integration-runner-contract.test.js` | `4818d080871185306a757e5f89410570bfded391` | `f63807d92524842c1d813a70bb732493808813e2`; assert migration-150 contract and CI sequence 010–150 |
| `scripts/verify-integration.ps1` | `68e2540c4ac61768d46cc16f717137705a8c0bd6` | `ef4bdb71ff8dc0fc3da05984bb806fa52332c2da`; require/apply 141 migrations 010–150 |
| `.github/workflows/atomic-payment-integration.yml` | `6f26cce5ebf55d183ee9a36f2fc52bd9c4570aaa` | `804484e7357cc464ec3f52c20a151bc18214330c`; CI applies additive migration 150 |
| `backend/test/db-migration-chain.test.js` | `ca3fb5c69395fa9094bea0e48dea1bab3b6fe433` | `5f3d16229d1c723d431ec571f0888d5b29bbb2f2`; canonical migration chain now includes 150 |
| `scripts/verify.sh` | `1495fb011ca7941abf643f26c9bdd673d133d87a` | `2aed03e9db134f04438180d0829a5a671a350440`; Linux local replay validates 010–150 |
| `scripts/verify.ps1` | `1a1b4aff9978b91ac7732303543789fda73ee6c8` | `91068ce57a9fb5646a33a7fbff67a61460c55e8`; Windows local replay validates 010–150 |
| `backend/test/verify-script-migration-chain.test.js` | `641b41d918016e0892233340f5c22104a34c907b` | `13578ceea7956e4212b21403debd6a269d4884a9`; update replay contract for 010–150 |
| `docs/audits/2026-11-17-postgres-integration-test-19-regeneration-claim-token-not-null.md` | `375913efdb8128109905dc0160fdffa95c20cad5` | `6dcc94bfd69fc36a96d209ba461171e35cd14179`; full incident evidence, source diagnosis, actions, correction history and verification limits |
| `docs/PROJECT_STATE.md` | `4ac40c9b4e8896e08f7b390f6e8cc54d2d8eed1e` | `2e84a3b3670b22c41cf19255bf8166e80c161ab6`; chronological project record |
| `docs/USER_ACTIONS.md` | `ae2d27b43d187a60e7c27cfac3aea4d8b3a3e5c5` | `bdc44b9b7a7df0aa1f8891e0de4c48259d80476c`; UA-013 owner gates and exact safe rerun commands |

Owner runtime evidence: at clean synchronized commit `4df18de1fbc8ae98b3d316d945cce7f973b244de`, fixture, 140 migrations 010–149, both CI inline assertions and SQL tests 1–18/46 passed; test 19/46 failed on `claim_token=NULL` against NOT NULL. Tests 20–46 did not run. Disposable DB `pinposy_sqlint_e44cc1cd1e6d4d57` cleanup confirmed. SQL integration remains **NOT PASSED**.

Assistant source review proved migration 053's `claim_token UUID NOT NULL` conflicts with the regeneration finalizer in migration 077. Historical migration 077 was restored to its original blob; the correction is additive migration 150. The SQL test now checks token preservation. Runner, CI, canonical migration tests and Linux/Windows replay scripts were advanced to 141 contiguous migrations 010–150. Final source files were re-fetched from GitHub and their blob SHAs and key invariants checked. Assistant did not run Node, PowerShell, psql or PostgreSQL. New migration and runner chain are not runtime-verified; owner must pass Node and Parser gates before the next guarded SQL run.


### 2026-11-17 — PostgreSQL integration test 20/46: provider-refund regex repetition bound

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/151_fix_provider_refund_evidence_regex_repetition_limit.sql` | `a70eebbe02281beeb0a1b3f4936d99446d085a14` | `41b8044e4c4fab39a0ecbeae0723f256429392f3`; atomic additive migration replaces PostgreSQL-invalid `{7,499}` with `{7,}` in the CHECK constraint and internal function |
| `backend/test/postgres-integration-runner-contract.test.js` | `8305aec1d2210e41473e96f9fb81cca997ec765b` | `093ccd1a9a2c76b0d7201a2940886623006ee88d`; fix baseline-column dynamic RegExp escaping, assert 010–151 chain and migration 151 contract |
| `backend/test/verify-script-migration-chain.test.js` | `60b92f9551a2d099b7ed35c9a527e9d1be6c9bfc` | `3f295261051e9fd65d8b1e770bc7997ec0cc404e`; correct Linux/Windows replay expectations to 142 migrations |
| `backend/test/db-migration-chain.test.js` | `16148b18bc776e8a1bfc94d12d3417cadcb17ac5` | `d1621c4d51eacb9f6c0e31efd7f1aa4551008c57`; canonical migration chain includes 151 |
| `scripts/verify.sh` | `207d66d8458249e29fbbd38fb3ab0f3fcb1cb53b` | `845cee551cc8a03cd7f8f276f1771bd20d378048`; Linux disposable replay validates contiguous 010–151 |
| `scripts/verify.ps1` | `f131835223c6234ec22fe30260446461450953cb` | `9946716945a5badcb92071aa042989b50be94efb`; Windows local replay validates 010–151 and updated summary labels |
| `scripts/verify-integration.ps1` | `d73755f52245c5565a0232c5385d1a40ee3423c9` | `786046f060581302f3699ec6c8b2607ab835248e`; guarded PostgreSQL runner requires/applies 142 migrations 010–151 |
| `.github/workflows/atomic-payment-integration.yml` | `044e26d65462e5a23840634ea3961498c1afe061` | `061a1148947c1770172812d6a1d3b5d2829de438`; CI applies migration 151 after migration 150 |
| `docs/audits/2026-11-17-postgres-integration-test-20-provider-refund-regex-repetition-limit.md` | `bf01e50a9923e31088843a88375e042b86b141b4` | `eb795e5929392d84b364097c7197442b76b9a92a`; owner transcript, root cause, exact changes, checks, limitations and next gates |
| `docs/PROJECT_STATE.md` | `10f79fbfd51fdc454049f16950722ef74678f1e7` | `4befd4ef79bd2b42154e072cdfbf209615768f17`; chronological test-20 incident and current gate |
| `docs/USER_ACTIONS.md` | `90934cfebad40d7db6955a545e7e8aa429433209` | `2ae1f3b76ea1c62ab627a7c360fbe13026c23f88`; UA-014 owner synchronization and ordered rerun gates |

Owner runtime evidence: Node suite 37/39 PASS, 2 contract failures; PowerShell Parser 0 syntax errors; guarded SQL runner applied 141 migrations 010–150 and passed inline assertions plus SQL tests 1–19/46, then test 20 failed with PostgreSQL invalid repetition count. Disposable DB cleanup succeeded. Historical migration 078 was not changed. Assistant published additive migration 151 and corrected the contract/replay source files; assistant did not run Node, PowerShell, psql or PostgreSQL. The new migration and updated tests/scripts are not runtime-verified. SQL integration remains **NOT PASSED**; tests 21–46 have not run.


### 2026-11-17 — PostgreSQL integration test 26/46: SECURITY DEFINER trigger EXECUTE privilege

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/152_revoke_direct_execution_of_regeneration_reservation_trigger.sql` | `aa8e8ee22df894583b0c6e49f061b06e17fed1b4` | `5ff2f754239a39c8def8f97182f5dbab7cd2a084`; revoke direct EXECUTE from PUBLIC, anon, authenticated and service_role for trigger-only SECURITY DEFINER function |
| `backend/test/postgres-integration-runner-contract.test.js` | `0f01bc042d63ba36ee0cf15e18948ff4ad9abaf2` | `ea79fd11a85e127b173f851da2596bd94797ec87`; add migration-152 privilege contract and CI sequence 010–152 |
| `backend/test/db-migration-chain.test.js` | `ae73e162c6f417a3800c0577f223da3037a62b90` | `55946197abe78ff2039a04decb6249bd2d645015`; canonical migration range through 152 |
| `backend/test/verify-script-migration-chain.test.js` | `42bb5053baaa55a11992bd28a0f9e6dfa0f0fab8` | `9f8caa5a10524035eb514de64f9f34add60d4b15`; replay contract expects 143 migrations |
| `scripts/verify-integration.ps1` | `018e91af4750e57e21d68aa2d29a73b530d41c68d` | `b7ae6206625cfd1ba63ba1834e89dfc6307224d1`; guarded runner checks/applies all 143 migrations 010–152 |
| `scripts/verify.sh` | `46af45d607febf1b96097bbc743a75452b6f2648` | `fa0d670a2d0f44bb131cc85fe90467aad81ae075`; Linux migration replay range 010–152 |
| `scripts/verify.ps1` | `ba505a608e19a7bd933cf35d6f7eb17414df3560` | `077369c8ca3c2b2c13d781f3ad17ffb810b5cc58`; Windows migration replay range 010–152 |
| `.github/workflows/atomic-payment-integration.yml` | `abda9aa57041e0c20bee89c0e59ebc13c0e3b3e2` | `8b68fe45224e054047f13f16c89312c5010a6b45`; CI applies migration 152 |
| `docs/audits/2026-11-17-postgres-integration-test-26-security-definer-trigger-execute.md` | `0cc4f23148a6ee93ac72dab49710c14a7af1d48d` | `75422dbf09944655739d45ca2b4ea2fbf6bb0e96`; owner transcript, diagnosis, full action chronology, checks and limits |
| `docs/PROJECT_STATE.md` | `a32eacb098e6378b3c74f197b1052ad9f500a8bb` | `c81dc5e4b1efed54847024a2681e3d1125db2a4f`; chronological test-26 incident and pending gates |
| `docs/USER_ACTIONS.md` | `38cc50c81c7f13c25073c109e22f92f029de4b38` | `87893e97419403f0516c66f8b64818bea53672e6`; UA-015 owner sync, Node, Parser and guarded runner sequence |

Owner evidence: fixture, 142 migrations 010–151, both CI inline assertions and SQL tests 1–25 passed; test 26 failed because the trigger-only SECURITY DEFINER function retained default PUBLIC EXECUTE. Tests 27–46 did not run. Disposable DB cleanup succeeded. Assistant added migration 152 and updated tests, scripts, CI and documentation. Source files were re-fetched and their blob SHAs checked. Assistant did not execute Node, PowerShell, psql or PostgreSQL. Migration 152 and the updated 143-migration chain are not runtime-verified. PostgreSQL integration remains **NOT PASSED**.


Final static-review follow-up for this incident:
- `backend/test/postgres-integration-runner-contract.test.js`: final blob `0f01bc042d63ba36ee0cf15e18948ff4ad9abaf2`, commit `ea79fd11a85e127b173f851da2596bd94797ec87`; corrected regex escaping in migration-152 contract.
- `scripts/verify-integration.ps1`: final blob `018e91af4750e57e21d68aa2d29a73b530d41c68`, commit `b7ae6206625cfd1ba63ba1834e89dfc6307224d1`; corrected 010–152 migration-count diagnostic.
- `scripts/verify.ps1`: final blob `ba505a608e19a7bd933cf35d6f7eb17414df3560`, commit `077369c8ca3c2b2c13d781f3ad17ffb810b5cc58`; corrected replay summary range.
- `backend/test/verify-script-migration-chain.test.js`: final blob `42bb5053baaa55a11992bd28a0f9e6dfa0f0fab8`, commit `9f8caa5a10524035eb514de64f9f34add60d4b15`; corrected test description to 010–152.
- `docs/audits/2026-11-17-postgres-integration-test-26-security-definer-trigger-execute.md`: final blob `0cc4f23148a6ee93ac72dab49710c14a7af1d48d`, commit `5df7c75a74eeb8157f356c97a7b75e13092783dd`.
- `docs/PROJECT_STATE.md`: final blob `a32eacb098e6378b3c74f197b1052ad9f500a8bb`, commit `fc3f696f93d00937d0685752a8745e40678517e8`.

The final source/document blobs above were fetched from GitHub after publication. This remains source verification, not a local runtime test. Node, PowerShell Parser and PostgreSQL integration gates are pending owner execution.


### 2026-11-17 — PostgreSQL integration test 28/46: expired image deletion claim quarantine regression

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/153_restore_permanent_quarantine_for_expired_pin_image_deletions.sql` | `92977973a8aaae53aef4767c938db2ed1ba9019e` | `35008b37a40da18153fdc4339abce392c56a8b4e`; additive correction restores permanent quarantine while preserving migration 145's expanded reference inventory |
| `backend/test/postgres-integration-runner-contract.test.js` | `fa6e049e08a006828e7b8faba9005a287d9a6789` | `e2e117bba716282ada135673ef6cfd6e89cc9ba4`; fix dynamic RegExp string escaping and add migration-153 regression contract |
| `backend/test/db-migration-chain.test.js` | `78af1b6e5fa23f808c62a3d363e487e39d963584` | `9f6cee8a9eb5d7fa870cc452f2132f80f0bd48df`; canonical chain includes 153 |
| `backend/test/verify-script-migration-chain.test.js` | `379e28b7e32fb28cd81a9802e4a1e867b44dac49` | `543d5c672d4925bcc1b2131b72c995fe80c0907e`; replay contract expects 144 migrations |
| `scripts/verify-integration.ps1` | `30fd054311526e367109fc413a52b01f6c150291` | `9cd9edff30b2274df98e000347d9fcc025dcee4d`; guarded runner applies 010–153 |
| `scripts/verify.sh` | `08d6c2ecd30b8427c93c65356f940b6c9737429a` | `75e60fb445d7abe4ed6b794de985e3b5ca650586`; Linux replay applies 010–153 |
| `scripts/verify.ps1` | `eead6e04356171e6d0e3544baa0b76f502b48ba2` | `92efe57561e4ae176cf75adb5c08387a0482b32e`; Windows replay applies 010–153 |
| `.github/workflows/atomic-payment-integration.yml` | `37d91fcb409a295237e7adba6782dc9ac57c7863` | `7a64d7255bbe90836d9aa28115612889bb220145`; CI applies migration 153 |
| `docs/audits/2026-11-17-postgres-integration-test-28-expired-image-delete-quarantine-regression.md` | `091e25b4587a690d56a0de665cf3b553ee831ca8` | `d755e4e0a188dc023e728312d0040cffe5ffbc71`; full owner evidence, diagnosis, actions, verification limits and next gates |
| `docs/PROJECT_STATE.md` | `5916ef0d7440d58b5e3b9cc32a92ed0c5fb993bb` | `e6330633870493d0c5dabf1c3901db5e287a4439`; chronological incident record |
| `docs/USER_ACTIONS.md` | `134af16420c6f5402b05b62bc4521042a317189e` | `f9b1f8a13b4391441690313b4b86d84c22745ff3`; UA-016 exact owner synchronization and test gates |

Owner evidence: Node 40/41 PASS with one baseline RegExp helper failure; PowerShell Parser 0 errors; fixture, 143 migrations 010–152 and both inline assertions PASS; SQL tests 1–27 PASS; test 28 failed because migration 145's replacement function reacquired an expired external delete claim. Tests 29–46 did not run. Disposable DB cleanup confirmed. Migration 153 and updated test/replay chain have been source-reviewed from GitHub but not runtime-tested. Assistant did not execute Node, PowerShell, psql or PostgreSQL. SQL integration remains **NOT PASSED**.


## Latest source/documentation verification — 2026-11-17

- `backend/test/pin-image-deletion-claims.integration.sql`: blob `2beed365cabe903e1fb8a47a5189e8bfb98a0fb3`, commit `e4f2d72fdfc4fc547b356c46db697dcba8dfee22`; schedule-snapshot fixture explicitly inserts an approved pin, matching migration 148's schedule guard.
- `backend/test/verify-script-migration-chain.test.js`: blob `d4fa2a7d659a758c61bc8b63b75e624588801e71`, commit `982500d43a81bd3b2a8ba53aa1534b422e103ce7`; Windows replay contract now expects `10..153`.
- `docs/audits/2026-11-17-postgres-integration-test-28-approved-pin-fixture-and-runner-contract.md`: blob `75d402bdc8d3c1eb34c3157fe9c7d9efc961bb0b`; owner transcript, root causes, exact corrections, failed edit attempt, checks and next gates.
- `docs/PROJECT_STATE.md`: blob `852cab05c234fb6b31c9dcd386276680ca75f2f5`; appended chronological rerun incident.
- `docs/USER_ACTIONS.md`: blob `ad083f99cf351156a0b13989e31fcb8d2c8587b5`; added UA-017 with exact owner gate order and safety constraints.

All five paths were re-fetched from GitHub after publication. Static checks confirmed the approved fixture statement is present and the Windows contract contains `10..153` and no longer expects `10..152`. This is source/document verification only; the updated Node and SQL tests have not been executed by the assistant or owner. PostgreSQL integration remains **NOT PASSED** until all 46 tests and cleanup pass.


### 2026-11-17 — PostgreSQL integration test 28/46 follow-up: terminal generation task fixture and migration-153 matcher order

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/pin-image-deletion-claims.integration.sql` | `01390370c8beb8250e1c1fce6845a7c4b0fe8077` | `b3fe4533d3491507c4c86530bdb377c1d7947c0c`; terminal task fixture explicitly sets `status='failed'` and `provider_outcome_status='failed'` before parent completion |
| `backend/test/postgres-integration-runner-contract.test.js` | `79b884a2151dc71dec41425a758ff521326a666a` | `4adb47381b2a74d7b878bf1671768f128cda73fc`; matcher now follows actual reference order in migration 153, with correct regex-literal escaping |
| `docs/audits/2026-11-17-postgres-integration-test-28-terminal-generation-task-journal-and-contract-order.md` | `36cac204f747267ced76e70da6df81ce6d3ce71d` | `5419c7478506332416e6e984aeb83295e2a7418c`; owner evidence, diagnosis, all authoring attempts, source SHAs, limits and next steps |
| `docs/PROJECT_STATE.md` | `aa19af49c199f56257a8163348f8b03ed5ba5de2` | `b629df8e277c12e85ffb6b499d0f5036cc1ac77b`; chronological test-28 follow-up record |
| `docs/USER_ACTIONS.md` | `bd8e3a26a79790e12f3f18d48923c16002575838` | `03171708ee19712003b6fadd48811ac4121bc76f`; UA-018 ordered owner sync and rerun gates |

Owner evidence: PowerShell Parser PASS; SQL fixture, 144 migrations 010–153, two CI inline assertions and SQL tests 1–27 PASS; test 28 failed because its generation task remained at default `prepared` while the parent request was set to `completed`. Cleanup succeeded and disposable DB was removed. The supplied Node excerpt showed an incorrect expected reference order; full aggregate Node test counts were not supplied. Assistant corrected the test fixture and matcher, then re-fetched final source and documentation blobs from GitHub. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. Updated source is not runtime-verified; SQL integration remains **NOT PASSED**, tests 29–46 remain unexecuted.


### 2026-11-17 — PostgreSQL Node contract gate: upgrade-fixture regex and migration-count corrections

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `2f0e54ad47ffd05cfca500568a3f962cb6af6c93` | `3c2d82bfafef40d16d6ae6c3eb7f4c7d7292e698`; correct users-table regex literals and dynamic RegExp escaping; update CI chain expectation to 144 migrations 010–153 |
| `docs/audits/2026-11-17-postgres-node-contract-upgrade-fixture-regex-and-migration-count.md` | `49fbaedd17c2422458b35617b89d129af8d629f6` | `980f92ebc2c0fc995d2fac118482e0207eec2d7e`; owner transcript, exact failures, root causes, authoring chronology, source verification and next gates |
| `docs/PROJECT_STATE.md` | `b371be4987f873fd936e06085d47cf455d5f971a` | `108288b3b283fd589a119934d7091b7108d614d9`; chronological record of Node gate failure and source-only correction |
| `docs/USER_ACTIONS.md` | `51568de77eb70247b91a4b1f7c854e6d1c030443` | `268a9378fad00af9bdae0a7676fb307ed4c12623`; UA-019 ordered owner synchronization and rerun gates |

Owner evidence: clean synchronized checkout at `0fc877a0aa5dd47d565f77b9873fc4c62edbf807`; Node suite 42 tests, 39 PASS and 3 FAIL. The three failures were stale/over-escaped test contracts, not confirmed production SQL failures. Assistant corrected only the Node contract test and re-fetched final source and documentation blobs. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. Corrected Node suite is not runtime-verified. Parser and SQL runner were not run after the failed Node gate. PostgreSQL SQL integration remains **NOT PASSED**; no SQL tests have been rerun after this source correction.


### 2026-11-17 — PostgreSQL Node contract gate: dynamic RegExp capture-group correction

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `2765d21320bf1847efb73cf3453d0d3597289df7` | `c4de3c67537cac08daadfbf6f461304bd4b61889`; add missing capture-group opener to dynamic table-definition RegExp |
| `docs/audits/2026-11-17-postgres-node-contract-dynamic-regexp-capture-group.md` | `72215c91b03a4bbd2b99012becefbbb12076cf33` | `be553f81c2507c4e302488d53d48d2c908088196`; owner evidence, diagnosis, exact correction and rerun gates |
| `docs/PROJECT_STATE.md` | `6528b39558cc4e61800e1a608eb7afb40683abe6` | `6f7efe67ae50227f94d2965124d1c28077df2ca3`; chronological Node gate follow-up |
| `docs/USER_ACTIONS.md` | `997a4904adeae4aecfd24fb0cd11a302682f93e2` | `375fe41f5620a8463ce7d2f85e3b06892a7d7b87`; UA-020 ordered owner rerun steps |

Owner evidence: Node suite reported 42 tests, 41 PASS and 1 FAIL. The sole failure was a malformed dynamic RegExp caused by a missing capture-group opener. Assistant corrected only the Node contract test, then re-fetched the final source and inspected the corrected string. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. Corrected Node test is not runtime-verified; Parser and SQL runner remain blocked pending 42/42 Node PASS. PostgreSQL SQL integration remains **NOT PASSED**.


### 2026-11-17 — PostgreSQL Node contract gate: owner confirms 42/42 PASS

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-node-contract-dynamic-regexp-capture-group.md` | `fa16322881f4427ef9330e7292ee5fe833bca977` | `c3d24748a650d39d25fec6094c2f1c6ce8921520`; append owner-supplied clean sync and 42/42 Node PASS evidence |
| `docs/PROJECT_STATE.md` | `ae085d9c5cd3acb0d4aa27c1d689a92d06c514bf` | `78c35f24be22c9aeb5572dafb126a6fe67ffeb97`; chronological record of Node gate PASS |
| `docs/USER_ACTIONS.md` | `4a73391b07b07a9edcf3512b88a091c1c8aa5da7` | `d41553d21b1eef5ec1acaa30cf489325c22f1a12`; UA-021 authorizes PowerShell Parser as next gate |

Owner evidence: clean local checkout at `6512dc8aa4ae882e8be91877185a262787b02f87`, HEAD equal to origin/main. The three Node gate files completed with 42 tests, 42 passed, zero failures/cancellations/skips. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. Node gate is **PASS** based on owner output. PowerShell Parser and PostgreSQL integration have not yet run; next step is Parser (0 syntax errors), followed by guarded SQL runner. SQL PASS still requires all 46 SQL tests and confirmed cleanup.


### 2026-11-17 — PowerShell Parser PASS; guarded SQL runner authorized

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-node-contract-dynamic-regexp-capture-group.md` | `5ad74e1be436daec60453eeb95c880b902529104` | `22845adf4a56a11fc565471b98ed72d336261527`; owner Parser PASS evidence and authorization of next runner gate |
| `docs/PROJECT_STATE.md` | `affe8a9c7f4ee0b4d1b1c3354133e1a279c1a206` | `4dd257a1fecb41f59013bc86574491edc626feb5`; chronological Parser PASS and current SQL verification state |
| `docs/USER_ACTIONS.md` | `4a74d7b13b37e941dab03e8a993a004a0ddadbc7` | `9f3a8c228f2d0c5459bb651aca7ac74bab342fd4`; UA-022 guarded PostgreSQL runner instructions |

Owner evidence: clean local sync at `73a1aef18eaee621783b879aa97ae1527ec9ba5a`, HEAD equals origin/main; PowerShell Parser API printed `PowerShell Parser PASS: 0 syntax errors`. Combined with Node 42/42 PASS, both pre-run gates pass. Assistant did not execute local PowerShell, Node, psql, PostgreSQL or CI. Guarded SQL runner is now authorized but has not yet run; PostgreSQL integration remains **NOT PASSED / NOT YET VERIFIED** pending full evidence of fixture, 144 migrations 010–153, two CI inline assertions, 46 SQL tests and cleanup.


### 2026-11-17 — PostgreSQL test 28 parent generation fixture correction

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/pin-image-deletion-claims.integration.sql` | `1df7078c31ba2992d526c0993802f3819b59df80` | `c58b877c1d51713c6b0d102206d8d4439ec4123e`; align parent request terminal status with its failed task journal |
| `docs/audits/2026-11-17-postgres-integration-test-28-parent-generation-terminal-state-fixture.md` | `44437db99bb398867a141ee670e2c9b944ea34da` | `93c65ebc654707fb4c92e4cb7872e0d98955e798`; record runner output, diagnosis, cleanup and bounded fixture-only correction |
| `docs/PROJECT_STATE.md` | `ad59d017191e82cbd8c1eea0e1d64472b3bafbca` | `05f4f3ce50988388f70046f9e152783c511505b2`; chronological test 28 failure and follow-up |
| `docs/USER_ACTIONS.md` | `6420e4200eade554ed88b23bd3833733ac6f2995` | `6a3db5cad93c7436dcf17ac4834817209c3875df`; UA-023 ordered rerun instructions |

Owner evidence: 144 migrations 010–153 and two CI assertions passed; SQL tests 1–27 passed; test 28 failed because the fixture marked a parent completed despite its only task being failed and nullable `pins` remaining NULL. Disposable DB cleanup succeeded; tests 29–46 were not run. Assistant changed only the SQL fixture, making the parent terminally failed to match its task. No production SQL or migrations changed. Assistant did not execute local commands. Previous Node 42/42 and Parser 0-error gates predate this SQL fixture-only edit; Node must be rerun before guarded SQL runner. PostgreSQL integration remains **FAIL 27/46** until a complete rerun proves otherwise.


## 2026-11-17 — PostgreSQL test 28 deleted-image tombstone regression (migration 154)

Source HEAD before this register refresh: `d2f59a8a9329e91286fb911958db77472039d4be`.

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/154_restore_permanent_tombstone_guard_for_deleted_pin_image_uploads.sql` | `23756878c71b015244d68c0d2113a4de01894245` | `f71be50f88067b0dfaeb32c7a6e46277e2ba0a22`; restore permanent `deleted` path guard while preserving migration 145's expanded durable-reference inventory |
| `backend/test/postgres-integration-runner-contract.test.js` | `ee864877b7e23a7bbb2df036650563516db2058d` | `0e07d7825e37534ef8c4baa8a0afdc251937cf1f`; migration 154 contract and 145-migration CI chain |
| `backend/test/db-migration-chain.test.js` | `11098dc78c2ebd7c344becb25fb8212e695f1ec0` | `44b7c91d21ff4a0f9902e01fa5db2ca3f5841c4f`; canonical range 010–154 |
| `backend/test/verify-script-migration-chain.test.js` | `2ad1899ed3b7cb036c14bc5e7370adbd9d0bf849` | `afa4de20f83827f816b1ede022c55d0ce27a16c1`; Linux/Windows replay contracts through 154 |
| `scripts/verify.sh` | `64bece550c2238194ffb6cdec0ad716a9095c400` | `db3a4d7f3cf97ffc9f72818776cbd9a4ba5d9f7f`; Linux replay requires 145 contiguous migrations |
| `scripts/verify.ps1` | `58fa1439cd6cfda34e0e45b1d7bb4ecc396f851c` | `60c775e5dab91ee760710d3f9bd9d88616584dc7`; Windows replay requires 145 contiguous migrations |
| `scripts/verify-integration.ps1` | `23f35d18f16c3c92970d6e65f25a56d920700357` | `edabf7e7a4ee417d8d7f70b9bdb3b7c6ce4d3b71`; guarded PostgreSQL runner applies 010–154 |
| `.github/workflows/atomic-payment-integration.yml` | `2cd3e1aca4f82fc0fb9edbfe367957f5da31341a` | `ab40127f4398cc97f4b23b088e0988e2a9c2f688`; CI applies migration 154 after 153 |
| `docs/audits/2026-11-17-postgres-integration-test-28-deleted-image-path-tombstone-regression.md` | `54c4bdd80be2c7f8980c2969d98d7e760f5649a0` | `3de2b103b677408cea83820a11f99a07159e2e3f`; owner transcript, regression diagnosis, exact correction, source SHAs, checks and next gates |
| `docs/PROJECT_STATE.md` | `7345b8abd5b926ba7145c8c246fb52ec4f040d3d` | `3824c7808b65a49f1d146a32b877c2bdafe34cbf`; chronological test-28 regression and migration-154 status |
| `docs/USER_ACTIONS.md` | `6fdf3448c5f79f71b130caea3b820b1c7bd882b5` | `d2f59a8a9329e91286fb911958db77472039d4be`; UA-024 owner synchronization, Node/Parser/SQL gates and safety constraints |

Owner runtime evidence before migration 154: Node 42/42 PASS; PowerShell Parser had previously passed 0 syntax errors; guarded PostgreSQL run applied 144 migrations 010–153 and both CI assertions, passed SQL tests 1–27, then failed test 28 because a deleted image path was reused. Disposable DB cleanup succeeded. Assistant added migration 154 and updated contracts/replay/CI/docs, then re-fetched all eight source files and verified final blobs and key static markers. Assistant did not execute local tests, PowerShell, psql, PostgreSQL or CI. The new migration/replay chain is **not runtime-verified**. Owner must rerun Node (43 expected tests), Parser and then guarded SQL runner. SQL integration remains **FAIL 27/46** until all 46 tests and cleanup pass.



### 2026-11-17 — PostgreSQL test 28 follow-up: upload finalization fixture path collision and migration-154 contract regex

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `b0b663b22c336bf72f9317bdb7151f5eb141aa15` | `ff5be4d4ce9160669b87c5ceb5cd09fc024399cd`; correct over-escaped migration-154 regex-literal matchers |
| `backend/test/pin-image-deletion-claims.integration.sql` | `2d2e5b97955a58f1987c856beb1b65906375ddae` | `bd29eb628780cb085e42d7a249802d2f9e10e06c`; isolate AUD-260 with four unique object paths |
| `docs/audits/2026-11-17-postgres-integration-test-28-upload-finalization-fixture-path-collision-and-migration154-contract-regex.md` | `52f241d0abddd2724bc1991107a568a5e4581820` | `38a464692ebfb8fcbba4a25b902efcb432a70b1f`; owner evidence, both root causes, source-only changes, checks, limitations and next gates |
| `docs/PROJECT_STATE.md` | `9b1427d71d7c658dddc27652040caf62f83ed517` | `e15125e09d8c948adc046e5fb5141deeab2bc12e`; chronological test-28 follow-up |
| `docs/USER_ACTIONS.md` | `b2b4a8b27439da98cacbf8697d1fc897ad9ae99e` | `b188c558ab486e7edb20a53468d212ff9ca9ae17`; UA-025 owner synchronization and rerun sequence |

Owner evidence: on main HEAD `21f0bb3c6889ce2cc0830add015d9d5b1c7b7b5d`, PowerShell Parser reported 0 syntax errors; the guarded runner applied the fixture, 145 migrations 010–154 and both CI inline assertions; SQL tests 1–27 passed; test 28 failed in `finalize_pin_image_upload()` because the test fixture reused generation object paths already quarantined or referenced by earlier blocks. Cleanup dropped and confirmed removal of disposable DB `pinposy_sqlint_a1f0fda5a45947bc`. Tests 29–46 did not run. The supplied Node excerpt also exposed over-escaped migration-154 regex matchers; aggregate Node counts were not supplied.

Diagnosis established that lifecycle functions correctly rejected reused paths and the fixture then passed a NULL token to finalization. Assistant changed only test code: four fresh valid 32-hex IDs in AUD-260 and correctly escaped migration-154 contract regexes. No production SQL, migrations, runner, CI, or persistent database changed. Assistant re-fetched both source files and audit from GitHub and statically verified the intended content. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. Corrected source is not runtime-verified; SQL integration remains **FAIL 27/46**, tests 29–46 unexecuted. Next owner gate: clean sync, Node contract tests (expected 43 total, all PASS), then guarded PostgreSQL runner; Parser was just confirmed 0 errors and its script is unchanged.


### 2026-11-17 — PostgreSQL test 28 regeneration replay image-reference regression (migration 155)

Owner evidence: Node 43/43 PASS at pre-fix commit `76593cc93d5251eb33020ef2a395dba2ceaa1c66`; guarded SQL runner applied 145 migrations 010–154 and both CI inline assertions; SQL tests 1–27 passed; test 28 failed because deletion claim returned `claimed: true` despite `pin_regeneration_requests.result_pin.image_url` referencing the object. Disposable database cleanup succeeded; tests 29–46 did not run. SQL integration remains **NOT PASSED (27/46)**.

Root cause: migration 104 added the regeneration replay payload check; migration 145 replaced `claim_pin_image_deletion()` and omitted it; migration 153 inherited the omission while restoring permanent quarantine. Migration 154 only updates upload reservation behavior. The SQL fixture was already correctly exercising the missing production guard.

| Path | Final blob SHA | Reason |
|---|---|---|
| `db/migrations/155_restore_regeneration_replay_image_reference_to_deletion_claim.sql` | `833e9f88e1116a9ddbb5616d86aba5ca5a989e32` | migration 155 restores the regeneration replay payload guard while preserving migration 153 quarantine semantics |
| `backend/test/postgres-integration-runner-contract.test.js` | `b211d7ed26d2a3d0561e07a6e6de426edd39c9a0` | static migration-155 contract and 146-migration CI chain assertion |
| `backend/test/db-migration-chain.test.js` | `13771235cb0d072dc7097111d584b1676f2adb90` | canonical migration chain extended through 155 |
| `backend/test/verify-script-migration-chain.test.js` | `b9be3b8594476277ff52c4391aa3f5959ece4b7f` | Linux and Windows replay contracts expect 146 migrations 010–155 |
| `scripts/verify-integration.ps1` | `8151d8a89de49b6acf218e41475587516342a207` | guarded Windows PostgreSQL runner applies 146 migrations 010–155 |
| `scripts/verify.sh` | `7b9ee6c07e09e49df6e1ac238ec079c8b423e79c` | Linux replay sequence extended through migration 155 |
| `scripts/verify.ps1` | `71bb6c7e27603016272b343b5b8d6185ff58e400` | Windows replay sequence extended through migration 155 |
| `.github/workflows/atomic-payment-integration.yml` | `2ee2e8da431e118d99a25a108782bf5db8e02945` | CI applies migration 155 after migration 154 |
| `docs/audits/2026-11-17-postgres-test-28-regeneration-replay-image-reference-guard-regression.md` | `50d145c74007420d787f5a4df1209f592943bd0b` | full owner evidence, root cause, source changes, limits and gates |
| `docs/PROJECT_STATE.md` | `d7591f4c8e62c33f64ff4a22926211026a2f0388` | chronological project incident and migration-155 status |
| `docs/USER_ACTIONS.md` | `e6356416872fff2172657f6b828dd5956ff3f57f` | UA-026 owner synchronization and verification steps |

Migration 155 is additive and starts from migration 153's current claim function, restoring the `result_pin ->> 'image_url'` check while preserving all other reference inventory, permanent expired-claim quarantine, deleted tombstone handling, token fencing and service-role-only execution. Historical migrations and the existing SQL regression fixture were not modified. The migration-155 Node contract and all migration replay/CI counts were advanced to 146 contiguous migrations 010–155.

Assistant actions: fetched the current GitHub source and docs; compared migrations 104, 145, 153 and 154; read the failing test fixture; added migration 155; updated Node/replay contracts, local replay scripts and CI; created the incident audit; appended PROJECT_STATE and UA-026; then fetched the changed files again. Assistant did not execute Node, PowerShell, psql, PostgreSQL or CI. The owner's 43/43 Node PASS and 27/46 SQL result predate migration 155. Updated Node suite is expected to have 44 tests; Parser and SQL replay must be rerun by owner. Require 44/44 Node PASS, Parser 0 errors, then 146 migrations, two CI assertions, 46 SQL tests and cleanup. Nine Bash concurrency scripts remain outside this runner and unverified.


### 2026-11-17 — PostgreSQL test 28: upload-reservation regeneration replay-reference regression (migration 156)

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `db/migrations/156_restore_regeneration_replay_image_reference_to_upload_reservation.sql` | `41c41afb34686b970695b2d9f0fc98c5af81af54` | `a7612da04c4b136a073be63f0b2d3ccc5905feaa` |
| `backend/test/postgres-integration-runner-contract.test.js` | `cf32991a9c59cdc8fb326e20811b3d58e3d57af0` | `42e176a8f834ca59185301893dd09a987172f3f1` |
| `backend/test/db-migration-chain.test.js` | `b9847a527d3be60c109d4c5ed68cfe699146cd55` | `9bec3818487d3242d9b45f6e3a9f0dc79f51a5cb` |
| `backend/test/verify-script-migration-chain.test.js` | `700883c900a941608bdcf93cee483505ea5b6936` | `82a26145a99797a437ff4b063f7e903f0ecc5134` |
| `scripts/verify-integration.ps1` | `483ef0211e23a50ea50d1c80b9d47ce4140c09b3` | `9c51c2c32875873e5fa387938d808b8f2d9510e2` |
| `scripts/verify.sh` | `97f30af9b7954f43e9b961e1e05dba6b33ec2bb4` | `86bf1a4c48dadfaae7ad8558fea9f86c4e058186` |
| `scripts/verify.ps1` | `2ce1a056702d712e82c50985cc3a4c1b1ebba3a1` | `04b6969ed7da3c980c6855bd19fd4e2a60e3912f` |
| `.github/workflows/atomic-payment-integration.yml` | `18732c036fd677cedbc5c35419e2f2aa110a84f3` | `9295b7bd9ec202cb723c396bf39f5d9f061946ad` |
| `docs/audits/2026-11-17-postgres-test-28-upload-regeneration-replay-reference-regression-migration-156.md` | `fd0c620669d29282ee1cd1c32d3da0c48788a078` | `9ed8b7e70439cb177b614b610a2f7424e1bd8c45` |
| `docs/PROJECT_STATE.md` | `9759f9652f5793ce1abe00834e1f8d817ccec253` | `16fd01451d8ac955255c7ac6aa95fbd17c8fc47e` |
| `docs/USER_ACTIONS.md` | `640f978741b0c78aea15433925aeb70411567fc2` | `e717ce549c348bd58bf51f62a837ed9b0350479d` |

Owner evidence: clean main 484a7857e243ab8629b4056bb226b1dfea05806f; fixture and 146 migrations 010–155 applied; two CI inline assertions and SQL tests 1–27 passed; test 28 failed because upload reservation ignored `pin_regeneration_requests.result_pin.image_url`. Disposable database `pinposy_sqlint_d2afcaa5940843eb` was dropped and removal confirmed. Tests 29–46 were not run. Diagnosis: migration 107 introduced the replay payload guard; migration 145 replaced the function without it; migration 154 restored tombstone protection but still omitted the guard. This is a production SQL regression, not a fixture defect.

Migration 156 restores the missing replay payload reference check in `begin_pin_image_upload()`, based on migration 154 and preserving the full current reference inventory, permanent deleted/quarantined path protection, and service-role-only execution. Historical migrations and the regression fixture remain unchanged. The migration chain and all local replay/CI paths now expect 147 contiguous migrations 010–156; CI explicitly applies migration 156. Source files were re-fetched and their final blob SHAs recorded above. Assistant did not run Node, PowerShell, psql, PostgreSQL, Bash or CI. Migration 156 and updated tests/scripts are not runtime-verified; owner must run Node (45 expected tests), Parser (0 syntax errors), then guarded SQL replay requiring all 46 tests and cleanup. Detailed chronology and safety constraints are in the audit and UA-027. Nine Bash concurrency scripts remain outside this runner.


### 2026-11-17 — PostgreSQL test 29 retention-inventory path collision and migration-156 contract regex

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration-runner-contract.test.js` | `a381cd497fc199e5fcba6464c842fd5f5fc664d1` | `a586d37c347e406b8511436f0aba8044a0812b9e`; correct four over-escaped migration-156 contract regex literals |
| `backend/test/pin-image-retention-inventory.integration.sql` | `84f8c6c1ebd3d3c529161019c731d2afbbfe882c` | `3d8961c5e68f70c5573e6e8f4d45d2fdae827d39`; use UUID-derived object paths to isolate test 29 from test 28 lifecycle tombstones |
| `docs/audits/2026-11-17-postgres-test-29-retention-inventory-path-collision-and-migration156-contract-regex.md` | `a44014fa5068917ed52f7fa7f6a8f2c0ede96f3a` | `35dccdeb39d89eca4d324ba48705eb085d41b66b`; owner transcript, root causes, changes, exact SHAs, limitations and next gates |
| `docs/PROJECT_STATE.md` | `d30deff1dd9fabe2fa4df579fab356d9dabe146a` | `f7df5889aaa36b3b47e3ecc8c33b0f706625d6dc`; chronological test-29 incident and status |
| `docs/USER_ACTIONS.md` | `ef037d095fc670dcbd0c1fad1cfe03d84c5cb5e1` | `b2b998e2cb5f5960f40e91c6e60c7690f39717e5`; UA-028 synchronization and verification gates |

Owner evidence: on clean main `5aee55dcf504dbb4e8ece704733681afcb4436f0`, PowerShell Parser passed with 0 syntax errors; the guarded runner applied the fixture, 147 migrations 010–156 and both CI assertions; SQL tests 1–28 passed; test 29 failed because its fixed `generation-eeee...eeee.png` path collided with the same path used and tombstoned by test 28. Disposable DB `pinposy_sqlint_ebd8138f1c3143c8` was dropped and removal confirmed; tests 30–46 did not run. The Node excerpt showed a migration-156 contract regex failure, but did not include aggregate test totals.

The assistant corrected only test code: migration-156 contract regexes now match the actual SQL, and test-29 object paths derive from generated user/project UUIDs. The lifecycle trigger correctly rejected the colliding path; no production SQL, migrations, triggers, runner, or CI changed. Assistant re-fetched both source files and all documentation after publication and recorded exact blobs above. Assistant did not execute Node, PowerShell, psql, PostgreSQL, Bash or CI. Corrected source is not runtime-verified. SQL integration remains **NOT PASSED (28/46)** until all 46 ordered tests and cleanup pass. Next owner gates: Node (previously expected 45 tests, all PASS), PowerShell Parser (0 errors), then guarded runner requiring 147 migrations 010–156, two inline assertions, 46/46 SQL tests and cleanup. Preserve PID 15220, port 55439 and `X:\\PinPosy-verify-pg18`; no production/`PIN_TRIAL` or guard bypass. Nine Bash concurrency scripts remain outside this runner.


### 2026-11-17 — PostgreSQL test 34 stale credit-ledger expectations

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration.sql` | `0181cd42dbf41947ea1d3cc33cbd852c291870ee` | `c8ed7c5747829e1e78ba23fa6a81a36395a6657e`; align expected balance (140), ledger row count (4), and migration-chain header (010–156) |
| `docs/audits/2026-11-17-postgres-test-34-credit-ledger-expectations.md` | `e252713ecff13df3cb19b26f75c52f82e3534339` | `ee5c5a4dcb41f385dae382a60a28a98fff8a7d88`; owner evidence, arithmetic diagnosis, changes, limitations and next gates |
| `docs/PROJECT_STATE.md` | `f1bcd7db53bfdb579666fbd98237b795b5015204` | `b34097697c8c011a3a43f15eae15fed1b943d36b`; chronological incident and current SQL test status |
| `docs/USER_ACTIONS.md` | `65cc23fba5e7169135e32b84bd50637dda5720c7` | `31b9b95c100eec83feead867e6b04f499047e8d1`; UA-029 rerun instructions |

Owner evidence: clean main `b8e8073bd81f510f7648ab9c584584a24f9d40cf`; Node gate 45/45; PowerShell Parser 0 syntax errors; guarded runner applied fixture, 147 migrations 010–156 and two CI inline assertions; SQL tests 1–33 passed; test 34 failed because the test expected 100 credits and 2 ledger rows despite three successful purchases (100, 25, 15) and one -10 adjustment. Correct arithmetic is 140 credits and four ledger rows. Disposable DB `pinposy_sqlint_fb3cc84d67ee46ab` was removed successfully; tests 35–46 did not run.

Only the SQL integration test was changed; production SQL and application code were not changed. The corrected test is not runtime-verified. Assistant did not run Node, PowerShell, psql, PostgreSQL, Bash or CI. Next owner gates: sync latest main; Node tests; Parser; guarded runner requiring 147 migrations, two assertions, 46/46 SQL tests and cleanup. Preserve PID 15220, port 55439 and `X:\\PinPosy-verify-pg18`; no production/`PIN_TRIAL` or guard bypass. Nine Bash concurrency scripts remain outside this runner.


### 2026-11-17 — PostgreSQL test 34 follow-up: reservation fixture balance

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration.sql` | `1cc9638400d4c1a63960424fab500fbd94335e5b` | `1bf861a6116e2a6d487f0df3cca748a69a0daf6b`; normalize the later reservation fixture to 100 credits through the atomic ledger RPC and assert the fifth ledger row |
| `docs/audits/2026-11-17-postgres-test-34-generation-reservation-fixture-balance.md` | `98912b1d5e487af1cc120d370689b9e74acf33ce` | `141ab19a4ac2a9439179827e668244c1ff878757`; owner transcript, corrected diagnosis, fixture change, exact SHAs, limits and next gates |
| `docs/PROJECT_STATE.md` | `9570c2194fd483638e189c8ce9910692a74aa04a` | `b3e074be18839bb8e883248cf73bc32caea8b55a`; chronological follow-up and current SQL verification status |
| `docs/USER_ACTIONS.md` | `976715e07da973cc8e819a5f2d50ba515ff57c55` | `e45879d74eeeafc26bede325cae9adf5c77352ce`; UA-030 owner synchronization and rerun gates |

Owner evidence: clean local main `0868d0b3f87a45bf1c680c73efd6ca53ccb16eea`; Node 45/45; PowerShell Parser 0 syntax errors; guarded runner applied the fixture, 147 migrations 010–156 and 2 CI assertions; SQL tests 1–33 passed and test 34 failed because its later reservation scenario expected a 100-credit budget although the earlier purchase/adjustment sequence left 140. Disposable DB `pinposy_sqlint_9a31f4922b584047` was removed successfully; tests 35–46 did not run.

The earlier test-34 audit correctly updated the balance and ledger expectations to 140 and 4, but did not account for the downstream reservation test's 100-credit assumption. The follow-up adds a -40 adjustment using `adjust_credits_balance_and_log`, verifies balance 100 and ledger row 5, and leaves production SQL untouched. The new fixture is **NOT RUNTIME-VERIFIED**. Assistant did not run Node, PowerShell, psql, PostgreSQL, Bash or CI. Next gates: synchronize latest main; Node 45/45; PowerShell Parser 0 errors; guarded runner with 147 migrations, 2 inline assertions, 46/46 SQL tests and confirmed disposable DB cleanup. Preserve PID 15220, port 55439 and `X:\\PinPosy-verify-pg18`; no production/`PIN_TRIAL` or guard bypass. Nine Bash concurrency scripts remain separate and unverified.


### 2026-11-17 — PostgreSQL test 34: unknown provider outcome requires a durable image-task fixture

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration.sql` | `32d82afb8a9bff3b86b096638465aa4dae70656a` | `3d1e7827faf703ecfb86bff67a626ecf6a264321`; insert a durable `submitting` image-task row before asserting reservation retention for an unknown provider outcome |
| `docs/audits/2026-11-17-postgres-test-34-unknown-provider-reservation-task-fixture.md` | `db991aef9e54c46bf000fc671e798d21a0c7b048` | `80dfe7db36f8277157ebd09a55494d266792f6f6`; owner evidence, migration-088 diagnosis, fixture-only correction, limitations and next gates |
| `docs/PROJECT_STATE.md` | `f443b242f6bcbf9e9d970fecec827ce0e311960c` | `ddb567d8f96a97a55dec8f948ddc7b829c66fe8e`; chronological test-34 follow-up and current SQL verification status |
| `docs/USER_ACTIONS.md` | `2315ce3515b19346075474b961bab7e6bf86a699` | `c3d675dae86a9047cf9f0413cd238b499400d2da`; UA-031 owner synchronization, Node/Parser/SQL gates and safety constraints |

Owner evidence: clean local main `0c413265da7c6b09c0ed6fd58d68ed8e299a5a8b`; Node 45/45 PASS; PowerShell Parser 0 syntax errors; guarded runner applied the upgrade fixture, 147 migrations 010–156 and two CI inline assertions; SQL tests 1–33 passed and test 34 failed at `unknown provider outcome must retain its credit reservation`. Disposable database `pinposy_sqlint_9f82b9c7dc774317` was cleaned up and dropped; tests 35–46 did not run.

Root cause: migration 088 releases an unknown request's image-credit reservation if no durable `pin_generation_tasks` row exists, because the image-task plan is persisted before the first image-provider call. The failing fixture manually inserted a request and reservation but omitted the task row, so the migration correctly released it. The existing reservation integration test models an ambiguous provider outcome by inserting a `submitting` task first. Assistant changed only the SQL test fixture to add that linked task row before setting the request to `unknown`; no production SQL, migrations, application code, runner or CI changed.

Assistant fetched the relevant test, migrations 045/054/066/074/088/150 and current documentation; compared the existing reservation fixture; published the correction; created the audit; updated PROJECT_STATE and UA-031; and re-fetched source/docs for final blob verification. Assistant did not execute Node, PowerShell, psql, PostgreSQL, Bash or CI. The corrected fixture is **NOT RUNTIME-VERIFIED**. Next owner gates: clean sync; Node 45/45; PowerShell Parser 0 errors; guarded runner requiring 147 migrations 010–156, two inline assertions, 46/46 SQL tests and confirmed disposable DB cleanup. Preserve PID 15220, port 55439 and `X:\\PinPosy-verify-pg18`; do not bypass guards or use production/`PIN_TRIAL`. Nine Bash concurrency scripts remain separate and unverified.

### 2026-11-17 — PostgreSQL test 34: generation completion reservation contract

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration.sql` | `dbdf95829a54cc160d0764f76075d2c92137d5d0` | `b709f258ce17716f2bbb0eabcb18880bbbaa3678`; reserve credits before completion, release the isolated unknown-outcome reservation only after its debit-fencing assertion, and test insufficient funds at reservation time |
| `docs/audits/2026-11-17-postgres-test-34-generation-completion-reservation-fixture.md` | `2bddfe89aba66346ecbc63d35621269a62a12a11` | `f6a0100113d3c3389201f913cf9f12f704ddaf80`; owner evidence, migration-054 contract diagnosis, fixture changes, publication correction history, limits and next gates |
| `docs/PROJECT_STATE.md` | `0c13c4392f858550ab13e211511fddc0e02f605b` | `e14ce493921357b7cf612e0ea418f2ad167edef7`; chronological incident, evidence, exact source SHAs and next gate |
| `docs/USER_ACTIONS.md` | `6e5df1c93343d01b2770508acd20d263011354f2` | `b1c52e0f7a2db291a5ec2ac84ebb1c32c967c101`; UA-032 synchronization and rerun instructions |

Owner evidence: clean local main `a256df3a8dc45be9e082a18fb3f1374341e4eb3c`; Node contract suite 45/45 PASS; PowerShell Parser 0 syntax errors; guarded runner applied the fixture, 147 migrations 010–156 and two CI inline assertions; SQL tests 1–33 passed and test 34 failed at `generation credit reservation is missing`. Disposable database `pinposy_sqlint_e7bae68c80ff4f2a` was terminated/dropped and removal confirmed; tests 35–46 did not run.

Diagnosis: migration 054 requires an active matching credit reservation before `complete_pin_generation_request()`; the test called begin then complete without reserving. The prior unknown-provider fixture also left a 60-credit reservation active after its fencing assertion, so it needed a definitive failed transition/release before subsequent independent credit scenarios. Only the SQL test fixture changed; no production SQL, migrations, application code, runner, CI, or persistent database changed.

Publication history: source commit `c7a3097b43b0c3a426c683800bfadef1d0dad9a0` was followed by correction commit `b709f258ce17716f2bbb0eabcb18880bbbaa3678`, which moved the reservation cleanup after the competing-debit assertion. Final source blob is the one listed above. The final fixture is **NOT RUNTIME-VERIFIED**. Assistant did not run Node, PowerShell, psql, PostgreSQL, Bash or CI. Next owner gates: sync latest main; Node 45/45; Parser 0 errors; guarded runner requiring 147 migrations, two assertions, 46/46 SQL tests and confirmed disposable DB cleanup. Preserve PID 15220, port 55439 and `X:\\PinPosy-verify-pg18`; no production/`PIN_TRIAL`, no guard bypass, no secrets. Nine Bash concurrency scripts remain separate and unverified.

| `backend/test/postgres-integration.sql` | `fce98ac3665f92b6126d2164439295d7c29c0e31` | `29b393ece2738f94b5ecb9ac5a74663f8581d66e`; test 34 fixture explicitly approves pins before Pinterest publication/scheduling under migration 148 |
| `docs/audits/2026-11-17-postgres-test-34-pinterest-publication-approval-fixture.md` | `eaec9d6346f16cef415bd10bcb6ac369164217e6` | `8393658dbba51306b2d9595ecee201c4050d005e`; owner evidence, migration-148 diagnosis, fixture-only correction, checks and limitations |
| `docs/PROJECT_STATE.md` | `f8867fb746b70c97407fc94e9dfb386c053cd566` | `a13916715b362b43447e338781f1276956467fba`; chronological test-34 approval fixture incident and next verification gate |
| `docs/USER_ACTIONS.md` | `be5e061c1c0cc8599ebfc89ed9cd9cd042a0311c` | `b47b9ecd91de60f953af71205223ed853d7e6210`; UA-033 owner sync and rerun instructions |


### 2026-11-17 — Owner sync confirmation after PostgreSQL test 34 approval fixture

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/PROJECT_STATE.md` | `87c58f59130efedb1c9a54533fd7adba7c3d64f5` | `099848cfbb18b7f2042f49a87fe4db0e731be83f`; record owner-confirmed clean fast-forward and exact synchronized HEAD |
| `docs/audits/2026-11-17-postgres-test-34-pinterest-publication-approval-fixture.md` | `fd359be9d6ab6b90233ec550bfd6f161c5d5f664` | `624c6c637e5b87150f93cfa8f6725d442ed971d0`; append local sync evidence and explicitly distinguish synchronization from runtime verification |
| `docs/USER_ACTIONS.md` | `7ea9eee917568892d1e242ba3a386432d19e7142` | `54119ea27dec7d5599857c6a7ac077523c339ca0`; update UA-033: sync completed, Node/Parser gates remain |

Owner evidence: `git pull --ff-only origin main` fast-forwarded local main from `60251392` to `ff1ea965`; `HEAD` and `origin/main` both equal `ff1ea965d644008d7fcd1160516042b288a4690a`; both pre- and post-sync `git status --short` outputs were empty. This proves a clean synchronized working copy only. Node/Parser/PostgreSQL reruns after the approval-fixture change are still outstanding; tests 35–46 and the separate nine Bash concurrency scripts remain unverified.


### 2026-11-17 — PostgreSQL test 34 approval fixture: preflight gates passed

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/PROJECT_STATE.md` | `30efefa406e1689aad226a9e080574acbd70c9a0` | `8473d9ecd1f70a1dd6e75cced822872b73a5a973`; record owner evidence for Node 45/45 and PowerShell Parser 0 errors after fixture correction |
| `docs/audits/2026-11-17-postgres-test-34-pinterest-publication-approval-fixture.md` | `26f458b8ffacdc7743c4898d4c3fa6d4956a4382` | `007b3d16dca8701c75bba367a721db490b7c82c7`; append exact preflight outputs, next guarded runtime gate and limits |
| `docs/USER_ACTIONS.md` | `381dc2503c3805fff1efa446277578d770803262` | `90bc3816ad47433536678adc98f36e7c80755da9`; advance UA-033 to guarded PostgreSQL runner |

Owner evidence: after syncing to `948df3b9c9590fd78e6beb1690dcd3785e91d54f`, Node contract/migration/replay-chain command reported 45 tests, 45 pass, 0 fail, 0 skipped; PowerShell Parser reported 0 syntax errors. These gates were rerun after the SQL fixture correction. Guarded PostgreSQL runtime has not yet run; 46/46 SQL test completion and disposable DB cleanup remain outstanding. Nine Bash concurrency scripts remain separate and unverified.


### 2026-11-17 — PostgreSQL test 34 billing webhook audit privilege failure

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-test-34-billing-webhook-audit-privileges.md` | `2d98e131094edfd6126de6320333785cb9a4b2be` | `26070b0e9888604293add2a8402c8fde216648d0`; preserve full owner-run evidence, first failing assertion, cleanup, uncertainty and next investigation |
| `docs/PROJECT_STATE.md` | `c2f5e08e2c53d393e1169400dca6a2fd36f47418` | `da0db825f72c58b82d3442e3fdcedf1ecda50b83`; append chronological evidence and mark SQL suite FAIL |
| `docs/USER_ACTIONS.md` | `a3700c597e03c9da5e5f9c5bf151200146256ff8` | `01521098eb950608c665309cbafad245d5d65b28`; record owner rerun outcome and suspend rerun pending diagnosis |

Owner evidence: local clean main fast-forwarded from `948df3b9` to tested code HEAD `1b855857c4df31b9233819e404bd697591f28acb`; runner applied upgrade fixture and migrations 010–156, passed two inline assertions and SQL tests 1–33, then failed test 34/46 with `billing webhook audit table privileges are too broad or insufficient`. Tests 35–46 did not run. Disposable database `pinposy_sqlint_9f1cf3d0c7f74745` was removed by the runner. Root cause remains undiagnosed; the focused privilege test passed earlier in the same run, so the broader assertion and role/grant model must be compared before changing anything. No production database or persistent PostgreSQL data was touched according to the supplied transcript.


### 2026-11-17 — PostgreSQL test 34 billing webhook audit privilege assertion correction

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `backend/test/postgres-integration.sql` | `405ebc7b556ea051525513439b37582d7904d2e6` | `5cf3b1c2b589ba73205e823ec30f28b9193a1c60`; align broad assertion with migration 042 and focused test: service_role SELECT+INSERT only; no client access, UPDATE or DELETE |
| `docs/audits/2026-11-17-postgres-test-34-billing-webhook-audit-privilege-assertion-fix.md` | `eda62d6511a3d52144f5b44c069eae656e01b225` | `6e10fb37ac6e95fdf06c124b629184b32ba9315a`; document diagnosis, exact privilege contract, source-only fix and verification limits |
| `docs/PROJECT_STATE.md` | `536495357dfa8bddccab6e8690a3479a93b062c9` | `6451fecac118e9591c96fb966ac71f06bbfff048`; append diagnosis, source change, evidence and pending runtime verification |
| `docs/USER_ACTIONS.md` | `e268830c233832d13e93a8f4f7a24ac1cbf55cdf` | `93d869fabf789f11fad8afb20abbd5f84dc6947a`; add UA-034 exact sync, Node, Parser and guarded PostgreSQL rerun steps |

Diagnosis evidence: migration 029 grants INSERT to service_role; migration 042 explicitly grants SELECT for backend-protected administrative reads; focused privilege test expects SELECT+INSERT and denies UPDATE/DELETE; the broad test 34 assertion incorrectly denied SELECT. Only the SQL test assertion changed; no production grants, migrations or app code changed. The source correction is **NOT RUNTIME-VERIFIED**. The previous owner run remains FAIL, with tests 35–46 not run. Next gates are Node 45/45, PowerShell Parser 0 errors, then guarded PostgreSQL runner requiring 46/46 tests and disposable DB cleanup.


### 2026-11-17 — owner synchronization evidence for billing webhook privilege assertion fix

| Path | Commit / reason |
|---|---|
| `docs/PROJECT_STATE.md` | `2a97c0f2a3354dcb90459007b4b6ffe2b3e49d7a`; record clean fast-forward synchronization evidence and distinguish it from runtime verification |
| `docs/USER_ACTIONS.md` | `fd011eae9828c1903436113f62fdbdca806b8c1e`; update UA-034 with completed sync and remaining ordered preflight gates |

Owner evidence: pre/post `git status --short` empty; fast-forward `1b855857..3e186f14`; local HEAD = origin/main = `3e186f149bbda21235c1389ca5ce16de7619cd61`. This is synchronization evidence only. Node 45-test gate, PowerShell Parser gate and guarded PostgreSQL integration remain outstanding; source fix is not runtime-verified.


### 2026-11-17 — Node preflight PASS after billing webhook privilege assertion fix

| Path | Commit / reason |
|---|---|
| `docs/PROJECT_STATE.md` | `222b93658101e34907982f566a807872bfe991e2`; record owner synchronization and exact Node TAP result |
| `docs/USER_ACTIONS.md` | `98565d45a8721d602f7f89cd8f882a30ba2db39d`; advance UA-034 to PowerShell Parser gate |
| `docs/audits/2026-11-17-postgres-test-34-billing-webhook-audit-privilege-assertion-fix.md` | `4026649b2f3501b6487a86c6cbf82c67ac25bfa3`; append owner preflight evidence and remaining runtime limitations |

Owner transcript: clean sync to `45fb5f300b1cd334ad8128a76f5d694f52389861`; Node TAP **45/45 pass, 0 fail, 0 cancelled, 0 skipped, 0 todo**. PowerShell Parser and guarded PostgreSQL integration are still outstanding; no 46/46 SQL result is claimed.


### 2026-11-17 — PowerShell Parser preflight PASS; guarded PostgreSQL run next

| Path | Update |
|---|---|
| `docs/PROJECT_STATE.md` | Record clean owner sync at `097765bd924cb938103ac4ec779b17af23eacf2c`, PowerShell Parser PASS and remaining runtime limitation |
| `docs/USER_ACTIONS.md` | Advance UA-034 to the guarded PostgreSQL integration runner; preserve stop conditions |
| `docs/audits/2026-11-17-postgres-test-34-billing-webhook-audit-privilege-assertion-fix.md` | Append exact owner Parser evidence and clarify that SQL runtime is still unverified |

Owner evidence: clean working tree; `HEAD == origin/main == 097765bd924cb938103ac4ec779b17af23eacf2c`; PowerShell Parser exact output `PowerShell Parser PASS: 0 syntax errors`. Combined with the previously recorded Node **45/45 PASS**, both preflight gates are satisfied. The next action is the guarded runner in UA-034; no 46/46 SQL result is claimed.


### 2026-11-17 — PostgreSQL runner synchronization guard stop

| Path | Final blob SHA | Commit / reason |
|---|---|---|
| `docs/audits/2026-11-17-postgres-runner-sync-guard-stop.md` | created in the preceding audit commit | Preserve exact owner transcript, four intervening documentation-only commits, runner guard ordering, impact and next safe action |
| `docs/PROJECT_STATE.md` | 4f3f4f25234eea64a84a16cfffb1c1a8fdafd63f | a807dfb467ea560a07f88e5577ba1471f265a0f9; record the synchronization safety stop and explicitly state that PostgreSQL was not reached |
| `docs/USER_ACTIONS.md` | d7844d353a1c0efb489f36f8483546ffa292a9de | e9c7da788675263c534f55420375fdd4fbe22697; update UA-034 with exact fast-forward synchronization commands and ordered gates |

Evidence: owner runner stopped because local HEAD `097765bd924cb938103ac4ec779b17af23eacf2c` differed from fetched origin/main `30e1ac9f9e5eaf5e79496c1ceda5b7e42a55749d`. GitHub compare shows four commits ahead, zero behind, all documentation-only. Runner source confirms this guard precedes PostgreSQL listener validation, password prompt, psql, role/database creation and SQL execution. No SQL tests ran; no disposable database was created. This is not a PostgreSQL failure or a passing SQL result. PostgreSQL runtime remains NOT RUNTIME-VERIFIED.

Assistant actions: GitHub compare, commit inspection, documentation and runner source reads, audit creation, and updates to project state, owner actions and register. No local shell, Node, PowerShell, psql, PostgreSQL, Bash or CI commands were executed by the assistant; no source, migration or database was changed.


### 2026-11-17 — PostgreSQL runner empty temporary-role password stop

| Path | Blob SHA / commit | Purpose |
|---|---|---|
| `docs/audits/2026-11-17-postgres-runner-empty-temporary-password-stop.md` | created in this documentation update | Owner transcript, source control-flow proof, exact execution boundary, safe next action and assistant action log |
| `docs/PROJECT_STATE.md` | updated in this documentation update | Chronological owner evidence and current PostgreSQL runtime status |
| `docs/USER_ACTIONS.md` | updated in this documentation update | UA-034 password precondition, safe rerun instruction and secret-handling warning |

Owner evidence: local main fast-forwarded from `30e1ac9f` to `9206d830`; clean worktree; HEAD = origin/main = `9206d83076c4ea59c0d66be15482bf58d7217226`; Node suite **45/45 pass**. Runner verified listener PID 15220 / `X:\\PinPosy-verify-pg18`, then rejected an empty hidden password for `pinposy_verify_admin`. Source blob `483ef0211e23a50ea50d1c80b9d47ce4140c09b3` proves the empty-password guard precedes PGPASSWORD setup and all psql calls. No DB connection, role/database creation, migration, inline assertion, SQL test or cleanup occurred. This is a local input stop, not a SQL runtime result. Historical SQL run remains FAIL at 34/46; fix NOT RUNTIME-VERIFIED. Assistant inspected GitHub source/docs and documented the event; no local shell/database/test execution and no secret access. Preserve listener identity; rerun only with a valid non-empty temporary-role password entered locally at the hidden prompt. Nine Bash concurrency scripts remain unverified.


### 2026-11-17 — Second PostgreSQL runner synchronization stop

| Path | Purpose |
|---|---|
| `docs/audits/2026-11-17-postgres-runner-second-sync-guard-stop.md` | Owner transcript, exact local/remote SHAs, runner guard proof, impact, safe synchronization steps and assistant action log |
| `docs/PROJECT_STATE.md` | Chronological project-state entry for the second sync stop |
| `docs/USER_ACTIONS.md` | UA-034 safe fast-forward sequence and next guarded runner action |

Owner transcript: local HEAD `9206d83076c4ea59c0d66be15482bf58d7217226`; runner fetched origin/main `5fa8d042f7e85339565bae9a8f34e8ebe654100d` and stopped at repository synchronization guard. The remote advancement was caused by assistant's preceding documentation-only commits. Source `scripts/verify-integration.ps1` blob `483ef0211e23a50ea50d1c80b9d47ce4140c09b3` confirms the guard precedes listener validation, password prompt, psql, database operations and tests. No PostgreSQL interaction or SQL test occurred. Next: owner fast-forwards, confirms clean worktree and matching SHAs, then reruns guarded runner. Prior Node 45/45 and Parser 0-error gates are from unchanged source; repeat/reassess if code changed. Historical SQL runtime remains FAIL at 34/46; assertion fix NOT RUNTIME-VERIFIED; nine Bash concurrency scripts unverified. Assistant inspected transcript/source/docs and updated records only; no local commands, DB, credentials or source changes.


### 2026-11-17 — PostgreSQL integration test 35/46: OAuth stale-session assertion

| Path | Purpose / recorded evidence |
|---|---|
| `docs/audits/2026-11-17-postgres-integration-test-35-pinterest-oauth-stale-session-assertion.md` | Full owner run result, exact failure, source diagnosis, correction details, commit/blob SHAs, cleanup, verification limits, assistant action log and a failed pre-write edit-preparation attempt (no repository changes) |
| `backend/test/pinterest-oauth.integration.sql` | Corrected test 35 assertion: stale callback must return `stale_session`, preserve the already-connected account and must not create an old-session account; commit `4e9434c8eaa72a8ff4053521716b144b2b947396`, blob `440812c1c1c341036d78db39973333cebc1f5b6f` |
| `backend/test/postgres-integration-runner-contract.test.js` | Added source-contract guard for the corrected OAuth assertion; commit `5b7c354f532e5a5d896edd9ca32934368b24b670`, blob `7abd35fbe62c6db075041fbba3bd76b465057b90` |
| `docs/PROJECT_STATE.md` | Chronological SQL test 35 evidence, diagnosis, edits, exact runtime status and next gate |
| `docs/USER_ACTIONS.md` | UA-034 owner transcript and next Node 46-test gate followed by guarded PostgreSQL rerun |

Owner evidence: clean synchronization at `68d32f33a6760b27577cbe15716f0c61c97984ef`; fixture PASS; 147 migrations 010–156 PASS; two inline assertions PASS; SQL tests 1–34 PASS; test 35/46 failed; tests 36–46 NOT RUN; disposable DB `pinposy_sqlint_66dec8d3e0aa48e4` cleanup confirmed. Source review found the test expected zero active Pinterest credentials after it had already reconnected an account; migration 032 correctly returns `stale_session` without disconnecting that existing account. The correction is test-only. New Node assertion and SQL test correction are NOT RUNTIME-VERIFIED; expected combined Node count is 46. Overall SQL integration remains NOT PASSED. Assistant used GitHub source reads/edits only and did not execute local tests or database commands.

### 2026-11-17 — PostgreSQL integration test 38/46: legacy publication-history fixture

| Path | Blob SHA / commit | Purpose |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md` | blob `f1da6b17b49aecd6cbaf5a6dc1f0af5679133036`; created by commit `ca6de16ec64946a7f6ad837ba93f772f4b89bb49` | Owner transcript, test 38 failure, source-level diagnosis, correction, verification boundary and assistant action log |
| `backend/test/pinterest-account-publication.integration.sql` | blob `5179ca814d7cbe84a45569d3ae8494de959ae43d`; commit `49ffed74ec6b16d2f875a99b0f300445d860592c` | Approved legacy fixture pin so the test reaches the migration 148 legacy-history fence |
| `backend/test/postgres-integration-runner-contract.test.js` | blob `818a136572644af87ec6b2cfb08dcba909df6430`; commit `2b2b14407cb7cfba68375d19aba298a015a4d2a8` | Node source-contract guard for approved fixture and guard order |
| `docs/PROJECT_STATE.md` | blob `e58dc4cd2961218c45349cd0ae82d12e206a084e`; commit `06d5ff881582f65cd9ed40e4bcfba742c60bea9f` | Chronological owner evidence, diagnosis and current verification status |
| `docs/USER_ACTIONS.md` | blob `e85bbb7435ef53a5dca9d25a89501dd466298ec5`; commit `4c1e7413b967dc7a8a47ab923c9d2afc7b32e7e5` | UA-034 updated to Node 47/47 gate followed by guarded PostgreSQL rerun |

Owner evidence: Node 46/46 passed before the latest contract assertion; fixture, migrations 010–156 and both inline assertions passed; SQL tests 1–37 passed; test 38 failed because its legacy fixture pin was pending and migration 148 returned `pin_not_approved` before evaluating unmapped history; tests 39–46 were not run; disposable DB cleanup passed. The SQL and Node corrections are test-only and NOT RUNTIME-VERIFIED. Expected next Node gate is 47/47. Overall SQL integration remains NOT PASSED. Assistant did not run local commands or access a database/credentials.

### 2026-11-17 — Owner Node preflight evidence

| Path | Blob SHA | Purpose |
|---|---|---|
| `docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md` | `8b9e129b13ed09badc831a237cc8285bcc2c8add` | Extended with owner-provided Node 47/47 result and explicit verification boundary |
| `docs/PROJECT_STATE.md` | `794dd2f0ee5594a7f7759ae714664f1c06dfe0b6` | Chronological project state updated with clean sync and Node 47/47 evidence |
| `docs/USER_ACTIONS.md` | `bc58ac921ef9c8de8d2c0ed23ea4ae654f72b983` | UA-034 updated: next step is guarded PostgreSQL rerun after pulling docs commit |

Evidence: owner reported clean synchronized `main` at `d266f57da57f8219e5e1f42616111b32ad76d748` and Node 47/47 PASS. SQL integration remains NOT PASSED; previous run stopped at SQL test 38/46. The latest fixture correction is not yet runtime-verified. Next gate is the guarded PostgreSQL runner after syncing these documentation commits.


### 2026-11-17 — PostgreSQL test 38 follow-up: primary publication fixture still pending

| Path | Blob SHA / commit | Purpose |
|---|---|---|
| docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md | blob e2b7cc83c0c6e7e6bb2c24635822ada022f11fa3; commit 144e5190ebfacc66258a1da0f6e44b8aaecdb9a9 | Added second owner-run transcript, primary-vs-legacy fixture diagnosis, exact correction, verification limits, assistant action log and no-write documentation-wrapper SyntaxError |
| backend/test/pinterest-account-publication.integration.sql | blob 5b1f9f98662c9f2903b4edb983bb3b34f0aa3b09; commit 2b9b6a266c37b22086678acb994c09ce56af5b82 | Primary multi-account v_pin fixture changed from pending to approved to satisfy migration 148 before first publication |
| backend/test/postgres-integration-runner-contract.test.js | blob 1ee73760a8bbeeaa42152b61f2139c371c8d677f; commit a1b5cbccf74c0a85dcf7c7d22de00d47e84fa3e2 | Existing Node contract test now asserts both primary and legacy fixture pins are approved and migration 148 guard order; no new test case |
| docs/PROJECT_STATE.md | blob 1430a804b9d79d548e332d811ae86da5611e300a; commit 48522385fecfcb71bfe0a942ce5738343bc24b25 | Chronological owner runtime evidence, source diagnosis, exact source changes, assistant actions and verification boundary |
| docs/USER_ACTIONS.md | blob 303f771c2f5f796111a245a20ce809bd85a216fe; commit fd7123792ab0c78783810fc357889fc29848699c | UA-034 updated with owner run, next synchronization, Node 47/47 preflight and guarded PostgreSQL runner instructions |

Owner evidence: synchronized clean main at ce3bcc98ec09d6acfff726b7bd71265c70832791; upgrade fixture, 147 migrations and both inline assertions passed; SQL tests 1–37 passed; test 38 failed at first publication because the primary v_pin fixture remained pending; tests 39–46 not run; disposable DB cleanup passed. The prior legacy-history fixture correction was correct but incomplete because it did not change the separate primary fixture. Assistant changed only test fixture and its existing Node contract; no production code or migration changed. New changes are NOT RUNTIME-VERIFIED. Expected Node suite remains 47 tests; prior 47/47 predates the strengthened assertion. SQL integration remains NOT PASSED. Next: owner pulls the full docs batch, reruns Node 47/47, then guarded PostgreSQL runner. Nine Bash concurrency scripts remain unverified.


### 2026-11-17 — Documentation authoring chronology completed

| Path | Blob SHA / commit | Purpose |
|---|---|---|
| docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md | blob 14c79d2280a31a1e4bedfb1a9622803f5e51a1f5; commit 4c9a45bf155b755fd53b8e2c2e33a793e9531e58 | Records both assistant-side JavaScript wrapper SyntaxErrors that occurred before GitHub writes, confirms no repository changes from failed attempts, and records successful retries |
| docs/PROJECT_STATE.md | blob e3be073dd8a5f88962343d84ab898dc2795ff292; commit 23bf8ba6c7195fa7d82fca9c5d1a6f8c82222531 | Adds explicit documentation-authoring chronology note |
| docs/USER_ACTIONS.md | blob 9eca21ec22b988f7d94da3bf977558c00bf8e9a5; commit 69b0fa7c3fa38e8b2efa757a20ecee05a8a1e96d | Adds assistant documentation note so the owner action record links to the full incident chronology |

These wrapper errors occurred before any GitHub write from their failed attempts; no source, test, documentation, ref or database state was changed by those attempts. Successful documentation updates are recorded above.


### 2026-11-17 — PostgreSQL test 38: migration 148 schedule-insert approval guard

| Path | Blob SHA / commit | Purpose |
|---|---|---|
| `backend/test/pinterest-account-publication.integration.sql` | blob `a447055478216e3f2cc7333dcf95af4bec2c2632`; commit `563648df9d1c9c24674dbac1bd01f9b532ff865f` | Changed nine schedule-bound pin fixtures from pending to approved to satisfy migration 148's existing BEFORE INSERT schedule guard |
| `backend/test/postgres-integration-runner-contract.test.js` | blob `61f20c281dd5448f295126ab42da3f9716d5d9fc`; commit `0fd17599f4598559872965f07d5b01d2fadb19e2` | Extended existing Node source-contract test for all nine fixtures and the migration-148 schedule trigger; no new test case |
| `docs/audits/2026-11-17-postgres-integration-test-38-pinterest-legacy-history-fixture.md` | blob `dbf503101a8d047df7041688173828e9dbffe77e`; commit `b2f4823ed1e194708ec4714d302e4d27c60d0903` | Full owner transcript, exact error, complete schedule-fixture inventory, corrections, verification boundary and assistant action chronology |
| `docs/PROJECT_STATE.md` | blob `a9b480d0dfd9158e4bb0241f554342b996efa388`; commit `810e6b4740d5da655a80421becf2dad3bb34bd61` | Chronological owner evidence, diagnosis, exact source changes and next verification gate |
| `docs/USER_ACTIONS.md` | blob `e285440b6d181672332b95710a3de7ad194bd17f`; commit `96cbddf581c254985ac6c40fb39c34a85a28fc46` | UA-034 updated with sync, fresh Node 47/47 requirement and guarded PostgreSQL rerun instructions |

Owner evidence: synchronized clean main at `2bc539c7ce8d8f801ef1149f51dc18c9cd67137e`; Node 47/47 passed before the newest contract extension; 147 migrations and both inline assertions passed; SQL tests 1–37 passed; test 38 failed when `v_inflight_pin` (pending) was used for a schedule; tests 39–46 were not run; disposable DB cleanup passed. Source inspection found nine pending schedule-bound fixtures. The nine SQL fixtures and existing Node contract were corrected without changing production code or migrations. New source changes are NOT RUNTIME-VERIFIED. Overall SQL integration remains NOT PASSED; nine Bash concurrency scripts remain unverified.


### 2026-11-17 — Development continuation and remaining SQL test source review

| Path | Purpose / evidence |
|---|---|
| `docs/audits/2026-11-17-development-continuation-sql-gate.md` | Current main/history reconciliation, exact blob SHAs, source-only review of the remaining eight SQL tests, Vercel status observation, action chronology and verification boundary |
| `docs/PROJECT_STATE.md` | Appended continuation record; confirms SQL integration is still not passed and records the next owner gate |
| `docs/USER_ACTIONS.md` | Added UA-035 with safe sync, Node 47/47 preflight, guarded PostgreSQL runner, stop conditions and secret handling |
| `docs/DOCUMENTATION_REGISTER.md` | Registered this continuation report and handoff |

Observed main HEAD: `5b82dc7bdf3912c75b15f309d8e16ea8c7799a30`. Latest source/test commit: `0fd17599f4598559872965f07d5b01d2fadb19e2`. Owner SQL evidence remains tests 1–37 PASS, test 38 FAIL, tests 39–46 NOT RUN, cleanup PASS. Latest fixture/contract changes remain NOT RUNTIME-VERIFIED. Targeted source inspection of the remaining eight tests found no additional defect sufficiently established for a safe code change. Vercel combined status reports `failure` / `build-rate-limit`; no deployment success is claimed. Assistant did not run local tests, CI, PowerShell, Bash, psql or PostgreSQL and did not access any database or credentials.


### 2026-11-17 — Prodamus CI regression coverage repair

| Path | Purpose / evidence |
|---|---|
| `docs/audits/2026-11-17-prodamus-ci-regression-coverage-repair.md` | Full chronology of Prodamus CI test coverage gap, workflow/test changes, assistant-authored regex defect and correction, Actions run status, missing log limitation and next verification gate |
| `docs/PROJECT_STATE.md` | Records Prodamus workflow/test changes and explicitly leaves CI runtime unverified |
| `docs/USER_ACTIONS.md` | UA-036: inspect latest rerun logs if still failing; retains separate PostgreSQL UA-035 |
| `.github/workflows/prodamus-checkout-tests.yml` | Push/PR filters and Node command now include ambiguous checkout and billing security contract tests |
| `backend/test/billing-security-contract.test.js` | Adds source-contract regression check for both path filters and complete workflow invocation; uses literal string assertions |

Commits: `f5594d0c401d90af49c6baf6f9e29af3710c8369`, `48ab7033ec661b798bf423f394ae281440c33784`, `4b2f315f00f16109f9616e033ce8636fccea3c3b`, `7e26add59e4d4bee36780713b1a973988249d613`, `75ad3fdd0e7988d4a56fe464341c475ca0edf079`. The regex issue in the initial source-contract test was assistant-authored and corrected in the last commit. Corrected Prodamus Actions run `44171126761` was re-queued; no PASS evidence yet. Job logs unavailable through the current API (404 BlobNotFound); exact run failure cause unknown. Vercel status on corrected HEAD SUCCESS. No runtime test command was executed locally and no real payment/database/external API action occurred.


Verification addendum: Prodamus Actions run `44171126761` rerun attempt 2 completed FAILURE; latest job ID `134350415751` returned no steps/log URL; log download returned 404 `BlobNotFound`. Root cause remains unknown and the Prodamus CI gate is not green. Vercel combined status for documentation HEAD `a201002b668d7a9c962979cbf43307526273c8de` is FAILURE / `build-rate-limit`. Owner must inspect the run UI and provide the failed job log; no blind rerun is recommended.


### 2026-11-18 — Prodamus webhook audit persistence guard

| Path | Blob SHA / purpose |
|---|---|
| `backend/billingWebhookAudit.js` | `0f965726eb37e85eccf518186748729e267d1701` — only suppress duplicate event_hash unique violations; propagate unrelated unique and DB errors |
| `backend/test/billing-webhook-audit.test.js` | `1e9b0e1c14ec814b17c5182bab1d02e568ee3e3d` — persistence idempotency and error-propagation regressions |
| `backend/test/billing-security-contract.test.js` | `cc692b0ac50fdf4645876fd9e2179667ea09067f` — source-contract checks for push/PR paths and invocation |
| `.github/workflows/prodamus-checkout-tests.yml` | `300a7d69d55c58610d63ee68beeff4d008e47c2b` — executes the webhook audit test and watches both changed paths for push and pull_request |
| `docs/audits/2026-11-18-prodamus-webhook-audit-persistence-guard.md` | Detailed root cause, implementation, tests, workflow wiring, assistant corrections, Actions result and verification boundary |

Commits: `9356582342a4f0563f7bfc97485acb7fe6c8c143`, `b4dc0adc24a76a2cb97cf7d39f8714d8ecf6eec8`, `fefeff45d176d84a7a612b6dffeb2373057f0b7e`, `92451866e9640271972f32b8741f634d3a6caf67`, `7f34f05b180bb2f7aac4da50cc04b912834741c5`, `7cc4a2230dcb52bff1cd3f81a38e5ef91ca33a96`, `86d252baaa5569d8d3ebacff599e73792ab5de87`, `b99e158f73c2aa34537f9402d2870ce9973f0c1c`. Latest Prodamus Actions run `44304664637` failed without logs/steps; runtime verification NOT VERIFIED. Vercel status on final HEAD is SUCCESS; deployment is not confirmed. No local tests or production/external operations performed.


### 2026-11-18 — Prodamus RUB webhook amount-field selection fix

| Path | Blob SHA / purpose |
|---|---|
| `backend/prodamus.js` | `c57ff05dcb6c28436c226d4d69f3891b86873ee2` — RUB payment validation now uses `sum`, not `currency_sum`; foreign-currency checks remain paired with explicit currency |
| `backend/test/prodamus-webhook.test.js` | `37374cbf496d4521cc088dfc32f30f62d75f2fb6` — regression coverage for conflicting amount fields, missing RUB sum and currency mismatch |
| `docs/audits/2026-11-18-prodamus-rub-webhook-amount-selection.md` | Detailed defect analysis, fix, test scope and runtime verification boundary |
| `docs/PROJECT_STATE.md` | Records the fix and preserves unverified runtime/SQL/CI gates |
| `docs/USER_ACTIONS.md` | UA-038: require Prodamus checkout workflow verification; no owner code-edit action |

Commits: `d35733a03c2370971d3b41ea603c52186f6e2143` (source), `2cb3bc60a52f23a96c5fdca7c3cc4e54dd7c5240` (regression test), `5637ec7331de75aed87c12101392212b65c1d279` (audit), `057e86c4016719e4686e50ae3ea5ba61d7c977c6` (project state), `342d4d83d957d09fff3c67d308c50b835d39fd9e` (owner actions). The regression was not executed locally in this session; CI outcome remains pending/unknown. No production database, payment, live webhook or deployment was used.


**Follow-up update (2026-11-18):** reviewed Prodamus HTTPS callback URL hardening and checkout preflight commits `8ee8bc5036ecabbbcb24341111b5f5b91ca56947`, `dab469b742abcfcabd217c810298440bfd849a63`, `86a2c3978cddb36f44d9eb148ca63cf671c7098d`, with regression/source-contract commits `e57a0ea93e4206ebe848eb23fd6923865e7da17b`, `cc6f81ad0d0077878eba8a359fb3721ab5c60812`, `9e93163b7a6cd9c0a69ea206f26d9709fcce4f6d`. Follow-up source blob for actual amount-field metadata: `db96f8afb6fdfa29f2a4aa39fa63fde9ece358c1` (commit `ce36d6ee38a3df4cc0fb450445bcf5ea02d3c0c8`). Audit addendum: `docs/audits/2026-11-18-prodamus-rub-webhook-amount-selection.md`. Runtime test remains NOT VERIFIED.


### 2026-11-18 — Prodamus per-request webhook URL HTTPS guard

| Path | Purpose / evidence |
|---|---|
| `docs/audits/2026-11-18-prodamus-webhook-url-https-guard.md` | Detailed HTTPS/credential validation change, preflight ordering, tests, commit chronology and runtime/CI verification boundary |
| `backend/prodamus.js` | `db96f8afb6fdfa29f2a4aa39fa63fde9ece358c1` — HTTPS callback URL validation and RUB amount-field metadata correction |
| `backend/billing.js` | `82f24c63c31f63cb8d0586bb5a0c798b1593dc73` — validate callback URL before subscription checkout reservation |
| `backend/creditsBilling.js` | `62cb1b27dbbedd1093d1062944f1b99a7154ce41` — validate callback URL before credit checkout reservation |
| `backend/test/prodamus-webhook.test.js` | `cda5c65104c626d28789573b46b2709a6bd5f97f` — HTTPS callback validation and RUB amount-field regression tests |
| `backend/test/prodamus-ambiguous-checkout.test.js` | `cdc64bf186ce2aa16c260225e2b1c0a0436cbe70` — both checkout handlers reject insecure config before writes/reservation |
| `backend/test/billing-security-contract.test.js` | `7183451d356680463d852cdc29fc99826a31acfa` — source-contract assertion for preflight ordering |

Commits for URL hardening/tests: `8ee8bc5036ecabbbcb24341111b5f5b91ca56947`, `dab469b742abcfcabd217c810298440bfd849a63`, `86a2c3978cddb36f44d9eb148ca63cf671c7098d`, `e57a0ea93e4206ebe848eb23fd6923865e7da17b`, `cc6f81ad0d0077878eba8a359fb3721ab5c60812`, `9e93163b7a6cd9c0a69ea206f26d9709fcce4f6d`. Detailed report records the runtime/CI boundary; tests remain NOT RUNTIME-VERIFIED.

**Latest observed Prodamus Actions run:** `44306870084` failed; job `134810593751` returned no steps/log URL. Exact failure cause unknown. Owner UA-036 updated. Related report: `docs/audits/2026-11-18-prodamus-rub-webhook-amount-selection.md`.


### 2026-11-18 — Prodamus per-request webhook URL HTTPS guard

| Path | Blob SHA / purpose |
|---|---|
| `backend/prodamus.js` | `db96f8afb6fdfa29f2a4aa39fa63fde9ece358c1` — validates per-request notification URLs as HTTPS without embedded credentials; includes RUB amount-field metadata correction |
| `backend/billing.js` | `82f24c63c31f63cb8d0586bb5a0c798b1593dc73` — preflights notification URL before subscription checkout idempotency reservation |
| `backend/creditsBilling.js` | `62cb1b27dbbedd1093d1062944f1b99a7154ce41` — preflights notification URL before credit checkout idempotency reservation |
| `backend/test/prodamus-webhook.test.js` | `cda5c65104c626d28789573b46b2709a6bd5f97f` — HTTPS, credentials, malformed URL and provider-payload regression coverage |
| `backend/test/billing-security-contract.test.js` | `7183451d356680463d852cdc29fc99826a31acfa` — asserts both checkout handlers validate before reserving idempotency |
| `backend/test/prodamus-ambiguous-checkout.test.js` | `cdc64bf186ce2aa16c260225e2b1c0a0436cbe70` — verifies invalid callback config creates no payment row or idempotency reservation |
| `docs/audits/2026-11-18-prodamus-webhook-url-https-guard.md` | Full root cause, source/test/workflow coverage, commits, Actions metadata and runtime verification boundary |

Commits: `8ee8bc5036ecabbbcb24341111b5f5b91ca56947`, `dab469b742abcfcabd217c810298440bfd849a63`, `86a2c3978cddb36f44d9eb148ca63cf671c7098d`, `e57a0ea93e4206ebe848eb23fd6923865e7da17b`, `cc6f81ad0d0077878eba8a359fb3721ab5c60812`, `9e93163b7a6cd9c0a69ea206f26d9709fcce4f6d`; separate RUB amount metadata correction: `ce36d6ee38a3df4cc0fb450445bcf5ea02d3c0c8`. The existing Prodamus checkout workflow already watches and runs these paths. Latest Prodamus Actions run `44306613409` failed with job runner_id 0 and no steps; tests NOT RUNTIME-VERIFIED, exact failure cause UNKNOWN. Vercel status was SUCCESS on intermediate source/test commit `cc6f81ad0d0077878eba8a359fb3721ab5c60812`; no deployment is confirmed. No production resource or external service was touched.


## Supplemental inventory — 2026-11-18 Prodamus API endpoint guard

| Path | Blob SHA | Category / review status |
|---|---|---|
| `docs/audits/2026-11-18-prodamus-api-endpoint-https-guard.md` | `2c5344813a129f4fcf737543d66a23f81323f828` | Detailed root cause, implementation, regression coverage, workflow wiring, commit chronology and runtime verification boundary |

Associated implementation references (outside the docs-only inventory scope):
- `backend/prodamus.js` — `0643401d0d116a1117a8c15c7309e78708130d66`.
- `backend/test/prodamus-endpoint-security.test.js` — `6f6a7c9b6584977e4da3ca00d0cda6e39a4abe62`.
- `.github/workflows/prodamus-checkout-tests.yml` — `18f380c92619f923454defa85092798954ccd245`.

Source commit: `ff78fe371b83c4b2b7bfeb21462618461aa2337c`; test correction commit: `210a8387770fc7c76e7ceba8b6631a387a662889`; workflow commit: `0db356d326fe2a1640291ff82f6596c7fe414b58`. The six-file Prodamus checkout test command is configured, but the new regression is NOT RUNTIME-VERIFIED. Vercel status on the latest code/test/workflow HEAD was PENDING at last check. No deployment or successful Actions run is confirmed.


### Prodamus endpoint CI source-contract follow-up — 2026-11-18

| Path | Blob SHA / purpose |
|---|---|
| `backend/test/billing-security-contract.test.js` | `0823cb96a2c1ec4ee00c55e8524432dbfa2316e3` — asserts endpoint-security test appears in both push/PR filters and exact six-file Node command |
| `docs/audits/2026-11-18-prodamus-api-endpoint-https-guard.md` | Follow-up section records the stale five-file contract expectation, correction, commit and latest Actions evidence |

Correction commit: `05bd81bbbb9775e2f671e8d730c9d5442fa8b9a8`. Latest Prodamus run `44307390644` failed before any inspectable step (job `134812379544`, runner_id 0, empty runner name, no steps); exact cause unknown and tests NOT RUNTIME-VERIFIED. Do not claim Node tests ran or failed.


**Status refresh (2026-11-18):** Vercel combined status for latest source/test commit `05bd81bbbb9775e2f671e8d730c9d5442fa8b9a8` is SUCCESS. This supersedes the PENDING observation above but is not proof of a production deployment. Prodamus Actions run `44307390644` remains a pre-runner failure with no inspectable steps/logs; whether the Node suite executed is UNKNOWN. Runtime tests remain NOT VERIFIED.


### Supplemental update — signed Prodamus redirect guard (2026-11-18)

- `backend/prodamus.js` latest blob: `e9290bc314ae1c20b15d8d9a6b91877a1ed73535` — Prodamus POST disables automatic redirects (`maxRedirects: 0`).
- `backend/test/prodamus-endpoint-security.test.js` latest blob: `1face096b814532e10a608fb4de8a53ec9b4b096` — includes the HTTP 307 redirect-forwarding regression.
- `docs/audits/2026-11-18-prodamus-api-endpoint-https-guard.md` latest blob: `5490c071317008fbebcdbd09e0de29ec2470a3f4` — includes the redirect guard chronology and verification boundary.

Source commit: `f89803b544a78ef15fc4d75220225d4f89edb53a`; test commit: `facc0c992b122106f72d7adc80e70a0f28b82fff`. The existing six-file workflow includes the updated test. Runtime verification remains NOT VERIFIED; Vercel was PENDING at last check and no Actions result for the latest commit was observed. No production deployment or payment operation is confirmed.


## Supplemental inventory — payment fulfillment lifecycle fence (2026-11-18)

| Path | Blob SHA | Purpose / verification status |
|---|---|---|
| `docs/audits/2026-11-18-payment-fulfillment-account-lifecycle-fence.md` | `5ff9e5fdc16bfc410c1e8325f2c5ffe617af706a` | Root cause, migration/test/runner changes, commits, CI evidence, safety boundary and remaining receipt-journal work |
| `db/migrations/157_payment_fulfillment_user_first_lifecycle_fence.sql` | `3ca8d1a8c21afecfe0d61131da7168bfe1dff1e8` | User-first lock order and active-account gate for credit/subscription fulfillment RPCs |
| `backend/test/payment-deletion-lifecycle-fence.integration.sql` | `5712883351ab84a914704578507bc8c12f910b4d` | Regression for canceled credit/subscription late success after deletion fence |
| `.github/workflows/atomic-payment-integration.yml` | `524317f02b88939780056831f1e75ed555a44b03` | Applies migration 157 and runs the new SQL test |
| `scripts/verify-integration.ps1` | `2a6a671649ececdfbe91cd6edfeb3cb641533589` | Guarded local disposable runner: 148 migrations / 47 SQL tests |

Additional chain references:
- `scripts/verify.sh`: `792e7de4b730f4540ef612892905be67edb2c10f`.
- `scripts/verify.ps1`: `2a34f9e50b60c17e98e42295801b0060acca397b`.
- `backend/test/db-migration-chain.test.js`: `7a36289cf8ad038873fcd05a984590b23be99767`.
- `backend/test/postgres-integration-runner-contract.test.js`: `1a97bd975a1629e62c82433e5c1f1ae9861861fa`.
- `backend/test/verify-script-migration-chain.test.js`: `7208d40d2b20fbc564103c36be58affe4c7a273d`.
- `backend/test/postgres-integration-sql-manifest.txt`: `e95890a97fe1da8cdbecd02f20cfab1fc57e2034`.

Migration commit: `2f7ef442872c4c16d501f2d19a5ba9f0601533da`; test fixture final commit: `63c02f2e7540e8f510e819c5728957c25e065931`. Source-level consistency checks confirmed 148 migration prefixes and 47 SQL manifest entries. The three Node preflight files have 50 top-level tests by static count. No Node or PostgreSQL runtime test was executed. Actions run `44308754607` failed before exposing steps/logs (job `134817075814`, logs 404); Vercel status on code/test HEAD is FAILURE target `build-rate-limit`. Runtime remains NOT VERIFIED. Do not treat this inventory update as a production-readiness sign-off.


## Supplemental inventory — Prodamus receipt journal and runner repair (2026-11-18)

| Path | Blob SHA | Category / verification status |
|---|---|---|
| `docs/audits/2026-11-18-prodamus-receipt-journal-regression-and-runner-repair.md` | `65f0cb45e610ddfe6d67b579c3239d1d55dde22e` | Current audit: receipt decision regression, test-double repair, migration 158 runner coverage and runtime boundary |
| `backend/test/prodamus-webhook.test.js` | `01d347e7b2adbc2df4571451de29e933ab354a71` | Receipt/decision RPC mock; invalid-amount and fail-closed handler regressions; NOT RUNTIME-VERIFIED |
| `backend/test/billing-security-contract.test.js` | `5b0b7aed84426fd71e39d0f9f99220981c16761a` | Guards terminal mismatch decision against pending-review overwrite |
| `backend/paymentProviderReceipts.js` | `af7d81560bb1b69ed0df79813fcc7c0e388aedee` | Unknown explicit currencies no longer inherit RUB amount |
| `backend/test/payment-provider-receipts.test.js` | `ca3d03d747b2c402a197b30bfb58782a50e13f49` | Receipt normalization, idempotency and unknown-currency regression |
| `scripts/verify-integration.ps1` | `be97f3c40a3f380fb31016fb9991e9fb713b9a9b` | Selects migrations 010–158 and requires 48 unique SQL tests; NOT RUNTIME-VERIFIED |
| `scripts/verify.ps1` | `1d526769c3fd2fc139fbb70e42ccc60578ae2036` | Windows replay failure summary aligned with migration 158 |
| `backend/test/verify-script-migration-chain.test.js` | `44c67e6c19a1bbe3d0a8a7d2c4505a1d95915448` | Linux/Windows replay contract aligned with 149 migrations |
| `.github/workflows/prodamus-checkout-tests.yml` | `8c83c851a49258b9c45f6827b3ce9decfb45984e` | Receipt helper/test watched on push and pull_request; command includes receipt unit test |

Relevant commits: `9f01a0e35432b931c57c15a329081857bde9e785`, `3926d6313322e21e9fd7fd672abc78ad1dc838b4`, `1152417abe6b126409e80e2fa7c15da8449ad84c`, `2773668fea8c9a4de4b435cb9017439db6d7fe76`, `461d07d441db487e391b5d583e8c1e9e8d898a6a`, `7f058e07bb1968eb4bcdc6c3f5c75e9f68dcddf2`, `48c3b2c0a56dd73412d0a39720ca853416c7b49f`, `3b82e1a3b87608aebca4a97e1782aadf4ee4d1a3`, `f194c08b44fe34ad137bafaba901be33af519601`.

Superseding counts: 149 active migrations (010–158), 48 SQL integration tests, 51 Node preflight tests. Runtime remains NOT VERIFIED. Vercel status on code/test HEAD `48c3b2c0a56dd73412d0a39720ca853416c7b49f` is FAILURE / `build-rate-limit`; no deployment is confirmed.


## Supplemental inventory — Prodamus webhook audit currency and migration 159 runner alignment (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| `docs/audits/2026-11-18-prodamus-webhook-audit-currency-and-migration159-runner-alignment.md` | Blob `2a90f3a98f9a2ff22057fc3b29b9884d26f71fd0` | Root cause, fixes, commits, CI evidence and runtime boundary |
| `backend/billingWebhookAudit.js` | `4f5c63d83459731e6c4ced9cf04ed9718fab883a` | Selects amount field according to explicit currency context |
| `backend/test/billing-webhook-audit.test.js` | `c8e1a488c2a5effeffd0447011d3b5eb42aaa60e` | Three regressions: absent currency, RUB, non-RUB |
| `scripts/verify-integration.ps1` | `01c21f798062cee20790019a26bd6d581585cc3c` | Requires 49 SQL tests and 150 migrations 010–159 |
| `backend/test/postgres-integration-sql-manifest.txt` | `730cd86a5b3a0ce259fe1e2fb991fe4460b0079a` | Adds receipt-bound fulfillment SQL regression as test 49 |
| `db/migrations/159_atomic_prodamus_receipt_entitlement_fulfillment.sql` | `29b2a8b7db98535f33b9eff72280f637e2f65480` | Atomic receipt-bound credit/subscription entitlement fulfillment |
| `backend/test/payment-provider-receipt-fulfillment.integration.sql` | `a9677076ff5cb27330125f3f911e7e918a61e7d6` | Receipt identity, idempotency, entitlement and decision integration assertions |

Relevant commits: `33b84fb7872c2739e1c2893f0917c1b398081c0b`, `40722066c0bcba996b6670299a14d490b6044d4d`, `28e36603c214412a432f1911f80859218587fc20`, `60c8f14bc7f1f1c2cf656f138edc60e58ac88e43`, `724ec0088c8f2b68920a0413486e4158b2d944f7`, `84544dd7a48b31f4b9b894ccba1f50b008b968d1`.

Current expected counts: 150 migrations (010–159), 49 SQL integration tests, 51 Node preflight tests. Runtime remains NOT VERIFIED. Actions failed before runner allocation on the latest observed attempts; no deployment is confirmed. See UA-042/UA-043 for owner runtime steps.


## Supplemental inventory — migration 159 terminal receipt identity regression (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| `db/migrations/159_atomic_prodamus_receipt_entitlement_fulfillment.sql` | `30519439d7423cbc84db1fbca2cc638b74c60723` | Revalidates receipt order/amount/currency before returning terminal credit/subscription decisions |
| `backend/test/payment-provider-receipt-fulfillment.integration.sql` | `6c2bb6c9504c0c0f8ab0e6c940c92e19888b1500` | Rejects cross-payment reuse of granted credit and subscription receipts; verifies no second entitlement |
| `backend/test/postgres-integration-sql-manifest.txt` | `730cd86a5b3a0ce259fe1e2fb991fe4460b0079a` | 49 unique SQL integration tests; duplicate manifest entry removed |
| `docs/audits/2026-11-18-prodamus-webhook-audit-currency-and-migration159-runner-alignment.md` | `2a90f3a98f9a2ff22057fc3b29b9884d26f71fd0` | Follow-up documents terminal receipt identity fence and SQL regression |

Commits: `21b5e3b2bb6edfaab09163f9fefe28bb1d101e25`, `960098479cb1598bf3152556ab427585f0a7ad19`, `3eb25129c89c49230bf2147f692c27884c112054`, `a6f10ab8ced8959a9bd008e782c6fd102de335df`. Runtime remains NOT VERIFIED; latest CI jobs failed before runner allocation. See UA-042 and UA-044.


## Supplemental inventory — payment/deletion receipt race concurrency (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | Created in commit `aee9af9d43796a3a83c3dde4ccbb5cc561535044` | Lock-order analysis, two-session test design, exact scope limits and runtime boundary |
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `005a431480d7ca7a9640d67689815f2aec53233e` | Two independent sessions; both payment-first and deletion-first outcomes; runtime NOT VERIFIED |
| `backend/test/run-disposable-concurrency-suite.sh` | `827a2cd063d64668102bdf36e97e4a73dffba0af` | Adds tenth concurrency test to unique disposable clone runner |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `ce734f544ffc0ec58c10f1dc4d4f4dd86a7238c9` | Requires ten guarded scripts and asserts both race outcomes; runtime NOT VERIFIED |
| `db/migrations/159_atomic_prodamus_receipt_entitlement_fulfillment.sql` | `30519439d7423cbc84db1fbca2cc638b74c60723` | Current receipt identity/lifecycle-fenced credit and subscription fulfillment; terminal receipt reuse guard |

Relevant commits: `19118c46429148b0b9c8e3fdb3a97b7d29dfa50f`, `2ef950263a9e22bc684f640c7beb4ace0f082aba`, `b590373f687dadc5cb39ddb33c9b99805304b1e1`, `4cfb2be7126110116c9da714722aa0781bd137a4`, `09b12d15d78cb07bab3d3ca95682f88488aed215`, report commit `aee9af9d43796a3a83c3dde4ccbb5cc561535044`.

The atomic-payment workflow already syntax-checks all `*-concurrency.sh` files, runs the concurrency safety contract, and invokes the suite against a unique disposable database clone. Static re-fetch confirmed wiring; Bash syntax, Node contract, PostgreSQL concurrency, migration replay and all SQL tests remain NOT VERIFIED. The new test models the user-row lifecycle fence with an `account_status` update; it does not call the full account-deletion queue RPC/worker and does not yet test subscription fulfillment. See UA-045. No production or external payment resource was accessed.


## Supplemental inventory — migration 160 and payment/deletion race verification (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| `db/migrations/160_prodamus_receipt_local_payment_binding_guard.sql` | `7005ec7ce7a802312bb1376284892309a67fa226` | Binds terminal receipt decisions to local payment kind/id/user; duplicate mismatch callback idempotency |
| `backend/test/payment-provider-receipt-fulfillment.integration.sql` | `f7fdc7a05bba1bc45f2b4f78652a7365422b4778` | Migration 159/160 receipt, terminal mismatch, duplicate retry and subscription lifecycle assertions |
| `scripts/verify-integration.ps1` | `a1af92050d64db66f5081c1425e49247ef074173` | Guarded local runner requires 151 migrations 010–160 and 49 SQL tests; reports ten Bash concurrency scripts |
| `backend/test/postgres-integration-runner-contract.test.js` | `0f4f79af08145f19f64c76541be3de5fd5b88198` | Asserts Windows runner migration/SQL counts and diagnostics |
| `backend/test/run-disposable-concurrency-suite.sh` | `827a2cd063d64668102bdf36e97e4a73dffba0af` | Runs ten unique concurrency scripts against a disposable database clone |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `ab84f345305ee793a74e30cb4ad9ff871b62e69c` | Asserts ten unique scripts, disposable guard and both receipt/deletion lock orders |
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `0e2da4a83e2b0bda1d9f729868fca3fba04819c5` | Two-session payment-first/deletion-first race; credits path only |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `09f2e9932bfb48ef112dbd59dbd53ac7709ecd12` | Updated with migration 160, runner deduplication, exact scope limits and CI evidence |

Current expected counts: 151 migrations (010–160), 49 SQL integration tests, 10 unique Bash concurrency scripts, 51 Node migration preflight tests. Runtime remains NOT VERIFIED. Latest Actions attempts failed before runner allocation. See UA-046.

## Supplemental inventory — migration 160 and current receipt fulfillment gates (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| db/migrations/160_prodamus_receipt_local_payment_binding_guard.sql | 7005ec7ce7a802312bb1376284892309a67fa226 | Binds terminal receipt decisions to local payment kind/ID/user; duplicate mismatch is idempotent |
| backend/test/payment-provider-receipt-fulfillment.integration.sql | f7fdc7a05bba1bc45f2b4f78652a7365422b4778 | Cross-payment reuse and repeated rejected-mismatch regression; NOT RUNTIME-VERIFIED |
| .github/workflows/atomic-payment-integration.yml | 11de973ebc95fba682b53b61ac787dc1a5ab1ca1 | Applies migration 160 and runs 49 ordered SQL tests plus isolated concurrency suite |
| scripts/verify.sh | 19420342cd79d952a9fff1890896bd3fd3d3412e | Linux replay includes migrations 010–160 (151) |
| scripts/verify.ps1 | d40d007c8aaf2ff9c51c97aa898bab28b3bc2e32 | Windows replay includes migrations 010–160 (151) |
| scripts/verify-integration.ps1 | a1af92050d64db66f5081c1425e49247ef074173 | Guarded local disposable replay: 151 migrations, 49 SQL tests; Bash concurrency explicitly separate |
| backend/test/db-migration-chain.test.js | 2e8fb064dc90e75e76bcece275781363f62f8883 | Canonical migration sequence includes 160 |
| backend/test/verify-script-migration-chain.test.js | aa880e809d1555c00bb0d96355868f3fd4b78744 | Linux/Windows replay contract includes 151 migrations |
| backend/test/postgres-integration-runner-contract.test.js | bd2f6066eb6ca3f920d6f48f44facac25ae65cb4 | CI workflow/manifest/runner contract for 151 migrations and 49 SQL tests |
| backend/test/payment-deletion-receipt-race-concurrency.sh | 0e2da4a83e2b0bda1d9f729868fca3fba04819c5 | Two-session credit/deletion race in both lock orders; NOT RUNTIME-VERIFIED |
| backend/test/run-disposable-concurrency-suite.sh | 827a2cd063d64668102bdf36e97e4a73dffba0af | Runs 10 scripts against a unique disposable database clone |
| backend/test/postgres-concurrency-safety-contract.test.js | ab84f345305ee793a74e30cb4ad9ff871b62e69c | Guards all 10 scripts and asserts the race outcomes |
| docs/audits/2026-11-18-prodamus-webhook-audit-currency-and-migration159-runner-alignment.md | b7fe0dfb41f645b0a0ba25149fcc89859d108593 | Includes migration160 follow-up, counts and runtime boundary |

Relevant migration160 commits: 3e3706eb06819967c1b85079b861d28084e538f8, d17914fcf4e2a357de2b0b62c486baaeeeaacd9e, 24eccab7d451586b9ae0a6c05a4b3f722ba3ab6f, 973bcc582cd60e14537a6c9cfdee5b677cd795e0, 1b4a2b59f137eb1fe13749d3c54d6ed27f6734a2, 551fc64a2c0b9681db0469176ba4040fbe61bdb5, e79e7bc8d7d5ce64a55d738d2db9a392453fbded, 013b976de62e12cf9ab4f7ee0539927c86842fc5, 09336c3f6eaedbf466e25a845259af97c65e3c2b, 4e4de323841516093cffec1ae32a74b6b6d30d73.

Current counts: 151 migrations (010–160), 49 SQL integration tests, 51 Node preflight tests, 10 disposable concurrency scripts. Runtime NOT VERIFIED. Vercel status on source head 1e85641290ba3c360856aad734d858a3150aed13 is failure / build-rate-limit; no deployment or Actions PASS is confirmed.


## Supplemental inventory — full deletion RPC and subscription race coverage (2026-11-18)

| Path | Blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `005a431480d7ca7a9640d67689815f2aec53233e` | Four two-session races call the actual deletion acceptance RPC and exercise credit/subscription fulfillment in both lock orders |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `ce734f544ffc0ec58c10f1dc4d4f4dd86a7238c9` | Static contract requires deletion RPC, both receipt-bound fulfillment RPCs and both lock orders |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `09f2e9932bfb48ef112dbd59dbd53ac7709ecd12` | Follow-up supersedes earlier direct-status-update/credits-only scope |

Commits: `b5a0272430221c389fd5457d2f7874a420051a5e`, `8377f016f8070377f727113a34907be8f2999b33`. Runtime remains NOT VERIFIED; the test must run only in the isolated disposable CI clone. See UA-045/UA-046.


## Supplemental inventory — corrected deletion/payment race harness (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `afc49ebe635d765bccec8af249f19f1ae6b1e504` | Four two-session cases use the real three-argument deletion RPC, receipt-bound credit/subscription RPCs, immutable event assertion, and safe disposable-clone cleanup; NOT RUNTIME-VERIFIED |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `9250e28e4a891d8744a0d56a0c8422f03a4ea012` | Requires both token-version-bound deletion calls, event assertion, child/temp cleanup and absence of destructive request deletion |
| `db/migrations/130_account_deletion_durable_queue.sql` | `1dcf7844444b4a70be1be49946d5a4c4265ce40f` | Source contract: `request_account_deletion(uuid,text,bigint)`; deletion events append-only and job/request FK RESTRICT |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `0985e2571d2ef5e612151e11ddb5184c2f7acd68` | Documents RPC arity mismatch, unsafe swallowed cleanup, fixes and runtime boundary |

Commits: `f7b984347b474da06c33bea4b04e8e11748eeedd`, `b6b33ed8dcfffabedf9628136b03b56dc391e2dc`, `cbd03998f08576119af5aac29d55acb58bc8bb42`, audit `2e0f3e3dc98fcd36c0cfd68db1b9de9960e1cbac`, owner action `0a9c4f4ba8f1e442fc82c25ffdf9e2aec6bf1fd2`. Runtime remains NOT VERIFIED; only source-level inspection was performed. The test intentionally retains append-only fixtures inside the disposable clone, which must be dropped by the outer suite. See UA-047.


## Current correction — independent deletion/payment lock waiters and token fence (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `308214f70ca518016aa6d39b33ce0e2ee466e081` | Real three-argument deletion RPC; both payment types; deletion-first verifies two independent simultaneous lock waiters; exact token version 0→1; safe disposable clone cleanup; NOT RUNTIME-VERIFIED |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `12721cfaad66b32eddb68c023d4c426dff4db4a2` | Static contract checks both RPC calls, exact token fence, both lock waiters, event and cleanup assertions |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `905799b006802acd7e19c875467e15ec6ad30786` | Documents arity/cleanup defects and final concurrency strengthening |
| `docs/USER_ACTIONS.md` | `4be037b489f37d455ac4bc21ce87dab410914769` | UA-047 latest owner runtime instructions |

Runtime remains NOT VERIFIED; no Bash, Node, PostgreSQL or CI execution is claimed. Relevant refinements: `38206948e01833f097602918583f629c9079ab30`, `95cacfef0f5d931c686b20a63afe2882247b0da3`, `c14cb39e8cc25f7c98ab6d3beb61641589b3e3bd`, `8a5653a13923b3756b709eac369aa04cc18aa65b`, `5cd54ee6ef54b7c17ce5ab016528c7a5ab54bee3`, `f7b984347b474da06c33bea4b04e8e11748eeedd`, `b6b33ed8dcfffabedf9628136b03b56dc391e2dc`, `cbd03998f08576119af5aac29d55acb58bc8bb42`, `6c179b59c184eacad597214813ffa06dd40ef6ed`, `be4c6252905779eb07df0d9f7fd18a8a76588007`.


## Supplemental inventory — final payment/deletion race contract (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `308214f70ca518016aa6d39b33ce0e2ee466e081` | Token-version-bound deletion RPC in both orders; both payment RPCs; independent credit/subscription lock waiters; immutable acceptance event |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `12721cfaad66b32eddb68c023d4c426dff4db4a2` | Requires both three-argument deletion calls, exact token version 1, event assertion, both lock waiters and no destructive request deletion |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `502235615aadaf1f0e345a0ac5e01ccfac48657a` | Final follow-up on token version and independent payment waiters |

Commits: `95cacfef0f5d931c686b20a63afe2882247b0da3`, `c14cb39e8cc25f7c98ab6d3beb61641589b3e3bd`. Static checks only; runtime remains NOT VERIFIED. See UA-048.


## Latest deletion queue race assertions (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `805a076a23e40e0b7263c5a45bb88035d7c4603b` | Real deletion RPC; credits/subscription both lock orders; independent waiters; exact token version, immutable acceptance event and one pending preflight job in both outcomes; NOT RUNTIME-VERIFIED |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `e315d6cb694465e3ea116c2cf828ef13d8d1f268` | Static guard for two RPC calls, two independent waiters, durable event/job and entitlement outcomes |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `af7c20792eda12fd547b934a93b0479a976505c8` | Latest job/event assertion follow-up |
| `docs/USER_ACTIONS.md` | `e25af37aabc1a0f1af208c6f1c43528d2d451d3d` | UA-048 addendum with latest runtime gate |

Commits: `ccae989aeb7cbcd4425f16a6896667c9495787ee`, `e602d42894db555c6b97ed244bf9834b86bf3303`, audit `dcc90c97137dc611649f8ee4d1400860586ef74b`, owner action `916c868b82f4ef39cbf2f080347b0213e67293ac`. Static source review only; Bash/Node/PostgreSQL/CI remain NOT VERIFIED.


## Supplemental inventory — durable deletion preflight enqueue assertion (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `805a076a23e40e0b7263c5a45bb88035d7c4603b` | Verifies one pending preflight job after both lock orders; includes independent credit/subscription waiters |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `e315d6cb694465e3ea116c2cf828ef13d8d1f268` | Requires account_deletion_jobs/preflight assertion and both payment-kind lock outcomes |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `619402188b5bd00dea0a0c31e755fb5f154170e4` | Documents durable queue assertion and latest pre-runner CI evidence |

Regression commit: `e602d42894db555c6b97ed244bf9834b86bf3303`. Runtime remains NOT VERIFIED. See UA-049.


## Current final race harness — four isolated cases (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `6f1c08950a4a449f5c041aebdf65ca257bd29b4e` | Four independent cases: credit/subscription × payment-first/deletion-first; real deletion RPC; per-case token/event/preflight-job and entitlement assertions; NOT RUNTIME-VERIFIED |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `91e53359eee7257279e45a6ede7f6d74f86a3ef8` | Requires four case functions, four token-bound deletion RPC calls, durable queue/event and cleanup assertions |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `63a74e23ac2f2267b5242ff9db8fbc7800dbb19f` | Records final four-case refactor and runtime boundary |
| `docs/USER_ACTIONS.md` | `27d17ae29c9fe4e6a5282a69c3b018e4fdcea734` | UA-050 owner runtime action |

Refactor commits: `a816f858e302e1d2506e283f3a1d34feacaed77c`, `641338e380fb13ce81eef0f8174d7e08f134e5ca`; audit `28d0811144af18af639de8afba2825de96950707`; owner action `d415325560b0bd4de5b3d4cdd36215b64de806fa`. Static review only; Bash, Node, PostgreSQL and CI remain NOT VERIFIED.


## Supplemental inventory — four isolated payment/deletion races (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `6f1c08950a4a449f5c041aebdf65ca257bd29b4e` | Four independent credit/subscription × payment-first/deletion-first cases; real deletion RPC, token fence, immutable event and pending preflight job |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `91e53359eee7257279e45a6ede7f6d74f86a3ef8` | Requires four cases, four token-version-bound deletion RPC calls and entitlement/queue assertions |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `355f09b2374eb773962817ed1860c12435a3cfc5` | Documents four isolated cases and current pre-runner CI failure |

Commit: `641338e380fb13ce81eef0f8174d7e08f134e5ca`. Runtime remains NOT VERIFIED. See UA-050.


## Supplemental inventory — four isolated payment/deletion race cases (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/test/payment-deletion-receipt-race-concurrency.sh` | `6f1c08950a4a449f5c041aebdf65ca257bd29b4e` | Four isolated credit/subscription × payment-first/deletion-first cases; real three-argument deletion RPC; token-version, immutable event and pending preflight job assertions; NOT RUNTIME-VERIFIED |
| `backend/test/postgres-concurrency-safety-contract.test.js` | `91e53359eee7257279e45a6ede7f6d74f86a3ef8` | Requires all four named cases, exact RPC call count, balance/ledger/tariff/period/decision assertions and safe disposable-clone cleanup |
| `docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md` | `355f09b2374eb773962817ed1860c12435a3cfc5` | Final follow-up describing the four independent race cases and runtime boundary |
| `docs/PROJECT_STATE.md` | `00dc0c9b50475961feb2fbfd8bb64f6d41ae1ebb` | Current operational summary of the four-case harness |
| `docs/USER_ACTIONS.md` | `a3e5af7ea584ab288b33e444e9cac4a4f0caea0e` | UA-050 refreshed with current script/contract/audit references |

Implementation commits: `a816f858e302e1d2506e283f3a1d34feacaed77c`, `641338e380fb13ce81eef0f8174d7e08f134e5ca`. Documentation commits: see current main history. Static checks only; Bash, Node, PostgreSQL and CI remain NOT VERIFIED. The test intentionally retains append-only fixtures in the unique disposable clone; only the outer runner may drop that clone.


## Supplemental inventory — Node preflight count 52 (2026-11-18)

| Path | Current count | Purpose |
|---|---:|---|
| `backend/test/postgres-integration-runner-contract.test.js` | 33 | CI/manifest/Windows runner contract |
| `backend/test/db-migration-chain.test.js` | 2 | Canonical migration sequence |
| `backend/test/verify-script-migration-chain.test.js` | 17 | Linux/Windows replay script contract |

Current Node preflight total: **52 tests** (supersedes prior 51). Other acceptance counts: 151 migrations 010–160, 49 SQL tests, 10 unique concurrency scripts. Runtime NOT VERIFIED. Count correction report blob `355f09b2374eb773962817ed1860c12435a3cfc5`; owner action UA-051.


## Work-period closeout — 2026-11-18

| Artifact | Current blob / state |
|---|---|
| docs/PROJECT_STATE.md | 3ea7eabde4e779e1ff3cbd0becbad360f0c674c1 |
| docs/USER_ACTIONS.md | 27d17ae29c9fe4e6a5282a69c3b018e4fdcea734 |
| docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md | 355f09b2374eb773962817ed1860c12435a3cfc5 |
| Race harness / contract | 6f1c08950a4a449f5c041aebdf65ca257bd29b4e / 91e53359eee7257279e45a6ede7f6d74f86a3ef8 |
| Current code release gates | 151 migrations, 49 SQL tests, 52 Node preflight tests, 10 concurrency scripts; runtime NOT VERIFIED |

Main HEAD at the start of this closeout: 4d215a56a0890d08ae5052cc640305f2cb52c904. Current combined status: Vercel failure / build-rate-limit. Latest atomic Actions run 44315808409 failed before runner allocation; no test steps ran. No production data or external billing services were accessed.


## Final synchronization record — 2026-11-18

| Artifact | Blob SHA / status |
|---|---|
| docs/PROJECT_STATE.md | 51be3cbc7c46d80d171ba694b32f14e088bbac66 |
| docs/USER_ACTIONS.md | 27d17ae29c9fe4e6a5282a69c3b018e4fdcea734 (UA-051: 52-test preflight) |
| docs/audits/2026-11-18-payment-deletion-receipt-race-concurrency.md | 355f09b2374eb773962817ed1860c12435a3cfc5 |
| Main HEAD checked before this final docs commit | 08d97687ba617e4a209d0fab94f4b0e06f1481ac |
| Current mainline release gates | 151 migrations, 49 SQL tests, 52 Node preflight tests, 10 concurrency scripts; runtime NOT VERIFIED |

Vercel remains failure / build-rate-limit. Latest observed atomic Actions run failed before runner allocation; no test steps ran. PR #91 is draft/diverged (13 ahead, 381 behind) and was not merged.


## Migration 161 — atomic-only Prodamus grant decisions (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `db/migrations/161_restrict_granted_decisions_to_atomic_fulfillment.sql` | `1565937b13a668af8f894a6e3ee5a8d471c384b4` | Restricts service_role decision RPC to non-grant outcomes; private grant helper validates receipt and committed local entitlement; NOT RUNTIME-VERIFIED |
| `backend/test/payment-provider-receipt-fulfillment.integration.sql` | `00fbe5af225daa0c9c81429a608b8e8240f2b5af` | Adds direct-grant denial, service_role/authenticated privilege and private helper regression assertions |
| `backend/test/db-migration-chain.test.js` | `d2957ada44467ce1aecdef9147140ac4ab48aa4f` | Requires contiguous canonical migrations 010–161 |
| `scripts/verify.sh` | `5f3d64a9e772d2246276dc83a619d23ea6ee9d68` | Linux replay expects 152 migrations 010–161 |
| `scripts/verify.ps1` | `e8933c8a747f88df55bac7d26fe7905028c14a4e` | Windows migrations-only replay expects 152 migrations 010–161 |
| `scripts/verify-integration.ps1` | `d7bc53a65409ea5e2dbc9a4b658768616f52ce8a` | Windows SQL runner expects 152 migrations 010–161 and 49 tests |
| `backend/test/verify-script-migration-chain.test.js` | `3b7e75e070204262895cae42e36af38b83cca36c` | Static contract requires 010–161/152-file Linux and Windows runner range |
| `backend/test/postgres-integration-runner-contract.test.js` | `3195cc594e97e03a34bb1303a2e275e199da6dfa` | CI workflow/Windows runner contract requires all 152 migration prefixes |
| `.github/workflows/atomic-payment-integration.yml` | `9b407f46e4c7188623128738cdebb9fdcbb46b5f` | Applies migration 161 after migration 160 before SQL integration tests |
| `docs/audits/2026-11-18-migration161-grant-guard-and-runner-alignment.md` | Created in audit commit (see main history) | Finding, fixes, exact source blobs and verification boundary |
| `docs/USER_ACTIONS.md` | Updated with UA-052 | Owner runtime instructions for all 152 migrations and 49 SQL tests |

Relevant implementation commits: migration 161 `520bd43630ad81f052b8d1a53e517d1c7fe010ef`; chain test `541b0cae9ea7ac284305cc9cec62c7ff33a80127`; Linux runner `1c3cf89b827427945ecb62ca265188af509885ca`; Windows runner `c51ba5d931b59d02fd2d3d7c18294979bc271dd0`; migration contract `1f623607e7b02fe3c68bcecd24c7e6bf175aa414`; integration contract `25d3dc99b71b026131431fa74b6bfa83f27bd0e3`; SQL regression `31882a973dd72d7ed3cedb8bf3f2d45c9b495a2f`; Node regression `417cec592382f88b8aaf1f05bb1a36ed2c501b54`. Expected totals now 152 migrations, 49 SQL tests, 52 Node preflight tests and 10 concurrency scripts. Static-only; runtime NOT VERIFIED.


## Account-deletion preflight pagination hardening (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `446961d5b9a75c1007d07e76cefef4a548b943b8` | Orders every PostgREST identifier page by unique `id ASC` before applying range offsets |
| `backend/test/account-deletion-worker.test.js` | `5882650d115a31b5b6d472db183d6771e142947e` | Requires ordered subscription, project and board pagination; NOT RUNTIME-VERIFIED |
| `docs/audits/2026-11-18-account-deletion-preflight-stable-pagination.md` | Created in audit commit (see main history) | Root cause, impact, source changes and verification boundary |
| `docs/USER_ACTIONS.md` | Updated with UA-053 | Owner command to execute the worker regression test |

Commits: worker `0e56a02de7839d61733c7e7389fcc7214a510361`; initial test `f9754ccb434852a2a2d474b353fdf9a4eacacf07`; explicit subscription pagination assertion `36e2bec803c12aad0765116f7af266741e270587`. Static review only; Node test runtime NOT VERIFIED. The account deletion worker remains disabled behind its explicit rollout gate.


## Prodamus receipt-path hardening follow-up (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `db/migrations/161_restrict_granted_decisions_to_atomic_fulfillment.sql` | `039b778b89f8d592eda92a7f199176030a1eeb49` | Explicit NULL local amount rejection in both credits and subscription grant helper branches |
| `backend/test/postgres-integration-runner-contract.test.js` | `252ab03a5146605a28cb01f465c17d7bf8947f97` | Requires exactly two NULL amount guards and receipt evidence checks; Node runtime NOT VERIFIED |
| `docs/audits/2026-11-18-prodamus-receipt-webhook-static-review.md` | `6e5db72d16a308ace06e4fa9422192e4bb18da69` | Initial webhook/receipt static review plus follow-up finding, fix and verification boundary |
| `docs/PROJECT_STATE.md` | `67231f00e81156aa3fffe907e2f40ae20aa60ed7` | Records symmetric guard correction and release status |
| `docs/USER_ACTIONS.md` | `1a5e2caa4c31f6a00b52c25710e65743564234d8` | UA-054 owner runtime acceptance steps |

Commits: migration `2d3a478d17e4c17995cd2ba407f31b93224a906f`; regression `4c02b2afcd2240f08bb9903e5b9afb3cd7442f27`; audit `e41c98fb9b15a250b514659b5a674d462fdbaaeb`; state `ec9eef8bbe37e04db0449d5a45df4dd79a69902f`; owner action `5d6667897539ebefd916d620f52f1d82c2f6e330`. Source/static inspection only; Node, PostgreSQL, SQL integration and CI runtime remain NOT VERIFIED.


### Migration 161 follow-up — exact amount/currency and binding guards (2026-11-18)

| Path | Latest blob SHA | Added evidence |
|---|---|---|
| `db/migrations/161_restrict_granted_decisions_to_atomic_fulfillment.sql` | `039b778b89f8d592eda92a7f199176030a1eeb49` | Private helper validates receipt/payment kind, provider order, decision binding, local amount presence, amount tolerance 0.01 and normalized currency for both credit and subscription rows |
| `backend/test/payment-provider-receipts.integration.sql` | `8007fbfc84ade10d7dbe1b6fc4cdda3b5a7e872d` | Asserts authenticated cannot execute private helper or non-grant decision RPC; direct grant transition rejected |
| `backend/test/postgres-integration-runner-contract.test.js` | `252ab03a5146605a28cb01f465c17d7bf8947f97` | Requires two local-amount guards and exact amount/currency/identity checks in migration 161 |
| `docs/audits/2026-11-18-migration161-grant-guard-and-runner-alignment.md` | Updated with follow-up | Records the follow-up commits and latest runtime boundary |
| `docs/USER_ACTIONS.md` | Updated UA-052 addendum | Latest migration/test blobs and owner runtime gate |

Follow-up commits: `6360f302eb5ef6a93c8c624523f1d5ea07eef852`, `48495387d933fc93000ce0cbce9a5abca0aeb850`, `bcc9e1fe68ee715dd8a244e06f95aedd0e7de1e4`. Static source review only; PostgreSQL/Node/CI runtime remains NOT VERIFIED.


## Final source-blob reconciliation after migration 161 follow-ups (2026-11-18)

The following entries supersede older blob references in earlier historical sections:

| Path | Current main blob SHA |
|---|---|
| `db/migrations/161_restrict_granted_decisions_to_atomic_fulfillment.sql` | `039b778b89f8d592eda92a7f199176030a1eeb49` |
| `backend/test/payment-provider-receipts.integration.sql` | `8007fbfc84ade10d7dbe1b6fc4cdda3b5a7e872d` |
| `backend/test/payment-provider-receipt-fulfillment.integration.sql` | `00fbe5af225daa0c9c81429a608b8e8240f2b5af` |
| `backend/test/postgres-integration-runner-contract.test.js` | `252ab03a5146605a28cb01f465c17d7bf8947f97` |
| `backend/test/verify-script-migration-chain.test.js` | `4c75d22eba457d1d0a6ce6495552473cc68a2c15` |
| `scripts/verify-integration.ps1` | `696260b5a0e1c45721984b78f05aee68827e2fdc` |
| `scripts/verify.ps1` | `e8933c8a747f88df55bac7d26fe7905028c14a4e` |
| `scripts/verify.sh` | `5f3d64a9e772d2246276dc83a619d23ea6ee9d68` |
| `.github/workflows/atomic-payment-integration.yml` | `9b407f46e4c7188623128738cdebb9fdcbb46b5f` |
| `backend/accountDeletionWorker.js` | `446961d5b9a75c1007d07e76cefef4a548b943b8` |
| `backend/test/account-deletion-worker.test.js` | `5882650d115a31b5b6d472db183d6771e142947e` |
| `docs/audits/2026-11-18-migration161-grant-guard-and-runner-alignment.md` | `a17651c2bef2d3f0f55c6da7ab4a087e9ddff531` |
| `docs/audits/2026-11-18-account-deletion-preflight-stable-pagination.md` | `271c62509e720c8e95e0c84bae5e839ee9ebafac` |
| `docs/audits/2026-11-18-prodamus-receipt-webhook-static-review.md` | `6e5db72d16a308ace06e4fa9422192e4bb18da69` |

Current inventory rechecked from the GitHub tree and manifests: 152 contiguous migrations 010–161; 49 unique SQL manifest entries, all referenced by the atomic workflow; 52 Node preflight tests; 10 concurrency scripts. Runtime remains NOT VERIFIED.


## Latest platform status — 2026-11-18

- Latest atomic Actions run `44318275401`, job `134850094393`: failure summary; no job steps returned, so no runtime test result is evidenced.
- Latest persisted-boards run `44318275331`: failure summary; no runtime result inferred.
- Vercel combined status on the then-current main HEAD: `pending`; supersedes older build-rate-limit status for earlier commits. Pending is not a successful deployment.
- Source inventory unchanged: 152 migrations 010–161, 49 SQL tests, 52 Node preflight tests, 10 concurrency scripts. Runtime remains NOT VERIFIED.


## Admin statistics pagination determinism and deletion manifest fail-closed guard (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/admin.js` | `87bcb9d9d540a1ec4a0700d01f0f94f04a916faf` | Orders paged `users` and `credit_transactions` by unique `id ASC` before offsets |
| `backend/test/admin-stats-pagination.test.js` | `7788913a7fa20eab951956661ac3d0b0d496866e` | Verifies deterministic order across six page requests (three pages per table); runtime NOT VERIFIED |
| `docs/audits/2026-11-18-admin-statistics-pagination-determinism.md` | Audit commit `d7a79b5ba87e7ff083d06b53d8e81269ec822237` | Root cause, fix, regression design and runtime boundary |
| `backend/accountDeletionWorker.js` | `d01f59307612b700e9873017da32d5c93025c60a` | Rejects non-array initial and final Storage-manifest RPC responses |
| `backend/test/account-deletion-worker.test.js` | `5882650d115a31b5b6d472db183d6771e142947e` | Covers malformed initial and remaining manifest responses; runtime NOT VERIFIED |

Commits: admin fix `ffdb871971c7e6702737e8c3bfc8828bd75696c9`; admin regression `9779a201658a92b0b6b6f9a7b33c3035220768a4`; deletion fail-closed fix `031da170684d9ff5d5b2add436d9b9bcd18e2460`. Node runtime and production readiness remain NOT VERIFIED.


### Latest account-deletion inventory source/test blobs (2026-11-18)

- `backend/accountDeletionWorker.js`: `1df861ccc0f05cc8b787f51c5e111bc07d3660cb` — rejects null/non-array paginated inventory page and malformed Storage-manifest RPC results.
- `backend/test/account-deletion-worker.test.js`: `292c619f9717f862589aecadfa9f9855662b7f9b` — covers null inventory page and malformed initial/final Storage-manifest responses; runtime NOT VERIFIED.
- Fix commits: `031da170684d9ff5d5b2add436d9b9bcd18e2460`, `04bb175803eb2524834785d0599e4d37a77ed2e3`; regression commits `136c8d77706984f9c812986181b3be97d6308d3f`, `185d1d8015ee629dbd95a7da0a10de2db835241e`.


## Latest deletion-worker fail-closed reconciliation (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `1df861ccc0f05cc8b787f51c5e111bc07d3660cb` | Rejects non-array paginated inventory pages and both malformed Storage-manifest responses; retry instead of treating null as empty |
| `backend/test/account-deletion-worker.test.js` | `292c619f9717f862589aecadfa9f9855662b7f9b` | Covers null inventory page, null initial manifest and null remaining-manifest response; runtime NOT VERIFIED |
| `docs/audits/2026-11-18-account-deletion-preflight-stable-pagination.md` | `d0c94414069590d462a956c701d98c935654f217` | Addendum records the null-to-empty root cause, fail-closed correction and regression evidence |
| `docs/PROJECT_STATE.md` | `96e4275c34118e22b93a219d522a2a6b718fff37` | Current operational state includes worker and test source blobs |
| `docs/USER_ACTIONS.md` | `700c4970468735daedec7d5b9ca3f94fb9abf830` | UA-053 current-source reconciliation and owner-only local test command |

Implementation commits: `04bb175803eb2524834785d0599e4d37a77ed2e3` and `185d1d8015ee629dbd95a7da0a10de2db835241e`. Source-level verification only; Node runtime, PostgreSQL replay, Storage integration and deletion-worker rollout remain NOT VERIFIED. No real account or Storage object was touched.


## Final deletion/admin and platform status reconciliation (2026-11-18)

| Path | Current blob SHA | Scope |
|---|---|---|
| `backend/accountDeletionWorker.js` | `1df861ccc0f05cc8b787f51c5e111bc07d3660cb` | Stable ordered pagination; malformed inventory and Storage manifest responses fail closed |
| `backend/test/account-deletion-worker.test.js` | `292c619f9717f862589aecadfa9f9855662b7f9b` | Null inventory, initial Storage manifest and remaining Storage manifest regressions |
| `backend/admin.js` | `87bcb9d9d540a1ec4a0700d01f0f94f04a916faf` | Admin user/credit transaction stats ordered by unique id before pagination |
| `backend/test/admin-stats-pagination.test.js` | `7788913a7fa20eab951956661ac3d0b0d496866e` | Six ordered page requests across both admin tables |
| `docs/audits/2026-11-18-admin-statistics-pagination-determinism.md` | `7b3c6837c74770ad93d6001404557517225bc597` | Admin pagination root cause and test boundary |
| `docs/audits/2026-11-18-account-deletion-preflight-stable-pagination.md` | `d0c94414069590d462a956c701d98c935654f217` | Deterministic order and fail-closed malformed/null response addendum |

Latest observed platform state: atomic Actions run `44318456320` failed with no job steps returned; Vercel `build-rate-limit` failure on pre-note main HEAD `18056e35326265c24301979461bbc1692b162914`. No runtime PASS. Static release inventory remains 152 migrations, 49 SQL tests, 52 Node preflight tests and 10 concurrency scripts.


## Current platform status reconciliation — 2026-11-18

- Current main HEAD before this register update: `c4667efd110e09d3ebaf84a307d4f6ca6849570d`; latest code/test commit: `185d1d8015ee629dbd95a7da0a10de2db835241e`.
- Combined Vercel status for both is `failure` / `build-rate-limit`; this is a provider limit, not a confirmed source build failure. Deployment is NOT CONFIRMED.
- Latest recorded atomic Actions run `44318275401` / job `134850094393` returned no steps; no runtime result is evidenced.
- State blob `145674491e1c8f628b0e0bdf064388308e137570`; owner-action blob `30412913a9ebc46d87f29a78acd11d5ce2ebbd03`. Keep runtime and release gates NOT VERIFIED.


## Pinterest scheduler malformed claim RPC fail-closed validation (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/scheduleResponse.js` | `7170f77c44442bdf12a33c4b63996978d8705f80` | Validates array, bounded batch, complete claim identity and unique IDs |
| `backend/pinterest.js` | `d66d34f9042c55371c2a34ef8e74931b391a9e0c` | Rejects malformed claim RPC payload before counting, heartbeat or processing |
| `backend/test/schedule-response.test.js` | `c5b4084903e96f5fa808e8fbff31e222a8dfd5f6` | Covers valid empty/single claims and malformed/duplicate/incomplete responses; runtime NOT VERIFIED |
| `backend/test/pinterest-scheduler-route-contract.test.js` | `d7f8936167432a3444c0f444968318cf5c919b6c` | Asserts validation precedes count and iteration; runtime NOT VERIFIED |
| `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md` | audit commit `640e98efe152382524ff7815e8137ffd7ac586bb` | Root cause, implementation and runtime boundary |

Commits: validator `1acc3aa120a5b073afccf3132b0bf4ea9310f924`; unit regression `fb48f225540f4c2d9fa10251ae9faab4a9bee82c`; route fix `793bc081efc6a27c442fe0faa41cacccbde49fa0`; route contract `10f634594a774e963cf02caecfd263546347e094`. Runtime remains NOT VERIFIED.


## Pinterest scheduler malformed-claim validation (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/scheduleResponse.js` | `7170f77c44442bdf12a33c4b63996978d8705f80` | Validates bounded arrays and complete unique schedule lease identity |
| `backend/pinterest.js` | `d66d34f9042c55371c2a34ef8e74931b391a9e0c` | Validates claim RPC response before count, heartbeat and processing |
| `backend/test/schedule-response.test.js` | `c5b4084903e96f5fa808e8fbff31e222a8dfd5f6` | Tests valid empty/one-row responses and null/malformed/oversized/duplicate/incomplete claims |
| `backend/test/pinterest-scheduler-route-contract.test.js` | `d7f8936167432a3444c0f444968318cf5c919b6c` | Requires validation between claim RPC and count/iteration |
| `db/migrations/049_pinterest_schedule_claim_fencing.sql` | `5ade3e2e7a3bd2c3161ef537486fb9101c7c2c05` | Claim RPC returns `setof public.pin_schedules`; source schema for expected identity |
| `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md` | `78cac2a515f45884780918f7cc4e651747ce53dc` | Root cause, source/test changes and runtime boundary |
| `docs/USER_ACTIONS.md` | Updated with UA-056 | Owner Node and disposable scheduler SQL commands |

Commits: `1acc3aa120a5b073afccf3132b0bf4ea9310f924`, `fb48f225540f4c2d9fa10251ae9faab4a9bee82c`, `793bc081efc6a27c442fe0faa41cacccbde49fa0`, `10f634594a774e963cf02caecfd263546347e094`. Static inspection only; Node/PostgreSQL/CI runtime NOT VERIFIED.


### Scheduler HTTP consumer response validation follow-up (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/scheduleWorker.js` | `4eff5a721a8f5668876056109902e57ccb8ae1e5` | Validates complete `ok/claimed/status/results` response before success handling |
| `backend/test/schedule-worker.test.js` | `9757a340c8c2653aa4f71ef42c68a09feea88eb0` | Rejects incomplete/contradictory success payloads and accepts valid one-item response; runtime NOT VERIFIED |
| `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md` | audit commit `d24eebcf73a63285c898360d2552ca7349687328` | Includes runner-side validation follow-up |

Commits: worker `68ef687186539530a37623dffaca28a73662970b`; regression `460a54ac3a1da36d728796a5af329fcbd994c941`. Node runtime NOT VERIFIED.


### Final scheduler hardening and platform status (2026-11-18)

- Current `backend/scheduleResponse.js` blob: `7170f77c44442bdf12a33c4b63996978d8705f80`; current `backend/pinterest.js`: `d66d34f9042c55371c2a34ef8e74931b391a9e0c`; current `backend/scheduleWorker.js`: `4eff5a721a8f5668876056109902e57ccb8ae1e5`.
- Regression blobs: `backend/test/schedule-response.test.js` `c5b4084903e96f5fa808e8fbff31e222a8dfd5f6`; `backend/test/pinterest-scheduler-route-contract.test.js` `d7f8936167432a3444c0f444968318cf5c919b6c`; `backend/test/schedule-worker.test.js` `9757a340c8c2653aa4f71ef42c68a09feea88eb0`.
- Audit `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md`, latest audit commit `d24eebcf73a63285c898360d2552ca7349687328`.
- Latest recorded code/test commits: route response validation `793bc081efc6a27c442fe0faa41cacccbde49fa0`; scheduler worker contract `68ef687186539530a37623dffaca28a73662970b`; associated regression commits `10f634594a774e963cf02caecfd263546347e094`, `460a54ac3a1da36d728796a5af329fcbd994c941`.
- Actions runs `44319160489` and `44319160390` failed with no job steps returned; Vercel reports `build-rate-limit` failure on then-current HEAD. Node/PostgreSQL runtime NOT VERIFIED.


## Scheduler worker response contract and current platform status — 2026-11-18

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/scheduleWorker.js` | `4eff5a721a8f5668876056109902e57ccb8ae1e5` | Validates the complete backend worker response before resetting retry backoff or logging success |
| `backend/test/schedule-worker.test.js` | `9757a340c8c2653aa4f71ef42c68a09feea88eb0` | Regression for malformed `ok: true` responses and valid one-item results; runtime NOT VERIFIED |
| `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md` | `d24eebcf73a63285c898360d2552ca7349687328` | Includes the route claim-payload and worker response-contract reviews |

Current main HEAD before this register update: `2468bccc99762afdc47306ffda0e06b2da846ead`; latest code/test commit: `460a54ac3a1da36d728796a5af329fcbd994c941`. Combined Vercel status is `failure` / `build-rate-limit` on both. Latest recorded atomic Actions run `44318456320` returned no job steps. Deployment and runtime remain NOT VERIFIED. State blob `a5f0607d53c64e7ce66ed55141168df533050512`; owner-action blob `94d14d522adebb86ca64e286dda8b678f8bf96f1`.


### Scheduler strict-response fixture alignment (2026-11-18)

- `backend/test/schedule-worker.test.js` current blob `ca4bf9a3635c1e29bd328ccc38c68d849772e0c0`; commit `ff8549114d407b66bcbca1e8ac40421bde238cfc`. Replaced stale incomplete `ok: true` and multi-row fixtures with complete empty/one-row responses compatible with the server's enforced batch limit. Malformed-response regression cases remain.
- `docs/audits/2026-11-18-pinterest-scheduler-claim-response.md` current blob `a09bb595bec2708c190df3b16e64bc9cf7b3bd46`; audit commit `df07d8e64173dc8528f7e059115b184aba59098d`.
- Latest recorded Actions runs `44319401720` and `44319401655` both failed without job steps/logs; Vercel remains `build-rate-limit`. No Node/PostgreSQL runtime PASS is evidenced.


### Latest scheduler-worker fixture blob correction (2026-11-18)

- `backend/scheduleWorker.js`: `4eff5a721a8f5668876056109902e57ccb8ae1e5` — enforces the shared full response validator.
- `backend/test/schedule-worker.test.js`: `ca4bf9a3635c1e29bd328ccc38c68d849772e0c0` — all success stubs now use complete response objects; no incomplete inline `{ok:true}` stubs remain. Commit `ff8549114d407b66bcbca1e8ac40421bde238cfc`.
- Scheduler audit current blob: `a09bb595bec2708c190df3b16e64bc9cf7b3bd46`; fixture-alignment addendum records this correction. Node runtime remains NOT VERIFIED.


## Final branch status — 2026-11-18

- Current main HEAD before this register update: `0b6a1d3a877ea8127afd4c5a40a92e02ede5b111`; latest code/test commit `ff8549114d407b66bcbca1e8ac40421bde238cfc`.
- Vercel combined status: `failure / build-rate-limit`; no deployment success. Latest recorded Actions runs `44319401720` and `44319401655` failed without job steps/logs; no runtime PASS or source-test failure is inferred.
- State blob `405613543b69219fa1742beb9c3db8d0720bcc01`; owner-action blob `75c9e0b568584a981f01e790cc48640f76e91d01`. Release remains blocked pending owner-run Node/PostgreSQL and deployment acceptance.


### Transactional email outbox claim validation — 2026-11-18

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/billing.js` | `3818dedcfbbbac0fa6a1f36b9009328a07d97d67` | Validates bounded `claim_email_outbox` results before SMTP/mark/retry; no `rows || []` fallback |
| `backend/test/email-outbox.test.js` | `da9438ed59e9d3c3e791a1feee8ffb5ff25f12ad` | Covers malformed/null/non-array/duplicate/incomplete claims, no side effects, and valid empty queue; runtime NOT VERIFIED |
| `db/migrations/030_transactional_email_outbox.sql` | `75a4d24e85327384f6089e2d340c9841a857e8eb` | Defines `claim_email_outbox` as `SETOF public.email_outbox` |
| `docs/audits/2026-11-18-email-outbox-claim-contract.md` | `4b429b4a908d7c772a2c6de31cd657c86a21d19c` | Root cause, implementation and verification boundary |

Commits: source `4bd9145198a643a5878652054cd41ae77cb529a1`; regression `c1fc19af5d217a58c29dcbda0d0bdf64ac761f0c`; audit `d8f6f6ae22469bd58cce46a8d2beb2f743870f18`. Runtime remains NOT VERIFIED.

### Email outbox closeout and CI status (2026-11-18)

- Main HEAD at closeout: `011fa84cb3b09f1f02a3241b32aa3e9be60e5f6e`.
- Source blob `backend/billing.js`: `3818dedcfbbbac0fa6a1f36b9009328a07d97d67`; regression blob `backend/test/email-outbox.test.js`: `da9438ed59e9d3c3e791a1feee8ffb5ff25f12ad`; audit blob `4b429b4a908d7c772a2c6de31cd657c86a21d19c`.
- Latest Actions runs `44320063124`, `44320063459`, `44320068909`, `44320069081` ended failure with no steps returned; Vercel `build-rate-limit`. No runtime test or deploy PASS is evidenced.


### Account deletion worker claim contract hardening (2026-11-18)

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `2b937219c865352e6b3f4167e9568c732c377a67` | Validates bounded claim batch, unique job IDs, full fencing identity, allowed stage, attempts and lease expiry before processing |
| `backend/test/account-deletion-worker.test.js` | `351c77a749abed04b59aef3684568670ace9d802` | Covers valid empty/single claim and malformed payloads; asserts no stage RPC on malformed response; runtime NOT VERIFIED |
| `db/migrations/130_account_deletion_durable_queue.sql` | `1dcf7844444b4a70be1be49946d5a4c4265ce40f` | Defines the claim RPC table return contract |
| `docs/audits/2026-11-18-account-deletion-claim-contract.md` | `9e4f6cd668cb5db50a23b3a658b29b6096f3599e` | Root cause, code/test changes and verification boundary |

Commits: source `2cdf0c9fceca0f80d061de24c8a477daf0cd3cf1`; regression `ffad0d99dace0119afeb0b29d7c20844b675f315`; audit `a765c492764c56232b732cf61eb6bf70f4cced21`. Runtime NOT VERIFIED; worker remains disabled.


### Queue claim hardening final status (2026-11-18)

- Main HEAD before this register closeout: `05a2768b400f08290f69433bbdc5c5b307a3bd42`.
- Email outbox: source blob `3818dedcfbbbac0fa6a1f36b9009328a07d97d67`, test blob `da9438ed59e9d3c3e791a1feee8ffb5ff25f12ad`.
- Account deletion: source blob `2b937219c865352e6b3f4167e9568c732c377a67`, test blob `351c77a749abed04b59aef3684568670ace9d802`.
- Audits: email outbox blob `4b429b4a908d7c772a2c6de31cd657c86a21d19c`; account deletion blob `9e4f6cd668cb5db50a23b3a658b29b6096f3599e`.
- Latest Actions runs `44320553737`, `44320553241`, `44320543687`, `44320543564` failed with no steps returned; Vercel `build-rate-limit`. Node/PostgreSQL runtime NOT VERIFIED. Account deletion worker remains disabled.


### Account deletion worker claim fixture alignment — 2026-11-18

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `2b937219c865352e6b3f4167e9568c732c377a67` | Strictly validates complete migration 130 claim rows before stage RPC |
| `backend/test/account-deletion-worker.test.js` | `94c7683aba347fb98293a2bb63d2328a4d3404d6` | All 14 valid worker fixtures now include request ID, attempts and lease expiry; intentionally incomplete negative fixture preserved; runtime NOT VERIFIED |
| `db/migrations/130_account_deletion_durable_queue.sql` | `1dcf7844444b4a70be1be49946d5a4c4265ce40f` | Authoritative seven-column claim return contract |
| `docs/audits/2026-11-18-account-deletion-claim-fixture-alignment.md` | created in commit `6bbcca306f65ba4c3fb0f170ef29c5ab535d5d4c` | Root cause, exact fixture changes and verification boundary |

Test commit: `33299508fcef9cab4141fec4a8974294e0f53a40`. Static GitHub re-fetch/scan passed; Node and disposable PostgreSQL runtime NOT VERIFIED. Owner test instructions UA-060. Worker remains disabled.


### Account deletion exact-count fail-closed validation — 2026-11-18

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `3b045acd8600f372a712f0792760eb3145ea1e87` | Strict exact-count normalization used for direct user tables, email_outbox and pins; malformed counts throw `invalid_exact_count` |
| `backend/test/account-deletion-worker.test.js` | `ca4786fe629e75662715027c100664bfaa40254b` | Covers valid 0/positive counts and null/missing/string/fractional/negative/infinite/unsafe counts; runtime NOT VERIFIED |
| `docs/audits/2026-11-18-account-deletion-exact-count-fail-closed.md` | `e43ad28c4ce5df93f0971af4bf507dfdddfd51c1` | Root cause, changes and verification boundary |

Commits: source `84fd644bd1da61461af41925ed111e1b6be8fb22`; tests `2a356ba88c3aabdf2da5c57e534c67fd4612ed0d`; audit `3dc4e48ef01daa03c2f684b787eff1585b47d091`. Static re-fetch/scan passed; Node/PostgreSQL runtime NOT VERIFIED. Owner action UA-061. Worker remains disabled.


### Account deletion inventory exact-count hardening closeout (2026-11-18)

- Source `backend/accountDeletionWorker.js`: blob `3b045acd8600f372a712f0792760eb3145ea1e87`, commit `84fd644bd1da61461af41925ed111e1b6be8fb22`.
- Regression `backend/test/account-deletion-worker.test.js`: blob `ca4786fe629e75662715027c100664bfaa40254b`, commit `2a356ba88c3aabdf2da5c57e534c67fd4612ed0d`.
- Audit `docs/audits/2026-11-18-account-deletion-exact-count-fail-closed.md`, commit `3dc4e48ef01daa03c2f684b787eff1585b47d091`.
- Strict count normalization is applied to all three preflight count paths. Static scan passed; Node/PostgreSQL runtime NOT VERIFIED.
- Actions runs `44321585302`, `44321591813`, `44321585307`, `44321591809` failed with no steps returned; logs unavailable (`BlobNotFound`). Vercel `build-rate-limit`. Owner action UA-061. Worker remains disabled.


### Account deletion Storage manifest batch validation — 2026-11-18

| Path | Current blob SHA | Purpose / verification |
|---|---|---|
| `backend/accountDeletionWorker.js` | `92ea2372231ea87988548776b5f4208d050b807a` | Validates the full bounded (≤100), path-safe, unique Storage manifest batch before any object deletion; bounds the one-row follow-up response |
| `backend/test/account-deletion-worker.test.js` | `5539dbdb79daed9e325ded45610b9a29d4680dc1` | Tests empty/valid, oversized, duplicate, unsafe and wrong-bucket batches; worker duplicate regression asserts zero deletion calls |
| `db/migrations/137_account_deletion_content_erasure_stage.sql` | `dab57a684b6a105f7d0d40b0796e61b498c0365b` | SQL RPC contract: manifest list limit 1..100 |
| `docs/audits/2026-11-18-account-deletion-storage-manifest-batch-validation.md` | created in commit `211bb555b0d3a212d1322e39a8ce2e8b49ad3d3d` | Root cause, implementation and runtime boundary |

Source commits: initial validation `0d558ec99aea53cb8ccc3b01f62cf7ef12da301d`; path guard correction `b068f9db69a114dd51f6bef7963c01c4bb3a807e`; final guard correction `d41c16d4caee20d5cd5ed01ecebb45123e255102`. Test commit `98a65d8669baf7349946063e5dcfd9d34859557f`. Static GitHub re-fetch only; Node/PostgreSQL runtime NOT VERIFIED. Owner action UA-062. Account-deletion worker remains disabled.

### Platform status reconciliation — Storage manifest batch validation (2026-11-18)

- Vercel combined status: `success` on test commit `98a65d8669baf7349946063e5dcfd9d34859557f` and on then-current docs HEAD `3e641569209385fb8c9caaef3db0ead0065f5cbc`. Do not equate provider check success with a confirmed production deployment.
- GitHub workflow-run lookup for source commit `d41c16d4caee20d5cd5ed01ecebb45123e255102` and test commit `98a65d8669baf7349946063e5dcfd9d34859557f` returned no runs; Node runtime tests are not evidenced.
- Node/PostgreSQL runtime and deployment acceptance remain NOT VERIFIED; worker remains disabled. Owner action UA-062.

## Supplemental file and commit record — 2026-11-22

The full documentation inventory above is historical and was not regenerated during this focused fix. These exact current blobs/commits are recorded separately to avoid presenting old inventory hashes as current.

| Path | Current blob SHA | Commit / purpose |
|---|---|---|
| `backend/auth.js` | `27df9536e2fda081fc6812f22147ff6cab70c712` | `91e6edf09ca5eefe611556bb0bb70f176d3fc0ab`; fail-closed when consent column is absent; retry preserves timestamp |
| `backend/test/auth.test.js` | `93e7554f0aa1151905e0e9aa0e00b4227e1f8b24` | `f4ddd2508a3d3ddb8e0bc60ae66b19a321daeabd`; regression for missing consent column and retry timestamp |
| `docs/audits/2026-11-22-consent-persistence-fail-closed.md` | `e7cda489a3b267e29941633291f11c024c42169b` | AUD-402; current blob includes PR #96 storage/auth review and Actions runner result |
| `docs/USER_ACTIONS.md` | `03b68b5bbfe6f4a4971b93fcbc50db1a2cb6bf8a` | `fc85704faffb112428b4145d8eb18acb644ecb2c`; UA-075 migration-166 verification |
| `docs/PROJECT_STATE.md` | `a707b37a50b6b1ffb11566144d9988b6a3603bf5` | `a6d01304ee964f4e87f478eca5848963edd4129b`; closeout and runtime boundary |

Node tests were not executed in this connector-only session. Do not infer CI PASS from file publication or blob verification.


### Final closeout receipt — 2026-11-22

- `docs/PROJECT_STATE.md` current blob: `97eb45b942dc62f876b9b5d57f9625234c25bde4`; final closeout includes source/test commits, PR #96 comment, runner failure and next step.
- `docs/USER_ACTIONS.md` current blob: `03b68b5bbfe6f4a4971b93fcbc50db1a2cb6bf8a` (UA-075).
- Audit report current blob: `e7cda489a3b267e29941633291f11c024c42169b`.
- `main` ref before the atomic documentation closeout: `6d0998afc4faabddca16ee134fa52fbf36b299f7`. Node tests are NOT VERIFIED; Actions did not start any steps.


- Final ref verification before this register update: `b32597409054ce2b2fedc7732369a81b2edb21d5`; this atomic documentation update advances `main` once and contains the current state/register blobs.
- Current `docs/PROJECT_STATE.md` blob in this commit: `7c6fbdfef580ebcae80cde5d9cbf29c10f873def`.

### AUD-403 — truthful verification-email status (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/auth.js` | recorded in atomic commit below | Message now reflects actual email send result; no change to registration semantics |
| `backend/test/auth.test.js` | recorded in atomic commit below | Regression forbids claiming email sent when `verificationEmailSent=false` |
| `docs/audits/2026-11-22-registration-email-status-honesty.md` | recorded in atomic commit below | Root cause, fix, PR #96 reconciliation and verification boundary |

Code base `b32597409054ce2b2fedc7732369a81b2edb21d5`; documentation-only main HEAD before publication `d9ad180640636783c2591909ba63540c0aaea1f9`. Runtime Node tests NOT RUN; GitHub Actions runner allocation has zero steps. PR #96 remains open/unmerged; its storage base URL flag must not be enabled before actual provider operations are migrated. Owner actions UA-075 and UA-076 remain open.


### AUD-403 publication receipt — 2026-11-22

- Source/test commit: `f84885b0c0b8f07f38c897d0a2f5946c7afd0d43`.
- Source blob `backend/auth.js`: `0cbc29525afeb087ffc697140adc58b7e621d413`.
- Test blob `backend/test/auth.test.js`: `ed541cc98b693cd3575324cca5948434c6bbf774`.
- Audit blob `docs/audits/2026-11-22-registration-email-status-honesty.md`: `ac48b2dc08bf83684d72e6d349d5e507ce67cced` (updated closeout copy is included in this documentation commit).
- State/action/register blobs in the source/test commit: state `e287a3dff0ca0e6196f6dc634998302c9b788f59`, actions `a68332f496b992401604b6a399d15e21cacdcc15`, register `58f9f8974b6fda19c7fcd0a9f546b004826ddaf2`.
- CI jobs `137233202645`, `137233202903`, `137233202516`: all runner allocation failure (`runner_id=0`, no steps). Vercel was pending at the latest status query; no deployment claim.
- Docs closeout is being committed on top of verified main `f84885b0c0b8f07f38c897d0a2f5946c7afd0d43`; final ref must be re-fetched after update.


### AUD-404 — verification migration sequence 010–166 (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `scripts/verify.sh` | source commit closeout | Linux migration replay now expects contiguous 010–166 / 157 active files |
| `scripts/verify.ps1` | source commit closeout | Windows replay now expects 010–166 / 157 active files |
| `backend/test/verify-script-migration-chain.test.js` | source commit closeout | Script contracts updated; direct inventory test rejects gaps/count drift |
| `docs/audits/2026-11-22-verification-migration-166.md` | source commit closeout | Root cause, exact tree evidence and runtime boundary |

Inventory verified from GitHub tree: 157 active migrations, 010–166, no gaps. Node/PostgreSQL runtime NOT RUN. UA-077 is the local disposable-DB acceptance gate.


### AUD-404 test regex correction

Post-publication static review caught and corrected a double-escaped regex in the new migration inventory regression test. The corrected test pattern is `/^\d{3}_.+\.sql$/`. Runtime remains NOT RUN; correction commit and final test blob will be verified after publication.



### AUD-405 — Windows migration summary range correction (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `scripts/verify.ps1` | `d4f447d08c92fcbc6585103867d691d7a749e881` | Windows PASS/FAIL replay summary now reports 010–166 |
| `backend/test/verify-script-migration-chain.test.js` | `03a9fba19b7b65096e9d142106f6cc349568de29` | Regression asserts current range and rejects stale 010–161 |
| `docs/audits/2026-11-22-windows-migration-summary-range.md` | created in commit `567b852ede0141f003b6e1a4b70185b6bf9e0d71` | Root cause, exact changes and verification boundary |

Commits: script `d1cdf597e5568951eabbd57f3552e9b984cf29db`; test `7a57d1aa16b9aea8971e1093675bc817b355b30a`; audit `567b852ede0141f003b6e1a4b70185b6bf9e0d71`; state `3a70e433a0d41698efd20092366c4b99cf2b1433`; owner action `97bffe6f772929a42434a7c9e1ac13444c9fc2a7`. Runtime Node/PostgreSQL NOT RUN; UA-078 records the local acceptance action.

### AUD-404/AUD-405 final evidence reconciliation — 2026-11-22

- AUD-404 source commit `4ff3b3509d103ae27d945c1faf7bb2e289112428`; test regex correction `e02b16f3d1e0a2625878a172f49c9379295cb7b2`.
- AUD-405 Windows summary source `d1cdf597e5568951eabbd57f3552e9b984cf29db`; regression `7a57d1aa16b9aea8971e1093675bc817b355b30a`; audit `567b852ede0141f003b6e1a4b70185b6bf9e0d71`.
- Current source/test blobs: `scripts/verify.sh` `ae05d6f5075091475ade646b9c3eaafd9ded899e`; `scripts/verify.ps1` `d4f447d08c92fcbc6585103867d691d7a749e881`; `backend/test/verify-script-migration-chain.test.js` `03a9fba19b7b65096e9d142106f6cc349568de29`.
- Actions jobs `137234810601`, `137234810203`, `137234810090`, `137234784041`, `137234784261` all runner allocation failure with zero steps. Vercel status success on docs HEAD; no deployment proof.
- PR #96 comment `7080314663`; release runtime acceptance remains UA-077/078.



### AUD-406 — PR #96 storage migration safety review (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `docs/audits/2026-11-22-pr96-storage-migration-review.md` | created in commit `69f95f7de4288ae1a1e3bf7e0b6a1820aa255db4` | Review of legacy URL deletion, S3 Content-Type preservation, and checksum verification |

Review comment posted to PR #96: `7080338627`. State commit `d9c0d85d50167f443b28cbd5a71f30c5db8f539f`; owner-action commit `8cbd3e0cfd23acf49cdbd44e622ef8eb63fa0b0f`. PR remains open/unmerged. Static review only; no runtime/storage migration executed. UA-079 tracks required fixes and acceptance evidence.


### Working-period closeout receipt — 2026-11-22

- Main before closeout: `b55523be6c6d3e54fe21ad536586124074dde721`; state closeout commit: `ec3372032aa68128ba0a5a21cf492a61dae563d5`; state blob: `1cc551bc7a60e3f3bb82f69867d0d772940d0345`.
- AUD-405 code/test commits: `d1cdf597e5568951eabbd57f3552e9b984cf29db`, `7a57d1aa16b9aea8971e1093675bc817b355b30a`.
- AUD-406 PR #96 review comment: `7080338627`; audit report commit `69f95f7de4288ae1a1e3bf7e0b6a1820aa255db4`; PR still open/unmerged.
- Owner actions: UA-078 runtime acceptance; UA-079 PR migration-safety fixes.
- Node/PostgreSQL runtime NOT VERIFIED. Actions source/test runs failed before steps (runner allocation); Vercel status success on documentation HEAD is not deployment acceptance.


### AUD-407 — review queue malformed query envelopes (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/fetchAllPages.js` | `34663150a3c4c9ca657d719461f7529df7f6f335` | Shared strict PostgREST array-envelope validator, including page and overflow reads |
| `backend/index.js` | `5547b2b4059328d17ecfb02c6333b5f4f788bee3` | Review queue validates pins/schedules batches before reconciliation |
| `backend/test/fetch-all-pages.test.js` | `6c6c6259882aa45c683cd1a09dbd8d0d8cd6cf9b` | Malformed envelope helper regression |
| `backend/test/api-authenticated-reads.test.js` | `c613f77756c5c20924214e417582fdcd8a999a33` | 502 + no DELETE regressions for malformed pins/schedules |
| `backend/test/review-queue-route-contract.test.js` | `52b901790a6279fc9a6e0e8a5340b1c808395bca` | Validation-before-reconciliation source contract |
| `backend/test/test-inventory.json` | `afdca821f581a28630b088bf192f89eccc65f0f9` | Declaration inventory updated to 1437 |
| `docs/audits/2026-11-22-review-queue-malformed-envelope.md` | created in commit `4aec2622631c8009a3b696eb9206e675f3c8783e` | Root cause, implementation, commit list and verification boundary |

Commits: helper `8b80eff40db9e87e1bcd91c5a89cbaf0f1cdd3be`; route `9d6b1c9d04d99053568157775b1b2eff787f1a3a`; tests `d3187215dacb1e0eba2f1c672fa87b769a46bbed`, `0a76269dd9cc617c96fb534029f369794ca64a29`, `5bb199b37bc76bc360b4f1311274c79a5d82686c`; inventory `3db7df927f6cd9a51b866fb3c2f8bc31ac491a8a`. State commit `19e1c5471ba78b24f3cda43b1490b68d3265a67e`; owner action commit `2e7362a9154e2f1677db3fac8f6983b2b9d47377`. Runtime tests NOT RUN; UA-076 includes targeted and full backend commands.


### AUD-408 — schedule retry metadata fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/index.js` | `acc9a535438d85c152ad5364e81851460e229e39` | Validates attempts/publications/accounts query envelopes and disables retry when metadata is unavailable |
| `backend/test/api-authenticated-reads.test.js` | `9fad565ab5f7b72148d69df01602e2a8ddb6a9ed` | HTTP regression for malformed attempts response |
| `backend/test/pinterest-schedule-list-contract.test.js` | `c03eb9069864e755fe1d1bfa31d234543396056d` | Contract test for strict metadata validation |
| `backend/test/test-inventory.json` | `0a35dff4a3ef7add8899a99f3c6972d4e6daaeb6` | Inventory total 1439 |
| `docs/audits/2026-11-22-schedule-retry-metadata-fail-closed.md` | created in commit `c7dc4a522d8e31e90bf305327fe42648f1eb6539` | Root cause, changes, evidence and runtime limitation |

Commits: code `afc394d904f082028d00ce0068414e4d73b9e1df`; HTTP test `94ae91a3d5bef3b0d09536972956329ddba0c630`; contract `6978b9995c0f5327705d4ea823c1d734e21e667f`; inventory `cfe386007abe41ae4c3286eccf6826be96802872`; state `aeab804f3f38ad5a932f4c6d41e53ee90f9f2aca`; owner action `82a88c8876bc7d0be2c41ae94c0a8addef81e9be`. Runtime NOT RUN; UA-076 updated with targeted and full backend commands.

### AUD-409 — billing inventory and schedule account recovery fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/index.js` | `d98404479adffa3d5dcca09528c72b33487b02fc` | Strict billing inventory arrays; strict schedule recovery metadata and account identity |
| `backend/test/api-authenticated-reads.test.js` | `3c545e069a47921aefb753293a2e4b272b4e544a` | HTTP regressions for malformed webhook-exception and pending-order inventories |
| `backend/test/pinterest-schedule-list-contract.test.js` | `9af064c4de7231d3e35b268546f79c98ca35d9de` | Contract regression for malformed schedule account-recovery metadata |
| `backend/test/test-inventory.json` | `8cd88664b6882fc645153b13bbd03f96b30418e2` | Test inventory updated to 1442 declarations |
| `docs/audits/2026-11-22-billing-inventory-malformed-read-fail-closed.md` | created in commit `6b36bf3dee26c233638bd8fcab3ca7a842f290d6` | Root cause, code changes, regression coverage and runtime boundary |

Commits: source `42e4546998d50944ff2ab486c0210e2d0484f3d2`; HTTP tests `e2cc97edee60e3267f07d8975c496f32ecd48233`; contract `dfc64df387d7a39f5ce4d84496c6c168a02a6f3f`; inventory `5e88940e1479639824c5411251a66dae8bfbfa9b`; state `421a62623b06ee3bd2817bde8ba524958d0f8139`; owner action `e1259e51f0f089dfd5823eb534847afaad18588e`. Runtime NOT RUN; UA-080 records the focused and full backend commands.

### AUD-410 — billing subscription and email-outbox malformed reads fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/billing.js` | `2e3bdb5b8a593487aefea6209d0d35e3cc8e2c4e` | Strict subscription/user lookup arrays; strict outbox count and list envelopes |
| `backend/test/api-authenticated-reads.test.js` | `e901b0958bde330bd31d0446c091a448caf81fcf` | Malformed admin subscription inventory returns 502 before secondary user lookup |
| `backend/test/email-outbox.test.js` | `8caff235e2de7a1c17186f179fda0bef8bf6753a` | Malformed count and dead-row envelope regressions |
| `backend/test/test-inventory.json` | `5cdd4c950908d5a7d7bc96cf3a8ca5d6661d36b3` | Inventory 1444 declarations |
| `docs/audits/2026-11-22-billing-subscription-outbox-malformed-read-fail-closed.md` | created in commit `066fba1f0872bbd3fa78c3434c429aa589c6586f` | Root cause, fixes, test and verification boundary |

Commits: implementation `63c383029b8e6ff4f3e92d54bd6167b43c745952`; API regression `b2cd1d445772cd24fbcccb84aff25ec9e5fc136d`; outbox regression `6fbcf5bfc68d8268e30e717b5d98903b4160ad19`; inventory `0223cb5eec423007fc9c6284f9c5dbd20d6b6d4c`; state `c0fb9299ccfd037c701912049892f5d931ac83cc`; owner action `08c91d0f9629fe6eded82cc8adbf77e9f165518f`. Runtime NOT RUN; UA-081 records focused and full backend commands.

### AUD-411 — retention candidate inventory malformed RPC fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/index.js` | `a065f4743d0a510e219c8dfcc1f86849d40ffffa` | Validates `RETURNS TABLE` RPC array instead of `data || []` |
| `backend/test/api-authenticated-reads.test.js` | `0a5b6b01835c1edf004dd86f67232fd8d8a0a8ff` | Malformed retention RPC returns 502 and no mutations |
| `backend/test/test-inventory.json` | `f4c901494fee1135415b2eaaf5444119bfbf995d` | Inventory 1445 declarations |
| `docs/audits/2026-11-22-retention-inventory-malformed-rpc.md` | created in commit `c110f8592ecc726c1828c6e3ce7110e76e68bded` | Root cause, fix and verification boundary |

Commits: route `f7d6ade5601db604b1eb7dfc778aa21769f2bca9`; regression `1d78395fb5c0a542e3146ee2971edf0fd7d4edd6`; inventory `c8f0835a5907863af4f9481c765c4c7a16b7d499`; state `55831c3ae64601581c97fb4a8e17eda1f95e204d`; owner action `bc9d5494f3c70dbbd31b053524416bf9c150d9bd`. Runtime NOT RUN; UA-081 includes storage/admin and full backend commands.

### AUD-412 — financial reconciliation and credit history malformed reads fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/adminFinancialOperations.js` | `a6359ee7e91bb695c5aa6fabc692bc4d93513b27` | Strict arrays for primary financial inventory, task batches and secondary request matching |
| `backend/creditsBilling.js` | `24bca345435b20a17e8cb5f0796eca890d6f6d98` | Credit purchase history uses shared array validator |
| `backend/test/admin-financial-operations.test.js` | `d44821f16951e63d653c6ab6d528d5151e42e1ff` | Six malformed query-position regression scenarios |
| `backend/test/api-authenticated-reads.test.js` | `6f53d93ad39b9c8b4437fca20f26dd425a8063c6` | Malformed credit history HTTP 502 regression |
| `backend/test/test-inventory.json` | `38601e89955dfd518eb9755ee8f716beac4c78d9` | Inventory 1447 declarations |
| `docs/audits/2026-11-22-financial-reconciliation-malformed-reads.md` | created in commit `f042bf92967042031f8a5c98d47bfc8660b2e473` | Root cause, implementation and verification boundary |

Commits: financial implementation `0958b429a9d559ee621dea48c6360afe7b2c4251`; financial tests `78698054d968483de3006d1cfbed315854eb33a0`; credit implementation `d08d535056b611b38133883f4131cafed7174866`; credit test `b31b1f4acc184cd889fcb1d86550f1e7dcc44148`; inventory `19c883abb7811fc0ba7307fc99b267a5e3a73e95`; state `65e80aed5a3ca1507c094b3df1f819c35d3769f2`; owner action `25f9247bee4987dd28abee6bf9f8397d3d75a692`. Runtime NOT RUN; UA-081 records focused/full suite.

### Release blockers — storage cutover and CI/Vercel identity (2026-11-22)

- `docs/USER_ACTIONS.md` UA-079 expanded after review comment `7080191005`: PR #96 custom image base is URL-only until the target provider is wired through upload/read/reconcile/delete/retention/restore; consent timestamp fallback must be reconciled; checksum and Content-Type findings from comment `7080338627` remain.
- `docs/USER_ACTIONS.md` UA-082 records owner-only Vercel account/commit identity repair and real runner execution. PR #96 Vercel comment `7076491432` reports unverified commit author for `bc3271dcf49b9a093974f03705eeb8a04149abc8`; latest checked main Vercel status is pending. Main Actions jobs still report runner `0`, no steps; runtime acceptance remains blocked.
- Do not merge PR #96 or enable `PIN_IMAGE_PUBLIC_BASE_URL` for a target S3/CDN until all migration paths and tests are complete. No production migration was performed.

### AUD-413 — payment-creation reconciliation malformed reads fail-closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/adminPaymentCreationRequests.js` | `fc5b15c820b672ebf34f7e7bbdef4438abc32f04` | Strict validation for request, subscription and credit-purchase query arrays |
| `backend/test/admin-payment-creation-requests.test.js` | `a8797af161bfa6350f3f33de922c4f0464121baa` | Malformed `null` result regression at all three query stages |
| `backend/test/test-inventory.json` | `a9686d81cd4c7ec8277b024e668459a66b0b9657` | Inventory 1448 declarations |
| `docs/audits/2026-11-22-payment-creation-reconciliation-malformed-reads.md` | created in commit `14a5601bfe6f8f1e1a40bd89617265263d1960d7` | Root cause, fix and verification boundary |

Commits: source `866a82064770f545c2444cc510cf513c0a6f5c5e`; regression `188a2e95daf9bfd6369f2f1b6671abae6b2c221b`; inventory `82e84cfed96c1b685ec18614489a5428957ea445`; state `b540153ba55a31ad03f9a6e0869762da838c8911`; owner action `222fc0e49acbbaa372785784926a4dfba34ad922`. Runtime NOT RUN; UA-081 includes focused/full test suite.

### Current release verification update — 2026-11-22

- Vercel status for `1a36afa502f570d3d36290e4837207ddeca20876` is `success`. This supersedes the earlier pending status recorded during the AUD-410–412 closeout. UA-082 reflects the updated result.
- Actions for `82e84cfed96c1b685ec18614489a5428957ea445` still fail with no steps/logs. Runtime tests remain NOT RUN; no PASS asserted.
- AUD-413 source/test/inventory and audit are recorded above; latest closeout in `docs/PROJECT_STATE.md` documents the exact verification boundary.

### Final synchronization — 2026-11-22

- Final state closeout commit: `d2a33ef6f740dc6f1e3693dd122c5a705a7bfec1` (PROJECT_STATE blob `4db86b1fc36ed9a8fc27c40fd180805a194e98e7`).
- AUD-413 implementation/test/inventory static verification confirmed: source blob `fc5b15c820b672ebf34f7e7bbdef4438abc32f04`; test blob `a8797af161bfa6350f3f33de922c4f0464121baa`; inventory blob `a9686d81cd4c7ec8277b024e668459a66b0b9657`.
- Inventory: 1448 total; admin payment creation test declarations 11/11.
- Vercel `success` was checked for `1a36afa502f570d3d36290e4837207ddeca20876`; later docs-only commit statuses are not asserted. Runtime remains unverified.



### AUD-414 — duplicate payment reconciliation matches fail closed (2026-11-22)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/adminPaymentCreationRequests.js` | `c023ecee49caf106ad33d9d2bf34ab6e31c236a8` | Reject duplicate subscription rows for the same provider order ID instead of overwriting a local match |
| `backend/test/admin-payment-creation-requests.test.js` | `cb51ee44ab048c567969a5c2ca8df8028910c41f` | Regression for duplicate subscription and credit-purchase rows |
| `backend/test/test-inventory.json` | `0c31cc8d3a060d4a466304eb1fcd774ca366eada` | Inventory 1449 declarations; payment-creation reconciliation tests 12 |
| `docs/audits/2026-11-22-duplicate-payment-reconciliation-match.md` | created in commit `5edd090352beaf32a08a33b86de02e52fe78fa4b` | Root cause, fix, static verification boundary and runtime gate |

Commits: source `7b7ddd4c475d0f2fa5526beeaba917687c2e9e1b`; test `b9a9523044893b3060a44ee9dcbbc20be6ce1df2`; test-fixture correction `b64d0e69a8e4d64ddaf203aed72e34a31ce4c37c`; inventory `5047f7495e0a7f9d22901d4d9f640f19d1eb86bb`; audit `5edd090352beaf32a08a33b86de02e52fe78fa4b`; PROJECT_STATE `0960f240aa83c99a7a51a37cc181a272a36cc30a`; USER_ACTIONS UA-083 `b6e211e0c93d64e0de99803749c8f10a97e77dbb`. Runtime Node tests NOT RUN; UA-083 records focused/full backend acceptance. No PASS claimed.

### Final synchronization — 2026-11-22 (AUD-414)

- Re-fetched source, regression, inventory, audit and required project documents after publication.
- Static verification: duplicate guard present; test declarations 12; inventory total 1449 and per-file count 12.
- PROJECT_STATE closeout commit: `0960f240aa83c99a7a51a37cc181a272a36cc30a`; USER_ACTIONS commit: `b6e211e0c93d64e0de99803749c8f10a97e77dbb`.
- Node runtime tests remain NOT RUN; CI runner is not available in this connector session. Vercel status pending on the code/inventory commit is not a test result.
- No production systems or real payment/storage/provider actions were touched.


### AUD-414 final closeout receipt — 2026-11-22

- Final source/test/inventory/audit re-fetch blobs: `c023ecee49caf106ad33d9d2bf34ab6e31c236a8`, `cb51ee44ab048c567969a5c2ca8df8028910c41f`, `0c31cc8d3a060d4a466304eb1fcd774ca366eada`, `61f253828d229709691f0106e32bef859f01aaa5`.
- Final synchronized documents before this register commit: PROJECT_STATE blob `c66dc8d135d6970d805d0743ebc3a4b6f30ae98c` (receipt commit `9e8c966aaef02ea60094de8281113026f997bce1`); USER_ACTIONS blob `bb3bd99de218249e791878ab0073be6395b91885`; audit report re-fetched; register source blob `d4f95e1c6bfa05f47cd50d4c11da7e72117b5b80`.
- Confirmed static contract: guard present, regression present, 12 declarations, inventory 1449 total / 12 file declarations. Node runtime NOT RUN; UA-083 remains pending.
- Main HEAD before this register commit: `9e8c966aaef02ea60094de8281113026f997bce1`. This register update is the final publication step for the working period; final resulting HEAD is reported in the assistant closeout.


### AUD-414 owner-reported runtime acceptance — 2026-11-22

- Owner ran focused local tests: 12 passed, 0 failed.
- Owner ran full `npm.cmd test`: 1437 passed, 0 failed, 1 skipped; duration 131593.1814 ms.
- Source of evidence: terminal output pasted by the repository owner; not executed by the connector or CI.
- UA-083 local runtime gate is closed for the tested checkout. Production integrations and Vercel deployment remain separate gates.
- Detailed evidence: `docs/audits/2026-11-22-duplicate-payment-reconciliation-match.md`.


| AUD-415 | `docs/audits/AUD-415-admin-financial-reservation-truncation.md` | Financial admin queue bug: truncation flag was calculated after slicing; fix/test/inventory commits and runtime limitation recorded. |

| AUD-416 | `docs/audits/AUD-416-scoped-generation-task-truncation.md` | Scopes task-journal truncation to affected request batches; regression and runtime limitation recorded. |

## Latest synchronization — AUD-415/AUD-416 (2026-11-22)

- Main HEAD before this documentation closeout: `91b86236af1c3ee5027cb0d7ea46169c6b350385`.
- Required state/action documents contain AUD-415/AUD-416 and UA-084/UA-085.
- Current runtime limitation: CI runner allocation failed before steps; Node runtime NOT RUN. Vercel reports build-rate-limit failure.
- The audit reports describe source/test/inventory blobs and commit SHAs; current code/test inventory totals 1,451 declarations.


### AUD-417 — payment-creation queue truncation visibility (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/adminPaymentCreationRequests.js` | `acbbcc216a9f13de622aa5f0e6fbb9611b35ddf5` | Fetches one sentinel row, bounds returned items and exposes `truncated` |
| `backend/test/admin-payment-creation-requests.test.js` | `67ff4e34cce94330ce3b1fd2c8feeee7b7eee71d` | Regression for a hidden extra unresolved request |
| `backend/test/test-inventory.json` | `e57af213de55079d5a7a3d54a8b25edb6f3a001d` | 1,452 total test declarations; this test file 13 |
| `docs/audits/AUD-417-payment-creation-queue-truncation.md` | created in `8b69e1468136cd6e10bd54e2b53073767652d7b7` | Root cause, fix, static checks and runtime boundary |

Commits: source `64f2bdefe340d13daa28d6cd60d10765c26a3917`; regression `ff5d92c32a5bde0d797b5984b58ebc6650e83fce`; inventory `7d8d946e3658569cbae75746ea95491c4b220300`; audit `8b69e1468136cd6e10bd54e2b53073767652d7b7`. Runtime tests NOT RUN; UA-086 pending.


## Final synchronization — AUD-417 (2026-11-22)

- Verified main HEAD immediately before this register update: `0052443c4c50f8b52b059b2b0a4dc210a68ecf27` (PROJECT_STATE closeout commit).
- AUD-417 source/test/inventory/audit re-fetched from main; blobs: `acbbcc216a9f13de622aa5f0e6fbb9611b35ddf5`, `67ff4e34cce94330ce3b1fd2c8feeee7b7eee71d`, `e57af213de55079d5a7a3d54a8b25edb6f3a001d`, `f755a6c48f7c53e9b6e4512bf7fe5021db437efd`.
- 13 test declarations match inventory; total 1452. Runtime remains NOT RUN; UA-086 pending.
- Vercel build-rate-limit is an account/quota blocker, not a build result. PR #96 storage gate and PostgreSQL/runtime acceptance remain open.


### AUD-418 — bounded financial reconciliation match reads (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/adminFinancialOperations.js` | `270da09358bc35f3bd13ed783a1fb328b333259e` | Requests up to 1,000 rows and fails closed when the REST cap boundary is reached |
| `backend/adminPaymentCreationRequests.js` | `0b174793b2e220f79ab8f2fd899b7e82719369ed` | Bounds subscription/credit payment matching and fails closed at the REST cap |
| `backend/test/admin-financial-operations.test.js` | `a68de96496f757a771e51a9536f83150337aa4e4` | 1,000-row regression for reservation matching |
| `backend/test/admin-payment-creation-requests.test.js` | `e20b087499938fb75cfd23cb8be52fad2d34645e` | 1,000-row regressions for subscription and credit-purchase matching |
| `backend/test/test-inventory.json` | `af7f640c0258d68321137767bfbb71c3cb9811c8` | 1,454 declarations; relevant files 10 and 14 |
| `docs/audits/AUD-418-bounded-financial-reconciliation-reads.md` | `8222af49ccf56b3228a3509743ba239b9f727dde` | Root cause, code/test commits, static verification and runtime boundary |

Commits: financial source `3149361bb8303ac23ea9722eb0ec57a11d2dc459`; payment source `095ac7f6973b27617e1a083668a3e9e6ca4288c9`; financial test `2e676b0e22815453357285b02853cc34d2b70533`; payment test `ca3ee79327080df60c2c27fa5a6ad227fafb3fa7`; inventory `1af375d1bb45fa54e502c688e726cd46d7f5a933`; audit `e81d24fc2402335b30de602222efd9ec9b02207c`; UA-087 `80fe240d5fbadadc84b2dd4a49db83d4d2c80ce0`; PROJECT_STATE closeout `f746c80e373b3fccbf607ee8d6a7b9f1f7b52945`.

## Final synchronization — AUD-418 (2026-11-22)

- Main HEAD before this register update: `72f8fcaca747e7ca2b126286df69ca6b38af0ad7`.
- Re-fetched current code, regression tests and inventory after cap correction; queries use limit 1,000 and reject a response length of 1,000 (REST cap), not 1,001. Static checks passed; inventory is 1,454.
- Runtime tests NOT RUN; UA-087 pending. Previous Actions runner failure occurred before steps and is not a test result.
- No production/provider/deployment actions were performed.


## Final verification receipt — AUD-418 (after boundary and runner review, 2026-11-22)

- Main HEAD before this register receipt: `a609bb3d35290737cea9764765506471a53269a8`.
- Final source/test blobs: `adminFinancialOperations.js` `270da09358bc35f3bd13ed783a1fb328b333259e`; `adminPaymentCreationRequests.js` `0b174793b2e220f79ab8f2fd899b7e82719369ed`; financial regression `a68de96496f757a771e51a9536f83150337aa4e4`; payment regression `e20b087499938fb75cfd23cb8be52fad2d34645e`; inventory `af7f640c0258d68321137767bfbb71c3cb9811c8`; audit `8222af49ccf56b3228a3509743ba239b9f727dde`.
- Boundary: query limit is 1,000 and any response length 1,000 fails closed; 999 is the maximum accepted matching row count. The tests assert the 1,000-row boundary.
- Final static assertions passed; inventory 1,454; relevant test declarations 10/14.
- CI runs `45038055140` and `45038055126` failed with runner ID 0 and no steps; no tests executed. Vercel reports `build-rate-limit` on checked main HEAD; no deployment PASS.
- UA-087 and PROJECT_STATE receipt commits: `ce4d0abaf9d8f950def6dfddbc0148263dfe70a1` and `a609bb3d35290737cea9764765506471a53269a8`. Runtime remains owner/local pending.


### AUD-419 — null account-deletion inventory results fail closed (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/adminAccountDeletionInventory.js` | `ab6347d8dd5477d1f8d9f91d68086e6e0b2ac451` | Requires arrays for oldest-pending and attention-job reads; removes null fallbacks |
| `backend/test/admin-account-deletion-inventory.test.js` | `5b917d01bab1325ff840ca4551af9ac984d0b78d` | Regression for null successful result at both query stages |
| `backend/test/test-inventory.json` | `014b2f9a29c076add50812aab242d0bc13b7b923` | 1,455 declarations; account-deletion inventory test count 10 |
| `docs/audits/AUD-419-null-account-deletion-inventory.md` | `ab708589f9c174be3b1da2fe4d6d2c3b35039b6e` | Root cause, fix, static verification and runtime boundary |

Commits: source `07acd29fdcf0a9b6de493ac57185f286bc325670`; regression `8f82af5141e4941a833ffd0e127149eec2c29faa`; inventory `7e0de2be65baceb12bed3a851075da7a1477951f`; audit `725a7648f6142b5ffaf215ca1982dd5519f315c9`; UA-088 `84b34915d1456a64ff3c7a7e1d311db7d708fde4`; state `d365ae04c474ce07926dfbd6e3828717d8d55e9e`.

## Final synchronization — AUD-419 (2026-11-22)

- Main HEAD before this register update: `d365ae04c474ce07926dfbd6e3828717d8d55e9e`.
- Source/test/inventory re-fetched; strict array checks and regression present; 10 declarations match inventory; total 1,455.
- Runtime tests NOT RUN; UA-088 pending. No production account deletion or external mutation.
- Actions runner and Vercel quota blockers from AUD-418 remain until independently resolved.


### AUD-420 — account-deletion inventory truncation and row validation (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/adminAccountDeletionInventory.js` | `0b973f6f956a064e9693ad62497de0100abe283c` | Bounded sentinel query, truncation indicator and strict operational row validation |
| `backend/test/admin-account-deletion-inventory.test.js` | `8c8ea7216960c1a788d296efb580eb2d5c93a88f` | 12 declarations including sentinel and malformed-row regressions |
| `backend/test/test-inventory.json` | `afb9a0366ce06555882c22ed7e5bdbf84400f9ce` | 1,457 declarations at AUD-420 commit |
| `docs/audits/AUD-420-account-deletion-inventory-truncation.md` | `c3199bea90d581a24bf6dae94d7c88234a669801` | Root cause and publication receipt |

Implementation commit `ed5bceab60ec39e6bf8f098566996306d04f846d`; audit receipt update `44423470fcb9f1add8a7fc371951f46ab26eb8b5`. Runtime and admin UI acceptance pending UA-088.

### AUD-421 — admin authorization DB error mapping (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/admin.js` | `a4526e9d65ecc5e11bc1cbde9566b222265a9367` | Distinguishes missing/non-admin 403 from database/malformed-result 503 |
| `backend/test/admin-access.test.js` | `04548a27fa58a7fed6928f04ca0be6d22d2a65ea` | 4 declarations; tests DB outage, missing user and malformed success |
| `backend/test/test-inventory.json` | `3a5ff864da3257780ebabccf0be215bf7e5dd692` | Current total 1,458; admin-access count 4 |
| `docs/audits/AUD-421-admin-auth-database-error-mapping.md` | `0df8245116153dce3a239f079253bdfcbe1549dd` | Root cause, safe response contract and runtime boundary |

Commits: source `4b144881c7c448edc0477a12c407f5dc58472b60`; regression `f3cc3a3310b5136b14ae2e2b41f9ca495c481474`; inventory `ea8ed10b7899567544046ade45ed16cbf76b4bb5`; audit `dfe751db527e612f7176d67879b828a2d47db298`; UA-089 `af92eae1e3b5baeda827eb55e4e4fb715b696ac0`; state `3394b4b108da306bb3e68a5def0f2e7aff4cc4aa`.

### AUD-419 cumulative inventory note

AUD-419's initial commit recorded 10 declarations / 1,455 total. AUD-420 subsequently added two deletion inventory declarations; AUD-421 added one admin-access declaration. Current main: 1,458 total, deletion inventory test 12, admin-access test 4. Updated reports: AUD-419 `c89f5024c1a56f251e42a2a5fc6c299a6d0f583f`; AUD-420 `c3199bea90d581a24bf6dae94d7c88234a669801`.

## Final synchronization — AUD-420/AUD-421 (2026-11-22)

- Main HEAD before this register update: `3394b4b108da306bb3e68a5def0f2e7aff4cc4aa`.
- Re-fetched all source/test/inventory/report files; declaration counts match inventory 1,458.
- Runtime tests NOT RUN; UA-088 and UA-089 pending. Actions runner failure before steps is not test evidence; Vercel quota remains a deployment blocker.
- No production account deletion, DB, provider, payment, storage, DNS or deployment actions performed.


### AUD-422 — account-deletion inventory admin panel (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `frontend/src/components/admin/AdminAccountDeletionInventory.tsx` | `f975dee8970e959aefa247f0e95e5067407afe92` | Read-only inventory, payload validation, truncation warning and stale-data clearing |
| `frontend/src/components/admin/AdminPanel.tsx` | `e4769e2719c96e1e3c3e3143eae77eebcbb0c1e9` | Admin tab and render integration |
| `frontend/src/lib/adminPanelDataSafety.test.ts` | `b447525bf0c2cf28c75fb759819b87a2b8433590` | Contract regression for route, tab, partial-list warning and no POST |
| `docs/audits/AUD-422-account-deletion-admin-panel.md` | `efdf98c043af8d89494d79cd50813c991c90b0d6` | Finding, implementation, static checks and runtime gate |

Commits: component `82986881a2a417795a7d786645bbf15995a58035`; AdminPanel `5c77e59f8d26b6407ff1ba108d275cc332ba1a97` plus header `95ecb0611efc8e6a507add2ff24ee03a59aa24e3`; test `b08f477126531fddab6c71a8bfb41c0cb43fac6c` plus assertion correction `7ec3871f90fc5fc45e7925ad5a4e830c33746cc7`; payload/stale correction `5530f90207c0470c683edf324c78b4df71086053`; audit `25f924129a555ec5cbd15626515c1a5e70781a49`; AUD-420 UI receipt `ad2a77f1e768e5df87173e828bbc344352b00cdf`; UA-090 `02704e1a772844d1db24538b77c63b3d482a2588`; PROJECT_STATE `05e936cd6c9a450658af0dfaf1fc34cb9a9cda58`.

## Final synchronization — AUD-420/AUD-422 (2026-11-22)

- Main HEAD before this register update: `05e936cd6c9a450658af0dfaf1fc34cb9a9cda58`.
- Re-fetched UI component, AdminPanel, frontend contract test, AUD-420 and AUD-422 reports. Static checks confirm the endpoint, tab, explicit truncated warning, payload validation, stale clearing and no POST.
- Frontend test glob includes the contract test. Frontend tests and build NOT RUN; UA-090 pending. Backend UA-088 and admin-auth UA-089 remain pending.
- Current backend inventory 1,458; admin-access 4; deletion inventory 12.
- No production deletion or external mutation. Actions runner and Vercel quota remain release blockers.


## Final closeout receipt — AUD-419 through AUD-422 (2026-11-22)

- Main HEAD before this register update: `15443575c6d5b8d8cf12330a40552d7a045a1d64`.
- Final static checks: backend inventory 1,458; deletion inventory test 12; admin-access test 4; frontend panel route/tab/truncation warning/payload validation/stale clearing/read-only contract all present.
- Latest Actions runs `45038989318`, `45038989321`, `45038985828`, `45038985913`: failed before steps, runner ID 0, empty steps; no test/build/SQL executed.
- Vercel status on code HEAD `2b13f46b882c372a906cb44c809169083d2bc47b`: `build-rate-limit` failure, retry in 24 hours. No deployment PASS.
- State receipt commit `15443575c6d5b8d8cf12330a40552d7a045a1d64`; user-action receipt `6460b0b620b8c79e50815ce20b58f08b8553a30c`.
- UA-088/089/090 remain pending owner/local runtime evidence. No production or external mutation. PRs #92–#96 remain open/unmerged.


### AUD-423 — admin-only email-outbox health 5xx inventory (2026-11-22)

| Path | Blob SHA | Change |
|---|---|---|
| `backend/test/payment-server-error-codes.test.js` | `65c094536aff981887b203201df007b443ce40ea` | Reasoned exemptions for the two operator-only malformed statistics responses; test asserts `requireAuth` and `requireAdmin` remain on the endpoint |
| `docs/audits/2026-11-22-admin-email-outbox-5xx-exemptions.md` | `5fb3a9326c94c8d0a93aa922da4728b3afdd36ab` | Root cause, route proof, regression guard and runtime boundary |

Commits: test `f500b172d7370dc50a57dd7609715003af6a82d9`; audit `75a163bf4526adcdd443a8d73a1e4a9816596498`; UA-091 `2bd415fd2e0818f2effc44ffd30c6c6135c7487e`; PROJECT_STATE `57cecce55a0d28a2e642c6773524199647dc1779`.

## AUD-423 synchronization receipt — 2026-11-22

- Main HEAD before this register update: `57cecce55a0d28a2e642c6773524199647dc1779`.
- Static re-fetch confirmed the regression file and audit report are present; current backend inventory remains 1,458 declarations across 175 files and the payment-server-error inventory remains 2 declarations.
- Runtime test after the change NOT RUN by this session; UA-091 pending. The owner-reported 1,458 vs 1,461 inventory assertion still needs a fresh local rerun and reconciliation.
- No production DB, payments/provider, deployment, DNS or external mutation.

### AUD-424 — GPTunnel image-model schema fallback (2026-12-01)

| Path | Blob SHA | Purpose |
|---|---|---|
| `backend/gptunnel.js` | `6b333a1c6efd8845e27c054ded3921aa8f1a47ce` | Parses GPTunnel `params[]` descriptors and exact aspect-ratio options |
| `backend/index.js` | `cc0248f4e3a798917f8728ce77d464b80b5d25d8` | Passes each task's requested ratio into fallback selection |
| `backend/test/gptunnel-payload.test.js` | `bfe05c16dafc54bc3eb6119eabfcc08fac4daa22` | Three regressions: schema parsing, ratio preference and fail-closed mismatch |
| `backend/test/test-inventory.json` | `771fa52f3fb5c46e6a51b762d0c52f6d9fe45c77` | 190 files / 1,560 declarations; GPTunnel payload tests 11 |
| `docs/audits/2026-12-01-gptunnel-image-model-schema-fallback.md` | created in `1d441cc45bdf39ed1f88b872d792f20cabd9df49` | Root cause, changes, verification boundary and remaining acceptance |

Commits: parser `fff3d306374bef9189c3daff6ae26e99ecdccb48`; generation caller `a4b4feeb93252e5373a0eb47bae8eaa49e99bba2`; regressions `7b239139881a656ee0fd30944eabf27730332efb`; inventory `b94e709443996c11e6cf5049958bf66480022442`; audit `1d441cc45bdf39ed1f88b872d792f20cabd9df49`; PROJECT_STATE `06ad00ae62bf72c3ca8e8d66546f15b16a1c7aa6`; USER_ACTIONS UA-098 `58db9faa51bb1c6286dcb5e61c7c511d0694dea2`.

Static re-fetch confirmed the changed parser/callsite, three test declarations and inventory 1,560/190. GitHub Actions runs `46711823274` and `46711823234` were observed in progress on code/test HEAD `b94e709443996c11e6cf5049958bf66480022442`; runtime tests have not been executed by this session and no PASS is claimed. UA-098 records the exact local acceptance commands. No live provider, production DB, payment, Pinterest, deployment or DNS action.

### AUD-425 — backend CI harness corrections (2026-12-01)

| Path | Change | Commit |
|---|---|---|
| `backend/test/test-inventory.json` | Reconcile pre-existing AI provider declarations; later add role-regression count, final baseline 1,563 / 190 | `f72e866fe41174b901ea7a20e900db89c4bf2b83`, `8ae1f945b9950bfe6d2d11bbfb2c4c453e450640` |
| `backend/test/api-authenticated-reads.test.js` | OS-assigned ephemeral loopback port instead of shared random range | `bcc77d76a086305cc162d1752343f331b603c350` |
| `.github/workflows/*.yml` | Full Git history for backend integrity checks; Supabase roles in disposable PostgreSQL; apply migrations 162–167 | `b130d39f3e786988865fe2ddda69760a81beb164`, `8f5727689b93691b432ace8af1ddcb3fbfe2edf6`, `0a9ea3f1eeaa47f0a5908bb5b98d53e8a6f8ede7`, `3335c4f62bbc70e4743370327856aa30a5d5a56e` |
| `scripts/verify-integration.ps1`, PostgreSQL contract and migration-chain tests | Complete disposable migration replay 010–167 | `d2c2513f858e8e871a0d7bd59ada1bf0ccdc1a39`, `58e174ccb2a9d27175445d1a29a830a7cb550372`, `68a9e963026d9566c036e1ddfdc4e976701a8bd6` |
| `backend/safeLogger.js` and `backend/test/safe-logger.test.js` | Safe allowlisted `EADDRINUSE` diagnostics | `9768d636c41054afd543f1ed8a07391bba3019a6`, `2e4d938d474f1d197e88b20cd86a9e5c1dc06f24` |
| `backend/test/postgres-integration-runner-contract.test.js` | Role provisioning order regression | `a97c7abd4a02e7f2d47e0a126037498a2ad6038d` |
| `docs/audits/2026-12-01-backend-ci-harness-corrections.md` | Root causes, exact CI failures, fixes and pending acceptance | `13815d5cc13deb0309022d2e563e7aeb5b426ae2` |

Exact HEAD `8ae1f945b9950bfe6d2d11bbfb2c4c453e450640` runs `46713030226` and `46713029950` were queued; final CI acceptance remains pending. The initial 1,560 inventory was incorrect and is superseded by 1,563. No production or external service mutation.

### AUD-426 — Pinterest Trial, API Sandbox and video requirements (2026-12-01)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-01-pinterest-trial-sandbox-video-requirements.md` | Official documentation comparison: Trial tier vs separate API Sandbox, Standard-upgrade demo video, organic video-Pin constraints, PR #106 disposition |

Sources checked: Pinterest Access tiers, API Sandbox, Create boards and Pins, and Review Pin specs. No live API requests. Current main is image-only for Pin publishing; PR #106 remains open and unmerged. The API Sandbox cannot create video Pins; do not use it as the environment for video-Pin testing.

AUD-425 follow-up: disposable concurrency runner now uses supported `--maintenance-db=postgres` for clone creation/cleanup; exact-string regression assertions replace the failed regex approach. See the audit addendum. Latest code/test HEAD `8eeb91ca98c462e16f96392c0f77e11105bdbb10`, runs `46714356167` and `46714356061` pending at last check.

AUD-425 Docker bridge follow-up: the CI-only opt-in allows only private 172.16/12 server addresses after `host(inet_server_addr())` normalization; PGHOST itself stays loopback. Latest code/test HEAD `6bf2fff8052279a090bad5b1bc443fe57c162996`; runs `46714948609` and `46714948557` pending.

AUD-425 auth recovery follow-up: fixed constant token-hash collision in the disposable concurrency fixture by deriving the hash from its random user ID; current CI run IDs `46716232329` and `46716232359` pending on `71d47f533e78d5e275cdf2547b57dd1b82a0a1e6`.

AUD-425 final backend acceptance: PostgreSQL atomicity run `46716979270` passed migrations 010–167 and concurrency scenarios; documentation chronology and email E2E consent were corrected. Current code/test HEAD `f66d46bc16673445364fcd0b141e98113b6fdc18`, runs `46717610889` and `46717611382` pending.

AUD-425 chronology follow-up: nine additional prior main commits recorded; backend checkout retains full history with `persist-credentials: false`. Latest code/test HEAD `e54417979f538bde91bed28f125880aff1bea64f`; exact-head runs `46718224353` and `46718224670` pending.

AUD-425 chronology: exhaustive comparison across 750 commits after `SESSION_BASE`; 47 missing implementation/test commits added to `docs/PLAN_14_DAYS.md`. Current code/test HEAD `d1017b78af3d3d94afef983f8862fa1602699cce`; runs `46719206965` and `46719207118` pending.

AUD-425 E2E follow-up: test-only mock now implements migration 164 login-lockout RPCs for the email verification flow; production enforcement unchanged. Current code/test HEAD `bc43ee52be70d4ccfc2fa2b1548945b67e3195d8`, runs `46719849366` and `46719849407` pending.
### AUD-427 — open pull request inventory (2026-12-01)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-01-open-pr-inventory.md` | 71-open-PR snapshot, high-impact overlap notes and merge safety guidance |

No PR merged or closed; review backlog remains open.
AUD-425 email E2E follow-up: stale query-string/idempotency expectations corrected to fragment links and `{ ok: true }`; current code/test HEAD `7d9714b549d29b31fe38861c8b8744d5fcc8463b`, runs `46720487177` and `46720487295` pending.

AUD-425 final acceptance (2026-12-01): `46720487177` backend/frontend PASS (1,570 passed, 0 failed, 2 skipped; email E2E 50/50); `46720487295` PostgreSQL PASS (158 migrations 010–167 and ten concurrency scenarios). Local Windows verification and external production actions remain separate.
### AUD-428 — GitHub Actions Node runtime upgrade (2026-12-01)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-01-github-actions-node24-upgrade.md` | Node20 deprecation root cause, v7 immutable pins, five-workflow verification and PR #8/#9 disposition |

AUD-428 final acceptance: main code/test HEAD `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8`; persisted boards `46721931737`, PostgreSQL atomicity `46721933342`, and Prodamus checkout/webhook `46721931775` all PASS. No Node20 deprecation warning.

UA-100 is documented in `docs/USER_ACTIONS.md`: guarded Windows PostgreSQL 18.6 replay against the dedicated disposable cluster only; owner execution remains pending.

AUD-428 note: scheduler one-shot workflow was not dispatched on exact main; its scheduler job passed on Dependabot PR heads with the same pins. No live Pinterest schedule was triggered.

### AUD-429 — exact main and PR #106 recheck (2026-12-01)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-01-current-main-and-pr106-recheck.md` | Exact-main CI evidence, PR #106 chronology failure root cause, current safety and owner-only blockers |

AUD-429: main implementation/test HEAD `6c0dacd8fc50581b1c7bed610c3cf4f72b26ccb8` passed runs `46721931737`, `46721933342`, `46721931775`. PR #106 head `9f465410d6331d764ef4c602a7ca001bdc2f4bd3` remains open and has failing backend chronology checks (runs `46697285912`, `46697285888`); no merge performed.
AUD-429 additionally recorded in `docs/PLAN_14_DAYS.md`; the state/action/register updates are separate sequential commits to preserve auditable file SHAs.



### AUD-430 — Pinterest account-list fail-closed correction (2026-12-01)

| Path | Purpose |
|---|---|
| `backend/pinterest.js` | Reject malformed successful PostgREST account-list envelopes with HTTP 503; preserve DB errors; accept valid empty arrays |
| `backend/test/pinterest-refresh.test.js` | Three regressions for malformed envelopes, database-error propagation and valid empty account lists |
| `backend/test/test-inventory.json` | Updated baseline to 1,570 declarations across 190 test files |
| `docs/audits/2026-12-01-pinterest-account-list-fail-closed.md` | Root cause, exact commit/blob SHAs, static verification and runtime limitations |

Code/test commits: `67191edb24c1a5bab85c2f3bc4c89f7ef7bf61e3`, `5c3f43e5bfb1b38aa8bd290c1ba8248a712baa10`, `61ee7862ee6aaac3c319ffb104953ab3c0aeaae8`. Runtime verification is pending under UA-101; no test PASS is claimed.


AUD-430 follow-up: the same fail-closed envelope rule now also covers `getAccount().maybeSingle()`. Malformed successful envelopes/data return HTTP 503, while a valid `data: null` remains a 404 missing-account result. Additional source/test/inventory commits: `e8284c1bd64732c1d3c51b80bb3ff5b65b7b8b71`, `d7c8ae9f74f9a2afeb375339d8fae3bb7b36504b`, `251e19f8fc5f93d8ebdfcc9971b8b08ef6f6c1a7`. Total inventory: 1,572 declarations / 190 files. Five new regression declarations are pending runtime verification under UA-101.

UA-101 focused command was widened to match both `account listing` and `single-account lookup` test names; otherwise the two new single-row regressions would have been filtered out. The owner gate now exercises all five new declarations before the full backend suite.

AUD-430 chronology closeout: `docs/PLAN_14_DAYS.md` now names all six implementation/test/inventory commits, as required by the backend documentation-integrity guard. This is static documentation alignment only; UA-101 still requires the focused five-case run and complete backend suite.

AUD-430 final scope: both Pinterest account list and single-row reads now validate PostgREST envelopes and row identity (owner, account ID and non-empty access token) before decoding. Eight regressions cover malformed envelopes, DB error propagation, legitimate empty/missing results, invalid identities and valid row decoding. Inventory: 1,575 declarations / 190 files. All nine AUD-430 implementation/test/inventory commits are named in `docs/PLAN_14_DAYS.md`. Runtime verification remains pending under UA-101.

AUD-430 compatibility correction: the account-row validator requires a token for active account lookups but deliberately permits tokenless rows for the explicit `includeDisconnected: true` inventory path. One regression covers this compatibility. Final inventory: 1,576 declarations / 190 files; AUD-430 has nine new regression declarations and twelve implementation/test/inventory commits recorded in `docs/PLAN_14_DAYS.md`. Runtime verification remains pending under UA-101.

UA-101 focused filter now explicitly includes `includeDisconnected`, so the ninth regression for a tokenless disconnected account is executed rather than skipped by the test-name pattern.


### AUD-431 — Pinterest empty-token migration side effect (2026-12-02)

| Path | Purpose |
|---|---|
| backend/pinterestAccountRecord.js | Skip lazy encryption writes when token fields are null/empty; retain migration for actual non-empty legacy tokens |
| backend/pinterest.js | Validate token field types for account rows, including disconnected inventory mode |
| backend/test/pinterest-account-record.test.js | Regression: empty/null token pairs decode to null without Supabase writes |
| backend/test/pinterest-refresh.test.js | Regression: malformed disconnected credential types fail closed with no write |
| backend/test/test-inventory.json | Update backend inventory to 1,578 declarations across 190 files |
| docs/audits/2026-12-02-pinterest-disconnected-account-token-migration.md | Root cause, fix, regressions, CI and safety evidence |

Implementation/test/inventory commit: 800de7afd05abfa6addd55e71f3b137d13674e2b. Two additional regressions; inventory 1,578 / 190.

### AUD-432 — Pinterest CI fixture and error-contract correction (2026-12-02)

| Path | Purpose |
|---|---|
| backend/test/api-authenticated-reads.test.js | Use the real connected account ID in schedule mutation fixtures; preserve the account-identity guard |
| backend/test/pinterest-server-error-codes.test.js | Explicitly document non-customer-actionable generic PostgREST read failures |
| docs/audits/2026-12-02-pinterest-ci-regression-corrections.md | Record the eight initial CI failures, exact causes, corrections and rerun boundary |

Commit: 929cb3421fba20714eadfdd30168b0cd51444e41. The subsequent backend run reduced failures to the chronology guard only; chronology is updated in docs/PLAN_14_DAYS.md and requires exact-head rerun.

### AUD-433 — calendar schedule tab activation refresh (2026-12-02)

| Path | Purpose |
|---|---|
| frontend/src/App.tsx | Trigger an immediate schedule refresh on entry to the signed-in calendar tab |
| frontend/src/utils/calendarSchedulePolling.ts | Pure polling helper: foreground gate, 30-second cadence and cleanup |
| frontend/src/utils/calendarSchedulePolling.test.ts | Four tests for immediate refresh, visibility, disabled state, cleanup and App wiring |
| docs/audits/2026-12-02-calendar-schedule-tab-refresh.md | Root cause, implementation, lint correction and CI status |

Commits: 8ea96f7fc561e7d22de83ecf9870187dacf8521d (feature/tests) and 723ccb57e3b5bfb4644cbe8df69ad580f1c09cb8 (TypeScript test correction). Exact-head frontend CI and Vercel passed on 723ccb5; backend/PG were in progress at last snapshot.


### AUD-434 — run documentation-integrity checks on documentation changes (2026-12-02)

| Path | Purpose |
|---|---|
| .github/workflows/persisted-boards-checks.yml | Stop ignoring docs/** changes for push and pull_request; retain README.md exclusion so backend documentation-integrity tests run when their input documents change |
| docs/PLAN_14_DAYS.md | Wrap all four session implementation/test SHAs in the syntax consumed by planMentionsCommit |
| docs/audits/2026-12-02-pinterest-ci-regression-corrections.md | Record why the chronology-only failure occurred, exact-head CI evidence and trigger correction |

Root cause: the backend integrity test reads documentation, but the workflow's paths-ignore excluded docs/**. The 723ccb5 full backend run recorded 1,580 pass, 1 fail, 2 skipped; the only failure was the chronology guard. Frontend and PostgreSQL atomicity passed. New docs changes will now trigger the persisted-boards workflow.


### AUD-434 final CI evidence (2026-12-02)

Workflow/configuration commit: 77b02003bd94a9089e76ebbac8c8ab66821196f9. Persisted-boards run 46933217450: backend job 143647652884 PASS (1,581 pass / 0 fail / 2 skipped; chronology guard test 516 passed), frontend job 143647653036 PASS (lint/tests/build). PostgreSQL atomicity run 46933217480, job 143647653030 PASS. Vercel status success. Separate report: docs/audits/2026-12-02-documentation-integrity-ci-trigger.md.


### AUD-435 — Pinterest Trial sandbox PR #106 blocker (2026-12-02)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-02-pinterest-trial-pr106-blocker.md` | Exact PR/main divergence, 14 missing chronology commits, failing workflow jobs, safety boundary and reviewed reconciliation sequence |
| `docs/PROJECT_STATE.md` | Current PR #106 state and next implementation barrier |
| `docs/USER_ACTIONS.md` | Current no-owner-action status and safe non-merge instruction |
| `docs/PLAN_14_DAYS.md` | Next priority: reconcile sandbox feature against current main after its dirty/diverged status is resolved |

Evidence: PR head `9f465410d6331d764ef4c602a7ca001bdc2f4bd3`; main `fe3a808b0da4839a6d75313f28cc12d106c8d62c`; 67 PR commits ahead / 237 behind; 14 unrecorded chronology commits. Backend run `46697285912` and Prodamus run `46697285888` fail only chronology test 515; frontend, scheduler, atomic-payment/PostgreSQL and Vercel preview checks pass. No merge or PR branch mutation.

### AUD-436 — Pinterest API environment fences and production OAuth compatibility (2026-12-02)

| Path | Purpose |
|---|---|
| backend/pinterest.js | Bind signed OAuth state to the issuing API environment; revalidate account environment during refresh-lease rereads; allow production-only v2 fallback for explicit v3 function-not-found responses |
| backend/test/pinterest-oauth-state.test.js | Regression for signed environment claim, missing claim and invalid environment |
| backend/test/pinterest-refresh.test.js | Regression for environment switch after refresh lease acquisition; no provider call is allowed |
| backend/test/pinterest-routes-behaviour.test.js | Regressions for stale OAuth state, production v3-to-v2 fallback, and Sandbox fail-closed behavior |
| backend/test/pinterest-security-contract.test.js | Assert the restricted fallback and state environment binding |
| backend/test/test-inventory.json | Update inventory to 1,594 declarations / 191 files |

Commit: `39f103af3a3892dbc6c705b50995eebdd184de75`. Four regression declarations added; per-file inventory sum equals 1,594. Runtime is pending because no GitHub Actions run exists for this exact SHA; Vercel success is not a backend test result. See docs/audits/2026-12-02-pinterest-api-environment-fences.md.

### AUD-437 — Owner-confirmed email verification smoke test (2026-12-02)

| Path | Purpose |
|---|---|
| docs/audits/2026-12-02-email-verification-owner-smoke-test.md | Record owner-provided evidence that the confirmation email arrived from support@pinposy.com and the link ended at the successful verified-email page |

Scope is only confirmation-email delivery and link redemption. Do not infer which transport delivered it, or mark password-reset/outbox scenarios verified.


### AUD-438 — exact-main CI regression corrections (2026-12-02)

| Path | Purpose |
|---|---|
| `backend/test/api-wiring.test.js` | Replace collision-prone random port range with OS-assigned ephemeral port |
| `backend/test/verify-script-migration-chain.test.js` | Align assertion with current explicit migration count guard |
| `docs/PLAN_14_DAYS.md` | Record six missing Pinterest Sandbox chronology commits |
| `docs/PROJECT_STATE.md` | Record actual CI failure, root causes, published corrections and pending acceptance |
| `docs/USER_ACTIONS.md` | UA-103: exact-head CI acceptance and guarded local fallback |
| `docs/audits/2026-12-02-exact-main-ci-regression-corrections.md` | Full evidence, root causes, changes and verification boundary |

Code/test commits: `70d95103f92446eff4ea44ff16a315f54a9a5f2d`, `22ddd15a49eab98d51f767bf75edf626f6ad8f38`. Documentation commits: plan `f4ef9abc9391a2202b9d0bab21f0f424e53a37c4`, audit `1202c06644f4ced91887835dda9b7ce6fd042755`, state `5b495f674c5bb4ab55ea7f1cabb5fec1aa6bce76`, user actions `7926ac2188ecfb508fc0bcfe44fdcb58e1aead1c`. Runtime acceptance is pending; see UA-103.

### AUD-439 — Full backend/frontend local verification with proxy fix and mock expansion (2026-12-15)

| Path | Purpose |
|---|---|
| `backend/test/api-authenticated-reads.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/api-wiring.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/app-boot.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/http-contract.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/schedule-worker-start.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/scheduler-worker-process.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/security-headers.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/worker-boot.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/account-deletion-worker-start.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/account-deletion-worker-lifecycle.test.js` | Add `NO_PROXY=127.0.0.1,localhost` to child process spawn env |
| `backend/test/helpers/fake-postgrest.js` | Expand mock: POST/PUT/PATCH/DELETE, RPC, range(), maybeSingle(), single(), embedded, storage API, schema endpoint, proper error codes |
| `docs/PROJECT_STATE.md` | Update status: 1622/0/18 backend, 436/0 frontend, build PASS, proxy fix documented |
| `docs/USER_ACTIONS.md` | Add UA-104 with full verification evidence and root cause analysis |
| `docs/audits/2026-11-18-runtime-verification-session.md` | Add commits e72bb054, e3fd5aa9 to chronology |

**Results:** Backend 1,622 PASS / 0 FAIL / 18 SKIPPED (was 1,606/12/18). Frontend 436 PASS / 0 FAIL. Typecheck PASS. Build PASS. All 38 CI failures (main commit 46ab6646) resolved: proxy interception of localhost mock servers + incomplete fake-postgrest mock.
**Commits:** Working copy changes (no new commits yet). HEAD: 46ab664670bf9e50a9153a65ea7e7c5285b42375.
**Verification commands:** `cd backend && npm test` (1622 PASS), `cd frontend && npm run lint && npm test && npm run build` (all PASS).
**No production resources touched.** Next: Push to main and verify GitHub Actions CI.

### AUD-440 — GitHub Actions full success on commit ccc5a5b7 (2026-12-16)

| Path | Purpose |
|---|---|
| `docs/PROJECT_STATE.md` | Record GitHub Actions SUCCESS on commit ccc5a5b7 |
| `docs/USER_ACTIONS.md` | Update UA-104 with CI SUCCESS status |
| `docs/audits/2026-11-18-runtime-verification-session.md` | Add commit ccc5a5b7 to chronology |

**Results:** All GitHub Actions workflows SUCCESS on commit ccc5a5b7.
- `persisted-boards-checks.yml`: Backend SUCCESS (1622 PASS / 0 FAIL / 18 SKIPPED), Frontend SUCCESS (436 PASS / 0 FAIL).
- `atomic-payment-integration.yml`: PostgreSQL atomicity SUCCESS.
- Backend: 1622 PASS / 0 FAIL / 18 SKIPPED.
- Frontend: 436 PASS / 0 FAIL. Typecheck PASS. Build PASS.
**Commits:** `ccc5a5b7e4a542c2fbcb7936088246d292b0f077` (fix: resolve 38 CI failures — proxy fix + fake-postgrest mock expansion).
**No production resources touched.** Next: Staging readiness preparation (Stage 7).


### AUD-441 — Russian VPS staging readiness fixes (2026-12-24)

| Path | Purpose |
|---|---|
| `docs/audits/2026-12-24-staging-readiness-fixes.md` | Record the staging architecture, migration/runtime isolation, Compose/secret/readiness changes, off-site PostgreSQL + Storage backup/restore design, smoke-test coverage, CI failures and verification boundaries |
| `docs/PROJECT_STATE.md` | Current staging readiness state, remaining runtime acceptance gates and owner-only actions |
| `docs/USER_ACTIONS.md` | UA-105: owner-only staging provisioning and approval boundary |
| `docs/audits/2026-11-18-runtime-verification-session.md` | Append section 57 and the commit chronology for the staging readiness work |

**Scope:** draft PR #116, branch `fix/staging-readiness-20261224`; no merge to main, VPS provisioning, DNS, production DB, live payments or Pinterest publishing. Exact-head CI and runtime Docker/S3 restore acceptance remain pending. See UA-105.
