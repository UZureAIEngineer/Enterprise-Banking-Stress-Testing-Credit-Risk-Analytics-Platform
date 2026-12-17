# V2_SQL_PostgreSQL | Enterprise Banking Stress Testing & Credit Risk Analytics Platform


## Purpose and scope

V2 demonstrates how an existing *synthetic* enterprise credit portfolio can be represented, loaded and verified in PostgreSQL, providing a foundation for subsequent credit-risk and stress-testing analytics. It reuses the portfolio file shared across the project's SAS/Python work; **V2 does not itself generate the underlying portfolio**.

This is a **self-directed portfolio implementation**, not a production banking system or client delivery. The current completed scope is database structure and portfolio-load verification, **not** completed stress-scenario modelling, regulatory approval or full source-to-target row-level reconciliation.


**Track:** V2 SQL / PostgreSQL  
**Domain:** Banking, credit risk and stress testing  
**Data:** Synthetic retail and wholesale loan portfolio (200,000 rows)  
**Status:** Modules 01 and 02 verified; Module 03 data-quality validation is the next work item.  
**Evidence snapshot:** 17 December 2026


## Confirmed database design

| Attribute | Value |
| --- | --- |
| Database | `banking_stress_testing` |
| Schema | `stress_testing` |
| Table | `enterprise_portfolio_200k` |
| Source file | `../V5_Statistical_Risk_Modelling/DATA/enterprise_portfolio_200k.csv` |
| Actual CSV / target columns | 20 / 20 |
| Expected portfolio | 200,000 rows: 100,000 RETAIL and 100,000 WHOLESALE |
| Verification method | Read-only SQL assertions called via `psql` and a PowerShell evidence runner |

The **actual** CSV/target mapping uses these 20 fields, in the CSV order: 

`customer_id`,
`loan_id`, 
`portfolio_type`, 
`product_type`, 
`region`, 
`credit_score`,
`annual_income`, 
`loan_amount`,
`outstanding_balance`, 
`ltv`,
`dti`,
`years_on_book`, 
`delinquency_bucket`,
`gdp_growth_rate`,
`unemployment_rate`, 
`interest_rate`,
`pd`, 
`lgd`, 
`ead`, 
`observed_default`.


> **Script maintenance note:** The header and acceptance commentary in `02_Load_Enterprise_Portfolio_200K.sql` contain legacy references to 24 source columns, 20/24 target columns, and `record_id`. These are inconsistent with the confirmed 20-column CSV and table. The live `\copy` column list matches the actual 20-field CSV. Correct the outdated *documentation and nonexecuting checks* in the original load script before using it as a maintained full-refresh utility; do not infer the existence of `record_id` from its old comments.

## Module status

| Module | Implementation | Verification | Evidence | Status |
| --- | --- | --- | --- | --- |
| 01 - Enterprise portfolio table | Existing table creation SQL | Non-destructive schema/table/constraint/index checks | Timestamped log and PDF | **PASS**, published |
| 02 - Enterprise portfolio 200K load | Existing psql `\copy` full-refresh script | Non-destructive row count, segment distribution, loan ID and structure assertions | Timestamped log and PDF | **PASS**, published |
| 03 - Data validation | `03_Data_Validation.sql` exists | Detailed rule execution/evidence not yet confirmed | Pending | **Pending** |

Module 02's **verification** does not execute the original full-refresh script. The original `02_Load_Enterprise_Portfolio_200K.sql` contains `TRUNCATE` and must **not** be run as a routine validation job.

## Module 02 verified acceptance results

| Check | Expected | Observed | Status |
| --- | ---: | ---: | --- |
| Total rows | 200,000 | 200,000 | PASS |
| Retail rows | 100,000 | 100,000 | PASS |
| Wholesale rows | 100,000 | 100,000 | PASS |
| Unexpected portfolio types | 0 | 0 | PASS |
| Distinct loan IDs | 200,000 | 200,000 | PASS |
| Null loan IDs | 0 | 0 | PASS |
| Table columns | 20 | 20 | PASS |

All assertions succeeded in the completed Module 02 verification. Successful evidence-run summary: **Overall PASS / SQL PASS / PDF PASS**, 17 December 2026, 13:37 IST, duration **10.696 seconds**. This proves the listed acceptance checks for that run, not byte-for-byte source CSV equivalence or every credit-risk data-quality rule.

## Repository contents

| Folder | Purpose |
| --- | --- |
| [`Queries/`](Queries/) | Original table/load SQL and dedicated read-only verification SQL |
| [`Scripts/`](Scripts/) | PowerShell wrappers for PostgreSQL execution, errors, timing, logging and PDF creation |
| [`Logs/`](Logs/) | Selected execution evidence logs; additional local runs may be excluded by `.gitignore` |
| [`Results/`](Results/) | Selected successful execution PDFs |
| [`Documentation/`](Documentation/) | Recovery/reference documentation; module-specific guides are to be expanded |
| [`Screenshots/`](Screenshots/) | Evidence landing folder; module screenshots are not yet confirmed as published |
| `Temp/` | Local temporary HTML and other intermediate outputs; not a published evidence requirement |

### Key verified files

- Module 01: [`01_Verify_Enterprise_Portfolio_Table.sql`](Queries/01_Verify_Enterprise_Portfolio_Table.sql), [`01_Run_Module01_Verification.ps1`](Scripts/01_Run_Module01_Verification.ps1)
- Module 02: [`02_Verify_Enterprise_Portfolio_Load.sql`](Queries/02_Verify_Enterprise_Portfolio_Load.sql), [`02_Run_Module02_Verification.ps1`](Scripts/02_Run_Module02_Verification.ps1)
- Module 02 execution log: [`02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt`](Logs/02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt)
- Module 02 result PDF: [`02_Load_Enterprise_Portfolio_200K_Results_20261217_133717.pdf`](Results/02_Load_Enterprise_Portfolio_200K_Results_20261217_133717.pdf)

## Running completed read-only checks (Windows PowerShell)

**Prerequisites:** PostgreSQL server and client installed, local DB available, access authorized. The tested machine located `psql.exe` under `C:\Program Files\PostgreSQL\18\bin\`. Adjust the executable path to your installation. Never commit passwords, `.pgpass` contents or other secrets.

From the `V2_SQL_PostgreSQL` directory:

```powershell
# Run Module 02 direct SQL assertions; this does NOT run the load script.
& "C:\Program Files\PostgreSQL\18\bin\psql.exe" -X -U postgres -d banking_stress_testing -v ON_ERROR_STOP=1 -f ".\Queries\02_Verify_Enterprise_Portfolio_Load.sql"
# After this command, $LASTEXITCODE should be 0 on success.

# Run the evidence wrapper for timestamped log and PDF creation.
.\Scripts\02_Run_Module02_Verification.ps1
```

The SQL uses `ON_ERROR_STOP` and explicit assertion failures. The PowerShell runner recognizes client diagnostic `NOTICE` messages separately from genuine SQL failure by evaluating the native exit status. Check that the summary reports **SQL PASS, PDF PASS, Overall PASS** and verify the generated filenames before publishing.

**Safety:** Do not use `02_Load_Enterprise_Portfolio_200K.sql` for verification; it has a `TRUNCATE` full-refresh step. All completed verification tasks described here are designed to be non-destructive.

## Known limitations and next steps

1. **Module 03:** Execute and document detailed null, duplicate, credit score, financial, LTV/DTI, macroeconomic, PD/LGD/EAD and observed-default checks, subject to confirmed business rules.
2. **Source-to-target reconciliation:** An exact row-level or checksum comparison against the source CSV remains to be demonstrated, beyond record totals and uniqueness checks.
3. **Documentation cleanup:** Reconcile outdated 24-column/`record_id` comments in the original Module 02 load script. Add short module-level `Documentation` reports and genuine successful execution screenshots after review.
4. **Later portfolio extensions:** SQL-based stress scenario analytics, risk measures and reporting are separate subsequent work; do not interpret their presence in the wider roadmap as V2 completion.
5. **Repository hygiene:** Publish curated successful evidence rather than failed-run PDFs, temporary HTML, backup scripts or local data files. Preserve confidential credentials locally.

## Portfolio integrity

The data is synthetic and is used for technical demonstration. Reported outcomes describe this independent portfolio only; they are not claims about real bank portfolios, clients or regulatory submissions.
