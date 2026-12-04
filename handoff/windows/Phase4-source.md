# Phase 4: Sound Lighting Pros Functional Prototype

*Replacement section for the final report. Insert under the existing Phase 4 heading, replacing only that section. The combined final report, original rubric and original instructor feedback were not supplied; this draft follows the supplied project handoff. Screenshot capture was deferred at the requester’s direction. The marked capture locations are instructions for a future run, not evidence.*

**Prototype reviewed:** SLP_DB_V3.1.accdb, the surviving Microsoft Access recovery baseline. Its uploaded SHA-256 matches the digest recorded in the handoff. Read-only inspection found 24 application tables with 1,102 rows, 33 forms, ten reports, 24 named queries, and five standard VBA modules. No database changes were saved. This document describes the baseline workflow and its verification limits. Native Access compilation, screen inspection, report rendering and workflow testing were not run in the Linux review environment.

## 1. Interface and Navigation Design

The application opens at the main menu by design. From there, staff choose the area that matches their work:

| Area | Work handled |
|---|---|
| Customers and Events | Customer contact and billing details, event information, and feedback |
| Proposals and Orders | Proposal revisions, line items, approval, linked sales orders; the shared package catalog is on the Equipment menu |
| Equipment | Categories, models, individual items, reservations, and package contents where exposed |
| Invoices and Payments | Invoice headers and lines, payment records, and billing inquiries |
| Employees and Scheduling | Employee and contractor records and assignments |
| Deliveries and Outside Rentals | Delivery plans and milestones, suppliers, outside rentals, and their items |
| Administration | Existing account functions and read-only audit review |
| Help | Reference material for operating the prototype |

The visual standard is a navy header with readable white text, blue action controls, and a light form background. Before acceptance, inspect long notes and date fields at normal screen size and verify that the buttons in each area are easy to identify. Where the navigation actions exist, **Back to submenu** returns to the current area, **Main menu** returns to the starting screen, and **Close** exits the current form or report. These are intended behaviors to check, not observations from a live Access session.

**Screenshot capture 1 (pending):** Open the database in Access and capture the main menu on launch. Caption: “The main menu groups staff work by business process.” Capture the existing Login interaction separately only if useful, and never include a password, hash, or salt.

## 2. Functional Prototype Overview

Sound Lighting Pros uses one Access application to connect inquiry, quoting, scheduling, billing, and follow-up. A customer can have related events. A proposal is prepared for an event and contains separate lines, including shared catalog packages where applicable. An approved proposal feeds the manual creation of a linked pending sales order. Approval does not automatically create an order or an invoice in this baseline.

A pending order can be invoiced and a deposit recorded before confirmation. The staff member must check the applicable deposit and payment rules, schedule equipment and personnel, then record delivery, setup and return as the work happens. Remaining billing and customer feedback complete the cycle. These stages are intentionally separate: proposal approval is not order confirmation, and recording a payment is not the same as a payment settling.

The baseline records and their links remain the source of truth. Do not rewrite proposal revisions, accepted prices, payment links, invoice status values, or audit records as part of routine use or recovery. The saved scheduling logic described in the handoff includes a two-hour buffer before and after the event and single-user conflict checks. Native tests must verify conflict rejections and boundary behavior before staff rely on those checks. The existing login opens where the application invokes it; account role labels alone do not establish what each user is authorized to do.

**Screenshot capture 2 (pending):** With a QA record selected, capture a proposal with its line items, followed by the same proposal's linked order. Caption: “Proposal approval and linked order creation are separate steps.”

## 3. User Documentation

### Customer, event, and quote

1. Open **Customers and Events**. Search for the customer first to avoid a duplicate. For a new customer, enter the required contact information, email, phone, and billing address; save and confirm the assigned customer ID.
2. Open the related event from the selected customer when that action is available. Confirm the customer on the event before entering dates. Enter an end time later than the start time and complete the required location and contact fields.
3. In **Proposals and Orders**, select the event and create or open its proposal. Add the intended line items, check quantities, prices, line numbers, and revision, and save. Use the existing package catalog for package lines; do not add the same included components as separate charges unless they are also being sold separately.
4. Review the proposal and approve it only when ready. Create one linked pending order using the existing order form. Reopen the order to confirm the correct proposal is linked. Do not create another order because the first does not appear immediately in an unrefreshed view.

### Invoice, deposit, and fulfillment

1. Open **Invoices and Payments**. Select the correct order, enter the invoice and its lines, review the total, and use a due date on or after the issue date.
2. Record each payment against the correct invoice. Use **Settled** only once funds have settled, enter the settlement date, and supply any required reference. Pending payments must not be used to clear a balance or satisfy the deposit check. Do not enter full card numbers or initiate a real payment as part of testing.
3. Confirm the order only after the applicable deposit requirement is met. Select the correct order and event when reserving equipment and assigning workers. Use the matching item and model, and allow for preparation and return time. Resolve conflicts by changing the schedule or resource, not by bypassing validation.
4. In **Deliveries and Outside Rentals**, reuse the existing delivery record for the order. Enter the required city and planned delivery time. Record actual milestones as they occur and do not enter a signing time earlier than delivery. Resolve an outstanding order balance before completing delivery. V3.1 lists blocked deliveries but the saved form validator does not enforce the block. The handoff includes an unapplied validator patch; do not rely on it until it has been applied and verified. No owner or manager override was found in the inspected delivery-save path.
5. Record any remaining billing against the original linked order and add customer feedback through the related event.

### Saving, correcting, and moving between records

Use **Save record** where provided, then confirm success by returning to the record and checking the key fields. On a bound Access form, navigating away or closing can attempt to save the record; closing a form is not a dependable way to discard edits. Use **Undo changes** before moving away if the current record is still unsaved. Undo should not be relied on to reverse a saved transaction. If validation fails, correct the indicated field and retry rather than creating a replacement record. When opening related records, check that the parent ID or displayed name matches the selected customer, event, order, or invoice. Use **Show all** to clear a filter only when that is the intent; return to the parent before entering a related row.

**Screenshot capture 3 (pending):** Capture the order and invoice showing the linkage, a non-sensitive QA settlement record, and the resulting order or delivery state. Caption: “The order, invoice, and settled payment are recorded separately.”  
**Screenshot capture 4 (pending):** Capture an equipment reservation or worker assignment with identifying QA context and one useful validation response. Caption: “Related records must stay linked to the correct order and event.”

## 4. Reports and Management Information

Open the appropriate report from the corresponding menu or saved report list. Confirm any selected criteria before acting on totals. Use **Report View** for on-screen review and **Print Preview** to check the output separately. A Close control, if present and tested, is for the interactive view; it should not appear in the printed or PDF report. An unexpected parameter prompt, clipped total, or extra blank page should be logged with the report name and view.

| Saved report | Management use |
|---|---|
| CustomerBillingSummary | Compare amounts billed by customer. This report does not measure settled collections or outstanding balances. |
| CustomerFeedback | Review customer feedback and identify areas for service follow-up. Individual responses are qualitative evidence, not a representative performance score. |
| Delivery | Review planned and recorded delivery work and investigate orders with missing or late milestones. |
| EquipmentItem | Inspect the item-level inventory register before allocating or reviewing stock. A listed item is not necessarily available for a particular time. |
| EquipmentReservation | See which equipment has been reserved and for which time window; use the reservation records alongside the scheduling checks. |
| EquipmentUtilization | Compare Confirmed or Returned reserved hours for the current month against inventory units × calendar hours. The query already scales the result to 0–100; it is not measured physical usage. |
| Event | Review event dates and details to coordinate upcoming work. Use linked scheduling records for staffing or inventory commitments. |
| Invoice | Review invoice identifiers, billing dates and saved status. Use invoice lines and InvoiceBalances when you need charges or collections. |
| WorkerAssignment | Review crew assignments and coverage for scheduled work. Confirm availability and overlaps through the booking workflow. |
| InvoiceBalances | Compare invoice totals, settled payments and amounts still due. Use its calculated balance for reconciliation; compare with the separate status on the invoice record. |

The read-only reconciliation confirmed a $1,160 balance on SLP-2026-1001 despite its saved “Partially paid” status, a $320 balance on SLP-2026-1002 despite its saved “Unpaid” status, and a zero balance on SLP-2026-1000, marked “Paid.” The first two labels should not be used to infer how much was collected. Reconcile the balance against linked lines and settled payments rather than rewriting the accepted records. Native report totals and rendering still need verification.

**Screenshot capture 5 (pending):** Capture InvoiceBalances in Report View and Print Preview using the same filters. Caption: “Invoice charges and settled payments are compared to calculate the amount due.” Capture additional report views for each report that is changed, including a last-page check where applicable.

## 5. Test Plan and Results (TC-01 through TC-12)

Use the companion test worksheet for preconditions, inputs, boundaries, expected behavior, and evidence. The twelve native application results are **Not run**. The full acceptance run and screenshots were deferred at the requester’s direction. Earlier team-reported passes are not independent evidence for this version. Recovery checksum and read-only inspection results are separate from native test execution.

Native verification should begin with a separate QA copy of the candidate on full Windows Microsoft Access. Use a unique prefix for test records and record generated IDs. Capture the Access version, candidate checksum, test date, exact actual behavior, and evidence before recording Pass, Fail, Not run, or Blocked. No test records belong in the delivered database. Recheck existing data after any repair.

The final test record should cover customer creation, the manual proposal-to-order workflow, both date validations, delivery requirements and milestones, unpaid and paid delivery paths, settled-payment integrity, duplicate delivery prevention, the override requirement and any actual enforcement, and invoice dates. Also verify equipment and worker conflicts, item/model matching, the booking buffer, parent-filtered navigation, existing login, and all ten reports in both views. Do not mark an unmet or unverified rubric requirement complete; reconcile exact requirement IDs if the original rubric becomes available.

## 6. Implementation Recommendation

Begin with a controlled pilot on a backed-up copy in a full Windows Access environment. Assign one owner to check pricing, payment and invoice reconciliation, and booking conflicts. Have a small group run one order from customer entry through billing and feedback. Pause rollout if payment or delivery controls, linked records, or printed totals do not match the approved workflow.

Train staff on the actual menus, when to save and undo, how to check the selected parent, and how to distinguish approval, deposit, order confirmation, and a settled payment. Keep a short written guide and define who resolves exceptions. Confirm the business policy for an unpaid-delivery override before changing the prototype. The shared-password interaction and role labels do not establish complete role-based security, and single-user conflict checks do not establish concurrent booking safety.

Keep versioned backups with a known restore location and test restoring a copy before expansion. Before wider use, compile the VBA project, run the acceptance worksheet and report checks, and obtain the business owner's review. Expand beyond a controlled pilot only after access controls, concurrent use, backup and recovery, and the business rules that staff depend on have been verified.

*AI-assistance disclosure draft, if required: AI assisted with checksum and static database review, drafting unapplied VBA and SQL repairs, documentation, and preparation of the acceptance worksheet. The project owner's existing design decisions and records were preserved. Static inspection and checksum checks do not establish native Access behavior. Record any human-run checks or later implementation with their actual evidence.*
