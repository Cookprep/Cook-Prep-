# CookPrep V4 progress

## Baseline

- Starting point: published version 19, commit `ba4565f54530316c94721eb6c0b1f218e8d5a9fc`.
- Existing focused tests and production build passed before V4; V4 changes require their own checks.
- Six distinct private Excel exports and the earlier structural audit are present. The prior audit covers 1,120 unique IDs structurally but only four IDs have editorial review. Do not count pending rows as approved.
- Supplied *Professional Cooking*, ninth edition, Wayne Gisslen (EPUB, ISBN 9781119399650) was located. Chapter-level evidence must be checked before claiming alignment.
- Pre-deployment backup contained seven trial accounts and no duplicate nonempty normalized student emails. The current live database has two accounts with one matching email; the owner directed that `akashbodiwala` keep the email and the email be removed from `akashbodiwala1`. Both accounts remain. Migration 0009 performs that targeted correction before the unique index.

## Commercial and content discrepancies requiring owner decision

- V4 requests respectively 1/3/4 included mock tests for 100/500/1000 packages. The published catalog currently gives Essentials 0, Pro 0, Mastery 2, plus separate one-mock and four-mock products. The owner previously specified two Mastery mocks. Do not silently change entitlements.
- V4 describes 120 shared + 30 exclusive questions per mock and distinct 20-question extensions. Current implementation has a 150-question core and a selectable 170-question custom practice mode; verify the underlying IDs and extension source before changing structure.
- The owner subsequently instructed us to publish each completed task, overriding V4's local-only deployment restriction. Payment integration remains out of scope.

## Task checklist

- [x] Initial navigation and dedicated learner dashboard route with sign-in redirect, welcome, package progress and session actions
- [x] Normalized email uniqueness in application and database migration, including concurrent registration and admin edits (local only; production duplicate audit required before migration)
- [x] Multiple concurrent package entitlements with independent 90-day payment terms, refund isolation and package cards; published in version 26
- [x] Package copy and accessible Read More details matching current live entitlements
- [x] Optional persistent practice shuffle with unique eligible IDs and stable answer mapping
- [x] Practice question reporting and owner review workflow with status audit trail
- [x] Visible mock question timer and saved pacing metrics in learner result and PDF
- [ ] Educational audit in 50-ID batches; first 12 calibration completed, 38 remaining in batch 1
- [ ] Textbook and independent official competency evidence
- [ ] Admin manual and implementation report
- [ ] Focused tests and security review

## Current batch

Email uniqueness was published in version 20. Live rows confirm both original accounts remain and the second email is cleared. A case/whitespace duplicate signup returned HTTP 409. One temporary signup used during verification was suspended immediately; its account remains in the audit trail. The dashboard route, sign-in redirect and navigation were published in version 21. Package Read More details were published in version 22 and verified in the live browser. Mock question timer and pacing metrics were published in version 23. Practice question reporting and owner review were published in version 24; the live database contains the reports table. Optional shuffle was published in version 25. Multiple-package entitlements and independent package cards passed owner, lab, report, question-report, admin-auth, content and blueprint tests, TypeScript and production build; version 26 published successfully. Live checks confirm the entitlement table exists, `akash.md` retained review access, and owner login/list works with entitlement data. The owner confirmed current 0/0/2 mock entitlements plus separate mock packages. The first 12 educational IDs have preliminary audit rows in `outputs/CookPrep/V4_AUDIT/QUESTION_AUDIT.csv`: 4 PASS, 1 REVISE, 7 REVIEW_REQUIRED. The two supplied PDFs were inspected; the image PDF is readable with local OCR. No live question content changed and no item was commercially approved. Next: finish first 50-ID audit, admin manual, detailed dashboard activity and remaining V4 requirements. A one-time local heartbeat is scheduled shortly after the five-hour reset to resume from this checkpoint.


Current checkpoint: see COOKPREP_RESUME_2026_12_22.md.
