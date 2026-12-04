# Sound Lighting Pros — Systems Analysis and Design

A BAIS 3350 team project connecting customers, events, proposals, orders, equipment, staffing, delivery, and billing in Microsoft Access. The repository includes the surviving application, project documentation, design references, screenshots, and a targeted Windows repair handoff.

## Start here

| File or folder | Purpose |
|---|---|
| **[SLP_DB_V3.1.accdb](SLP_DB_V3.1.accdb)** | Current recovery baseline; open a working copy in full Microsoft Access for Windows |
| [Windows apply instructions](handoff/windows/WINDOWS-APPLY.md) | How to apply the proposed query, validation, Help, and interface changes |
| [Phase 4 — Word](handoff/windows/SLP_Phase4_Replacement.docx) / [PDF](handoff/windows/SLP_Phase4_Replacement.pdf) / [Markdown](handoff/windows/Phase4-source.md) | Current replacement section for the final report; screenshot capture and native testing remain pending |
| [TC-01 through TC-12](handoff/windows/TC-01-to-TC-12-worksheet.md) | Acceptance procedures and boundaries; all native cases are currently **Not run** |
| [Change log](handoff/windows/CHANGELOG.md) | Inspected evidence, proposed repairs, and their limits |
| [Complete handoff ZIP](downloads/SLP_V3.1_Windows_Handoff.zip) | Original supplied handoff, preserved unchanged; the ZIP does **not** contain the database |
| [Screenshots](docs/screenshots/README.md) | Ten supplied SLP interface/report images with descriptive filenames |
| [Case and ERD](docs/reference/README.md) | Assignment source and the editable seven-page design model |
| [Historical material](archive/README.md) | Earlier Phase 4 documents and database versions |

![Sound Lighting Pros main menu](docs/screenshots/main-menu.png)

The screenshot is a supplied November 2026 reference, not evidence of a new test run or an applied Windows repair.

## Current database: V3.1 recovery baseline

The supplied V3.1 file was last modified November 24, 2026. It is the closest surviving copy to the later final database; the missing final file has not been recovered. The database was inspected without saving changes.

| Saved content | Count |
|---|---:|
| Application tables | 24, including AppSetting |
| Rows across application tables | 1,102, including four application settings |
| Forms | 33 |
| Reports | 10 |
| Named user queries | 24 |
| Standard VBA modules | 5 |
| Equipment items / models / categories | 700 / 273 / 27 |

The application opens at **Main Menu by design**. Preserve the existing Administration/Login interaction. Proposal approval and creation of its linked pending order are separate steps. Package records remain in the shared equipment catalog. The owner's accepted inventory values, rates, payment links, invoice status labels, and audit history have not been rewritten.

## Application and reports

The saved screens cover customer and event information, proposal revisions and lines, sales orders, equipment categories/models/items, reservations, packages and contents, employees and contractors, assignments, suppliers and outside rentals, delivery milestones, invoices, payments, accounts, audit records, and Help.

The ten saved reports are CustomerBillingSummary, CustomerFeedback, Delivery, EquipmentItem, EquipmentReservation, EquipmentUtilization, Event, Invoice, WorkerAssignment, and InvoiceBalances. Their management uses are described in the [Phase 4 section](handoff/windows/Phase4-source.md#4-reports-and-management-information).

## What is verified and what remains

- The V3.1 source checksum matches the inspected recovery baseline. The supplied handoff's manifest and the duplicate Word document were checked for consistency.
- Saved records, object inventory, source definitions, and billing arithmetic were inspected. This does not establish VBA compilation, actual screen behavior, or report layout in Access.
- The files under [Windows-patches](handoff/windows/Windows-patches/) are **unapplied**. They propose a stricter settled-payment query, delivery-save validation, and revised Help text. The instructions also cover package shortcuts and report presentation.
- **TC-01 through TC-12 have not been run against an updated candidate.** Older reported passes remain historical, not new evidence. Owner/manager override behavior is unresolved in the handoff.
- The replacement Phase 4 document is a draft with capture instructions rather than embedded screenshots. The combined final report and final requirements traceability matrix are not included in this update.

Use the [recovery status](docs/RECOVERY_STATUS.md) and [Windows handoff](handoff/windows/README.md) when continuing. Keep the original, candidate, and QA database copies separate. Do not run the whole-form or balance-query builders as a shortcut for applying individual repairs.

## Existing inventory preparation files

[SLP_Equipment_Inventory_700_Separated.xlsx](SLP_Equipment_Inventory_700_Separated.xlsx), [data/](data/), and [INVENTORY_PREPARATION.md](INVENTORY_PREPARATION.md) remain unchanged. They describe earlier inventory staging and are **not synchronized V3.1 exports**. Do not import them over current transaction records or assume their barcode/serial values match V3.1.

[SLP_DB_V2.52.accdb](SLP_DB_V2.52.accdb) and [SLP_DB_V2.accdb](SLP_DB_V2.accdb) remain available at their existing paths for reference. The separate older upload branch is not the source for the V3.1 file published here.

## Integrity and provenance

V3.1 is 3,538,944 bytes. Its SHA-256 is:

```text
e3933b1ce3f999149d99fb2364bd223c5a67d9a5e871a07a7fad1552edf12800
```

[SHA256SUMS](SHA256SUMS) records the files added or updated in this recovery upload, except the checksum file itself. The original handoff also has its own [manifest](handoff/windows/MANIFEST.sha256).

This is an academic systems-analysis project using sample records, not a deployed business application or verified operational inventory. AI assisted with inspection, consistency checking, code/document drafting, and project packaging. Proposed changes and static checks are distinguished from executed Access tests; no real payments, approvals, or emails are established by these records.
