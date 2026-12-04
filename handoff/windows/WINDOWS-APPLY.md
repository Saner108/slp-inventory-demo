# Apply the targeted repairs in Microsoft Access for Windows

## 1. Prepare and record
Copy the closed original to `SLP_DB_V3.1_Candidate.accdb`. Check the pre-edit hash against README. Work in a local copy, not a synced share. Check that the application tables are local before enabling trusted code; enable only this known file under your organization's normal procedure. Open normally and check startup remains the main menu. Before editing, use the VBA editor (Alt+F11), Debug > Compile, and record any pre-existing error without changing modules blindly. Close object tabs before editing their definitions. Keep a log with Access edition/build, date, operator, and exactly which objects were saved.

## 2. Fix the order payment calculation
1. Open existing saved query `qryOrderPaid` in Design View, then SQL View. Copy its original SQL to your private rollback notes.
2. Replace the SQL with `Windows-patches/qryOrderPaid.sql`; save under the same name. Confirm join, grouping and output aliases are unchanged and the criteria require both Settled status and non-null SettledAt.
3. In standard module `Module1`, change only the indicated SQL literal in `BuildBalanceQueries` per the supplied text file. Do not run the builder. Do not edit `qryOrderTotal`, `qryOrderBalance` or `qryDeliveryBlockedUnpaid`.
4. Order balance is based on the approved proposal total; invoice balance uses billed lines. A pending payment with a date must not reduce the order balance. Do not edit saved payment or invoice rows to check this; leave fixture-based testing to a QA copy.

## 3. Fix the delivery save path
1. In the VBA editor open `modSLPForms`, then `Public Function SLPValidate`. Confirm its own select block has a SalesOrder case followed by Payment and no Delivery branch. If it differs, reconcile instead of inserting twice.
2. Paste only the new `Case "Delivery"` from `Windows-patches/Delivery-SLPValidate-insert.txt` immediately before that function's Payment case. Leave the existing function declarations and other cases in place.
3. Inspect `frmSLP3_Delivery` in Design View: Before Update should show **[Event Procedure]**, whose handler must still call `Cancel = Not SLPValidate(Me)`. Preserve that handler. Compile and save. If compile fails, record the exact error and roll back the inserted branch rather than hand over a broken file.
4. The patch covers the bound form's first nonblank DeliveredAt or reassignment of a delivered row to a different order, and rejects SignedAt earlier than DeliveredAt. It does not add a manager override or force a new milestone order. If you find another UI action that writes delivered timestamps without the bound form, inspect and handle that path separately before relying on the rule. Direct table edits are not covered by a form validator.

## 4. Menus and Help
- In `frmSLP3_Proposals`, copy the visual style of an existing navigation button; if space allows add Packages and Package contents as standalone links, not parent-filtered views. Set their On Click expression to `=SLPOpen("frmSLP3_Package")` and `=SLPOpen("frmSLP3_PackageEquipment")`. Confirm unique names, spare width, tab order, no copied embedded action, and leave the Equipment menu unchanged.
- In `frmSLP3_Help`, replace the stale `lblHelp` caption with the supplied text. Widen/tall enough to fit, or split into smaller existing-style labels if needed. Keep existing Back navigation. Wording about rejecting unpaid completion applies only after the validator fix is saved.

## 5. Repair reports individually, not with a builder
Open each named saved report in Design View. Record existing Record Source, grouping, filters, page width/orientation and formatting before changing the design. All ten have a stored Report Header marker; adjust the existing header rather than adding another. Add **Sound Lighting Pros**, the descriptive title and one short purpose line. Keep headings in the page header where appropriate, align values, preserve grouping and totals, and use restrained alternating shading in Detail. Use native Page Setup; report width plus margins must fit the selected paper. Preview long address and note rows separately.

| Report | Suggested purpose line |
|---|---|
| CustomerBillingSummary | Compare billed totals by customer. |
| CustomerFeedback | Review event ratings and comments. |
| Delivery | Review locations and delivery milestones. |
| EquipmentItem | Review asset condition and service records. |
| EquipmentReservation | Review equipment booking windows and status. |
| EquipmentUtilization | Compare reserved hours with monthly capacity. |
| Event | Review event times, venues and instructions. |
| Invoice | Identify invoices, due dates and stored status. |
| WorkerAssignment | Review event staffing and scheduled hours. |
| InvoiceBalances | Track billed totals, settled receipts and balances. |

For Close, add a command button to the upper-right of the Report Header if supported. Use an embedded **CloseWindow** action targeting the named report (with Save = No), and set the control's **Display When** to **Screen Only** where supported. [Microsoft's DisplayWhen documentation](https://learn.microsoft.com/en-us/previous-versions/office/developer/office-2003/aa195851%28v%3Doffice.11%29) describes screen-only visibility. Verify actual behavior in the installed Access build, not just the property. If unavailable or unreliable, leave the control off and use the normal Access tab close; do not ship a button that prints. In Report View verify on-screen fit and close behavior, and separately use Print Preview for width, controls, headings, page breaks and unexpected parameter prompts. Leave existing footers and their page expressions intact unless clearly broken. Prefer a fixed decimal display for UtilizationPercent with a header labeled “Utilization (%)”; don't apply the built-in Percent format to this already-scaled value. Keep all original sources and calculations.

## 6. Stop and preserve
Compile again once the VBA edits are saved. Close Access and record the candidate hash. Keep the original and any backups unchanged. The latest scope skips the full TC execution and screenshots; report this as a candidate, not an acceptance-tested Final. Before any later acceptance run, verify the original's hash, use a fresh QA copy, and compare final records and relationships to the baseline after native verification.
