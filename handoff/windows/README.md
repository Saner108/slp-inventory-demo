# Sound Lighting Pros | Windows handoff

**Open this attachment in desktop Access for Windows:** `SLP_DB_V3.1.accdb`, the original file you uploaded. Do not edit that original. No updated database is included; this computer did not have Windows Access, an existing Windows VM, or a licensed Access installation. The provided patch files have not been imported. At your direction we skipped the full acceptance test run and screenshot capture.

**What to open first:** `WINDOWS-APPLY.md` is the change procedure. `CHANGELOG.md` separates inspected evidence from proposed changes. The Phase 4 document is an editable replacement, not an edited combined report. Insert it under the Phase 4 heading when ready. The TC worksheet is retained for later, marked Not run.

**Expected launch:** The main menu, not Login. Administration keeps the existing Login path. Do not run the form or balance query rebuilders.

**Keep three copies:** the uploaded original, a separately named Windows candidate for edits, and a QA copy if testing later. With Access closed, verify the original from PowerShell:

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\SLP_DB_V3.1.accdb'
```

Expected SHA-256: `e3933b1ce3f999149d99fb2364bd223c5a67d9a5e871a07a7fad1552edf12800`.

**Next concrete step:** Open a copy named `SLP_DB_V3.1_Candidate.accdb` in full desktop Access, apply the saved query and VBA edits per `WINDOWS-APPLY.md`, and compile. Do not rename it Final or report native cases as passed without evidence. Do not install a new VM, buy a license, or enable macros globally just to use this package.
