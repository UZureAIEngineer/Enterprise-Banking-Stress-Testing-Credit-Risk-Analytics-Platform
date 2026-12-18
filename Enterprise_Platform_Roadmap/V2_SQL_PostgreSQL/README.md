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

## Module Execution and Validation Summary

The following sections summarize the completed verification work for Modules 01-03. All results refer to a self-directed project using a synthetic 200,000-record banking portfolio. Each module has separate SQL, PowerShell execution, log and PDF evidence. A PASS reflects the checks actually implemented; it is not a certification of regulatory compliance or complete source-to-target equality.

### Module 01 - Enterprise Portfolio Table Creation

**Purpose:** Establish the PostgreSQL table and verify its structure before downstream portfolio validation.

**Implementation:** [`01_Create_Enterprise_Portfolio_Table.sql`](Queries/01_Create_Enterprise_Portfolio_Table.sql)

**Verification:** [`01_Verify_Enterprise_Portfolio_Table.sql`](Queries/01_Verify_Enterprise_Portfolio_Table.sql)

**Validation coverage:**
- Database and execution context.
- Presence of the `stress_testing` schema and `enterprise_portfolio_200k` table.
- Column definitions, types and nullability.
- Primary-key, unique and CHECK constraints as defined in PostgreSQL.
- Existing indexes.
- Current row count for context; Module 02 owns formal load reconciliation.

**Confirmed result:** Module 01 SQL, PDF and overall execution statuses were PASS. The table structure was verified non-destructively. The target has 20 columns; no table recreation or data reload was required for verification.

**Execution evidence:**
- PowerShell runner: [`01_Run_Module01_Verification.ps1`](Scripts/01_Run_Module01_Verification.ps1)
- Successful result PDF: [`01_Create_Enterprise_Portfolio_Table_Results_20261215_101003.pdf`](Results/01_Create_Enterprise_Portfolio_Table_Results_20261215_101003.pdf)
- Screenshot: [`Module01_Evidence_Summary.png`](Screenshots/Module01_Evidence_Summary.png)
- Supporting raw logs: [`Logs/`](Logs/)

**Limitation:** Structural verification confirms the inspected schema and database objects, not the accuracy of credit-risk calculations or complete source-file reconciliation.

### Module 02 - Enterprise Portfolio 200K Load Verification

**Purpose:** Verify the existing synthetic 200,000-row portfolio in PostgreSQL without running the full-refresh load again.

**Implementation:** [`02_Load_Enterprise_Portfolio_200K.sql`](Queries/02_Load_Enterprise_Portfolio_200K.sql)

**Verification:** [`02_Verify_Enterprise_Portfolio_Load.sql`](Queries/02_Verify_Enterprise_Portfolio_Load.sql)

**Validation coverage and observed results:**

| Acceptance check | Expected | Observed | Status |
| --- | ---: | ---: | --- |
| Total records | 200,000 | 200,000 | PASS |
| Retail records | 100,000 | 100,000 | PASS |
| Wholesale records | 100,000 | 100,000 | PASS |
| Unexpected portfolio types | 0 | 0 | PASS |
| Distinct loan IDs | 200,000 | 200,000 | PASS |
| Null loan IDs | 0 | 0 | PASS |
| Target table columns | 20 | 20 | PASS |

**Confirmed execution:** 17 December 2026. SQL PASS, PDF PASS and Overall PASS. Automated execution duration: **10.696 seconds**. Explicit SQL acceptance assertions completed successfully.

**Execution evidence:**
- PowerShell runner: [`02_Run_Module02_Verification.ps1`](Scripts/02_Run_Module02_Verification.ps1)
- Successful raw log: [`02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt`](Logs/02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt)
- Successful result PDF: [`02_Load_Enterprise_Portfolio_200K_Results_20261217_133717.pdf`](Results/02_Load_Enterprise_Portfolio_200K_Results_20261217_133717.pdf)
- Screenshots: [`Module02_Evidence_Summary.png`](Screenshots/Module02_Evidence_Summary.png) and [`Module02_Portfolio_Reconciliation.png`](Screenshots/Module02_Portfolio_Reconciliation.png)

**Safety and limitations:** The original load SQL includes `TRUNCATE` for a controlled full refresh. It must not be executed for routine verification. Its legacy comments refer to 24 columns and `record_id`, whereas the confirmed CSV and `\copy` mapping use 20 columns. The successful verification checks do not prove row-by-row equality with the source CSV.

### Module 03 - Enterprise Portfolio Data Quality Validation

**Purpose:** Apply broader data-quality and credit-risk variable controls to the existing portfolio, with mandatory acceptance checks that raise a PostgreSQL exception on failure.

**Implementation and verification:** [`03_Data_Validation.sql`](Queries/03_Data_Validation.sql)

**Validation coverage:**
- Total portfolio size and Retail/Wholesale distribution.
- Customer/loan identifier checks and critical NULL checks.
- Product, region and delinquency distributions.
- Credit-score range and financial-value consistency.
- LTV, DTI and years-on-book ranges.
- GDP growth, unemployment and interest-rate ranges.
- PD and LGD ranges.
- EAD versus outstanding-balance reconciliation.
- Observed-default distribution and portfolio summary statistics.
- Final Step 17 acceptance assertions, including explicit exception-based failure handling.

**Confirmed execution:** On **18 December 2026**, the enhanced SQL reported `MODULE 03 ACCEPTANCE: PASS (200000 records)` and completed with PostgreSQL exit code `0`. The automated PowerShell runner also reported **SQL PASS / PDF PASS / Overall PASS**.

| Execution metric | Verified value |
| --- | --- |
| Validated records | 200,000 |
| Start time | 18 Dec 2026, 15:49:55.348 IST |
| End time | 18 Dec 2026, 15:50:05.441 IST |
| Duration | 10.092 seconds |
| SQL / PDF / Overall | PASS / PASS / PASS |

**Execution evidence:**
- PowerShell runner: [`03_Run_Module03_Verification.ps1`](Scripts/03_Run_Module03_Verification.ps1)
- Successful raw log: [`03_Data_Validation_Log_20261218_154955.txt`](Logs/03_Data_Validation_Log_20261218_154955.txt)
- Successful result PDF: [`03_Data_Validation_Results_20261218_154955.pdf`](Results/03_Data_Validation_Results_20261218_154955.pdf)
- Screenshot: [`Module03_Evidence_Summary.PNG`](Screenshots/Module03_Evidence_Summary.PNG) (captured and staged for the next documentation commit; not yet confirmed published)

**Interpretation and limitations:** PASS establishes that the configured mandatory rules succeeded for this synthetic dataset. The current rule treats duplicate customer IDs as failures; that is a portfolio-specific assumption requiring review before applying it to real lending data, where a customer may hold multiple loans. Distribution and summary queries provide analytical context; they do not necessarily constitute independent acceptance assertions. This module does not prove regulatory model approval, production readiness or full source-to-target row-level equality.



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
