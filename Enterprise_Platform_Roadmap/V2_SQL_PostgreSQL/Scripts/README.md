# Scripts | V2 PostgreSQL evidence automation

## Tracked PowerShell runners
- `01_Run_Module01_Verification.ps1`: Executes Module 01 read-only SQL verification; creates raw logs and result PDFs.
- `02_Run_Module02_Verification.ps1`: Executes Module 02 portfolio acceptance assertions and creates the same standardized evidence files.

Both scripts run from the V2 `Scripts/` directory but resolve sibling folders under the **V2 root** (Queries, Logs, Results, Screenshots and Temp). They detect the PostgreSQL client and capture start/end time, duration, SQL exit code, and PDF status.

## Usage
Open a PowerShell terminal in `V2_SQL_PostgreSQL`:

```powershell
.\Scripts\01_Run_Module01_Verification.ps1
.\Scripts\02_Run_Module02_Verification.ps1
```

Enter database credentials only into the authorized authentication prompt; never save secrets in scripts or Git.

## Reporting and known editor warning
- The `NOTICE` issued by Module 02's SQL is informational; it must not be confused with a nonzero `psql` exit code. The runner's native process handling accounts for this.
- VS Code's PSScriptAnalyzer may warn that `$PsqlOutputLines` was assigned but not referenced. The successful runner was not changed just to silence that non-blocking warning.
- The copied Module 01 Git/broken backup scripts are **local recovery copies**, not part of the published runner inventory.

[Back to V2 overview](../README.md)
