# V3.1 recovery status — December 3, 2026

The database in the repository is the preserved V3.1 source, not a candidate with the Windows patches already applied. Its SHA-256 is `e3933b1ce3f999149d99fb2364bd223c5a67d9a5e871a07a7fad1552edf12800`.

## Preserved decisions

- Main-menu startup is intentional; retain the existing Administration/Login path.
- Accepted inventory statuses, rates, invoice labels, payment links, and audit history remain unchanged.
- An approved proposal is followed by manual creation of its linked order; approval is not automatic order or invoice creation.
- The single saved audit record is retained. The handoff does not claim complete automatic audit logging or per-user role enforcement.

## Proposed Windows work

1. Require both Settled status and a settlement timestamp in `qryOrderPaid`, and keep the builder's SQL literal consistent without running the builder.
2. Add the supplied Delivery branch to the existing `SLPValidate` save path for signature chronology and unpaid first completion.
3. Replace stale Help text, consider package shortcuts, and inspect each report's title, layout, screen-only Close behavior, and print output.
4. Compile and perform the [acceptance worksheet](../handoff/windows/TC-01-to-TC-12-worksheet.md) on a separate QA copy.

See [WINDOWS-APPLY.md](../handoff/windows/WINDOWS-APPLY.md) for the actual procedure. This repository update does not apply those changes to the binary database.

## Documentation and evidence

The [replacement Phase 4 section](../handoff/windows/Phase4-source.md) covers navigation, the functional prototype, user documentation, ten reports, testing, and a condensed implementation recommendation. Its screenshots and native test results remain pending. The [provided images](screenshots/README.md) are historical references, not evidence that a patched candidate passed.

The older November 4 test document reports 11 passes and one pending case. Its claims concern earlier work and do not supersede the current worksheet's Not run status. The older navigation graphic shows Login before Main Menu; it is not the current intended startup sequence. The ERD includes proposed rules that must not automatically be described as implemented.

The combined final report, final traceability matrix, instructor comments, and final presentation are not part of this upload. The [case](reference/SLP_Case_Fall_2026.pdf) defines the wider course requirements, including representative report outputs, meaningful executed tests, and an integrated final submission.

## Intake checks

- Confirmed the current database matches the reviewed source checksum.
- Confirmed the standalone replacement Word file matches the copy in the ZIP.
- Confirmed all eleven entries in the supplied handoff manifest match the extracted files.
- Read the Word/Markdown/PDF materials and the seven-page editable ERD.
- Inspected all eleven supplied PNGs; retained ten SLP images and excluded `DB Relationships.png`, which depicts a different fitness database.
- Preserved original bytes when copying project documents, database files, screenshots, diagrams, and archives.

These are packaging and inspection checks. Native Access compilation, workflow tests, and report checks were not executed here.
