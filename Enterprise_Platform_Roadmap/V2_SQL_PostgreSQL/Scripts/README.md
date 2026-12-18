# Scripts | V2 PostgreSQL Verification Automation

This folder holds the PowerShell runners that execute read-only PostgreSQL verification and generate standardized logs and PDF reports.

## Verified runners

| Script | Purpose | Status |
| --- | --- | --- |
| [`01_Run_Module01_Verification.ps1`](01_Run_Module01_Verification.ps1) | Module 01 structural verification and evidence | PASS |
| [`02_Run_Module02_Verification.ps1`](02_Run_Module02_Verification.ps1) | Module 02 portfolio-load verification and evidence | PASS |
| [`03_Run_Module03_Verification.ps1`](03_Run_Module03_Verification.ps1) | Module 03 data-quality verification and evidence | PASS, 18 Dec 2026 |

## Standard execution controls

- Resolves the V2 `Queries`, `Logs`, `Results` and temporary evidence locations.
- Locates PostgreSQL `psql.exe` and invokes the configured verification SQL.
- Captures start/end time, duration, output, exit code and PASS/FAIL status.
- Generates timestamped execution logs and Results PDFs.
- Preserves PostgreSQL informational `NOTICE` messages without treating them as automatic failure; nonzero native exit codes still cause failure.

## Run a completed module

From the `V2_SQL_PostgreSQL` PowerShell terminal:

```powershell
.\Scripts\03_Run_Module03_Verification.ps1
```

**Verified Module 03 execution:** SQL PASS, PDF PASS, Overall PASS; duration **10.092 seconds**, 18 December 2026.

**Security and housekeeping:** Do not store database passwords in runners or GitHub. Local broken/backup Module 01 runners are not part of the published verified inventory. An unused-variable editor warning for `$PsqlOutputLines` does not invalidate the successful recorded execution.

[Back to V2 overview](../README.md)
