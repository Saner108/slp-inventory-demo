# V3.1 recovery: change log and evidence

## Preserved baseline
Original `SLP_DB_V3.1.accdb`: 3,538,944 bytes, Access V2010 format. SHA-256:
`e3933b1ce3f999149d99fb2364bd223c5a67d9a5e871a07a7fad1552edf12800`.
Verified at intake and again before packaging. Opened with a read-only database reader. No saved database objects or records were changed. There is no replacement database in this handoff.

The catalog matched 24 business tables, 33 saved forms, 10 saved reports, 24 named user queries, 5 standard modules, and 1,102 business-table rows. The reader found 27 enforced application relationships. The internal VBA directory yielded 30 code streams: 5 standard modules and 25 form modules. Inspection included saved query SQL, table/field rules and indexes, selected forms' persisted control/macro text, report blob metadata/strings, and recovered VBA. Static evidence does not prove rendering, correct runtime execution, or compile success.

| Table | Rows | Table | Rows |
|---|---:|---|---:|
| AppSetting | 4 | AuditEvent | 1 |
| Customer | 4 | CustomerFeedback | 1 |
| Delivery | 3 | EquipmentCategory | 27 |
| EquipmentItem | 700 | EquipmentModel | 273 |
| EquipmentReservation | 9 | Event | 3 |
| ExternalRental | 1 | ExternalRentalItem | 1 |
| Invoice | 3 | InvoiceLine | 11 |
| Package | 3 | PackageEquipment | 10 |
| Payment | 4 | Proposal | 4 |
| ProposalLine | 14 | SalesOrder | 3 |
| Supplier | 2 | UserAccount | 6 |
| Worker | 6 | WorkerAssignment | 9 |

## Findings and unapplied changes
| Object or behavior | Observed in V3.1 | Disposition |
|---|---|---|
| Main menu and Login | StartupForm is `frmSLP3_Main`. Main contains the login-opening macro; Login has a password-checking control macro targeting Administration. | Intentional. Verify the actual click path; do not replace login or infer per-user authorization. No sensitive settings or auth source reproduced. |
| Save and related navigation | Delivery uses shared Save/New/Undo/Search/Show all expressions. Its form class calls `SLPValidate` from BeforeUpdate. Sales Order has a persisted related-delivery expression; `SLPRelated` builds a key filter and passes a parent argument. | Implemented, not natively verified. Check both positive and negative saves through the actual UI. |
| Proposal/order/package | Unique order index on ApprovedProposalID; related order/line links; manual flow. Package screens are on Equipment; the saved Proposals submenu has neither package shortcut. | Add two shortcuts in that submenu without duplicating tables or components. Optional UI improvement, not a rebuilt menu. |
| Dates and delivery uniqueness | Table rules enforce Event end > start, Reservation end > start, Invoice due ≥ issue; required DeliveryCity, PlannedDeliveryAt, OrderID and unique Delivery.OrderID. Payment rule requires SettledAt when Settled and any populated SettledAt not earlier than InitiatedAt. | Implemented in metadata, behavior not yet tested. No schema change proposed. |
| Delivery milestones and unpaid order | Existing rule requires a DeliveredAt when SignedAt exists, but does not compare the two times. No Delivery branch in the shared save validator; no unpaid completion check there. The saved unpaid query only lists undelivered orders with positive balance. | Unapplied: add Delivery validation for signature chronology and the first delivery timestamp (or different destination order). Reuses the existing order-balance query. No new privilege or milestone sequence. |
| Order settled payments | `qryOrderPaid` requires a timestamp and excludes Failed/Refunded/Void, but not Pending. The schema allows Pending with a populated timestamp. Invoice reporting uses Settled status. | Unapplied: require both Settled and timestamp in the order query; update the matching builder literal without running the builder. |
| Deposit and booking | Static validator checks approved proposal, non-void invoice and settled deposit for confirmed/completed order; checks active workers, overlaps, model/package compatibility and two-hour preparation/return buffer on committed reservations. | Implemented in code, native behavior unverified. Not a concurrent lock. |
| Help | Persisted Help still refers to four representative reports and approximate classroom testing. | Unapplied: replace the existing Help label with practical workflow text and check fit. |
| Reports | All ten persisted report blobs contain a Report Header and Page Footer marker. No matching Close button or business-title caption was found in these strings. Report visual controls/visibility require Design View confirmation. | Retain sections/sources; follow per-report header, button, layout and export checklist; no visual change claimed. |
| Manager/owner unpaid override | No approval rule supplied and no delivery override found in the inspected save path. Login macro context is not by itself an authorization design for the action. | Unresolved. Do not implement an override until policy and authoritative identity context are specified. Do not use role labels as evidence. |

No inventory status, rates, billing flags, proposal revisions, payment links or audit history were changed. No final report, original rubric, original feedback or slide deck was attached. No external messages or payments were sent.

## Independently reconciled billing
Using the saved invoice-line calculation (sum line totals rounded to cents including billed tax) and Payment rows with Settled status linked by InvoiceID:

| Invoice | Billed | Settled | Outstanding | Saved invoice status |
|---|---:|---:|---:|---|
| SLP-2026-1001 | $1,160.00 | $0.00 | $1,160.00 | Partially paid |
| SLP-2026-1002 | $900.00 | $580.00 | $320.00 | Unpaid |
| SLP-2026-1000 | $800.00 | $800.00 | $0.00 | Paid |

The first two labels differ from the calculations and remain as accepted. The $450 Pending payment was excluded. Independently computed approved-proposal order totals also match billed values for these three orders; the two unpaid deliveries correspond to orders 1 and 2 from the saved formula and records. In other fixtures, order balance is proposal-based and invoice balance is invoice-line-based; they need not match. These are read-only calculations, not an Access query run or proof that the form rejects completion.

The saved utilization query clips eligible Confirmed/Returned reservations to the current month, divides by inventory units × 24 × number of days, and multiplies by 100. A value of 1.1111 means 1.1111%, not 111.11%. It measures reserved time against theoretical capacity, not revenue or actual equipment usage. The customer summary query reports billed totals, not cash receipts or aged receivables.

## Final offline checks
The input checksum remained unchanged. The source insertion point, existing handler call, and saved builder literal were checked against recovered VBA. The order-payment SQL was evaluated in a small independent SQLite fixture: a timestamped Pending row, an undated Settled row, and a Refunded row were excluded, with only dated Settled payments included across linked invoice rows. This checked the predicate, not Access SQL execution, compilation, an applied change, or any of TC-01 through TC-12. The requester deferred native acceptance testing and application screenshot capture.
