# V2 SQL PostgreSQL | Enterprise Banking Stress Testing & Credit Risk Analytics Platform

**Domain:** Banking / Credit Risk / Stress Testing  
**Data:** Synthetic 200,000-record retail and wholesale loan portfolio  
**Status:** Modules 01, 02 and 03 completed, verified and published on GitHub.  
**Evidence verified:** 18 December 2026

## Purpose
This independent portfolio demonstrates the PostgreSQL foundation for an enterprise credit-risk/stress-testing workflow. An existing synthetic dataset from the wider SAS/Python portfolio is used. This track does **not** generate new records, and the work is **not** a production banking implementation.

## Confirmed target
- Database: `banking_stress_testing`
- Schema/table: `stress_testing.enterprise_portfolio_200k`
- CSV and target structure: **20 columns**
- Records: **200,000**; `RETAIL` = **100,000**, `WHOLESALE` = **100,000**
- Loan ID checks: **200,000 distinct**, **0 null**
- Module 02 acceptance: SQL PASS / PDF PASS / Overall PASS, duration **10.696 seconds** (17 Dec 2026)

The data dimensions include customer/loan identifiers, segment, product, region, credit score, income, amount/balance, LTV, DTI, years on book, delinquency, GDP/unemployment/interest variables, PD, LGD, EAD and observed default.

## Current module status
| Module | Implementation | Verification | Published evidence | Status |
| --- | --- | --- | --- | --- |
| 01 - Enterprise portfolio table | `Queries/01_Create_Enterprise_Portfolio_Table.sql` | `Queries/01_Verify_Enterprise_Portfolio_Table.sql` | Logs, PDFs, `Screenshots/Module01_Evidence_Summary.png` | **PASS** |
| 02 - Existing 200K portfolio load | `Queries/02_Load_Enterprise_Portfolio_200K.sql` | `Queries/02_Verify_Enterprise_Portfolio_Load.sql` | Logs, PDFs and two Module 02 screenshots | **PASS** |
| 03 - Enterprise Portfolio Data Validation | `Queries/03_Data_Validation.sql` | Comprehensive data-quality validation with explicit PostgreSQL acceptance assertions | Timestamped execution log, Results PDF and PowerShell automation | **PASS** |


## Module Execution and Validation Summary

### Module 01 - Enterprise Portfolio Table Creation
### Module 02 - Enterprise Portfolio 200K Load Verification
### Module 03 - Enterprise Portfolio Data Quality Validation


## Important Execution Safety and Known Limitations

> **Safety:** The Module 02 loading script uses `TRUNCATE`
> as part of its controlled full-refresh process.
> Do not execute this script for routine validation.
> Use the separate read-only verification SQL instead.
>
> **Known limitation:** The original Module 02 loading script
> contains outdated references to 24 columns and `record_id`.
> The confirmed source CSV and PostgreSQL mapping contain
> 20 columns. These documentation inconsistencies remain
> pending correction.
>
> **Data integrity:** Successful module validation does not
> establish complete row-by-row source-to-target reconciliation.


## Folder guide
- [Documentation](Documentation/): Reference documents, recovery guide and command handbook.
- [Queries](Queries/): SQL DDL, loading script and non-destructive verification scripts.
- [Scripts](Scripts/): Module-specific PowerShell evidence runners.
- [Logs](Logs/): Curated raw PostgreSQL execution logs.
- [Results](Results/): Curated execution result PDFs.
- [Screenshots](Screenshots/): Genuine, successful terminal and reconciliation screenshots.
- [Temp](Temp/): Local intermediate output; not a published evidence source.

## Reproduce completed verification (PowerShell)
Run from `V2_SQL_PostgreSQL` after configuring PostgreSQL access:

```powershell
& "C:\Program Files\PostgreSQL\18\bin\psql.exe" -X -U postgres -d banking_stress_testing -v ON_ERROR_STOP=1 -f ".\Queries\02_Verify_Enterprise_Portfolio_Load.sql"
$LASTEXITCODE
.\Scripts\02_Run_Module02_Verification.ps1
```

Do not disclose passwords or add local source datasets to Git. The SQL acceptance checks establish row totals, portfolio split, loan IDs and structure, **not** a complete row-by-row reconciliation with the CSV.

## Next work
1. Complete and evidence Module 03 business/data-quality checks.
2. Reconcile outdated 24-column/`record_id` comments in the original load script.
3. Add detailed source-to-target row-level reconciliation if required.
4. Continue further V2 stress-testing analysis only after validating its actual implementation.

**Integrity:** All figures refer to a synthetic self-directed professional learning portfolio, not real bank or client results.
