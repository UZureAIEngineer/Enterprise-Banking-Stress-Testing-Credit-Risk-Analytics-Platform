# Queries | V2 PostgreSQL SQL Modules

This folder contains the SQL implementation and verification files for the synthetic Enterprise Banking Stress Testing portfolio.

## SQL inventory and current status

| File | Purpose | Status |
| --- | --- | --- |
| [`01_Create_Enterprise_Portfolio_Table.sql`](01_Create_Enterprise_Portfolio_Table.sql) | Establish target table, column definitions and constraints | Implemented; Module 01 verification PASS |
| [`01_Verify_Enterprise_Portfolio_Table.sql`](01_Verify_Enterprise_Portfolio_Table.sql) | Read-only schema, table, column, constraint and index inspection | PASS |
| [`02_Load_Enterprise_Portfolio_200K.sql`](02_Load_Enterprise_Portfolio_200K.sql) | Controlled full-refresh CSV load with `\copy` | Existing load script; do not rerun for verification |
| [`02_Verify_Enterprise_Portfolio_Load.sql`](02_Verify_Enterprise_Portfolio_Load.sql) | Read-only 200K record, segment, loan ID and 20-column assertions | PASS |
| [`03_Data_Validation.sql`](03_Data_Validation.sql) | Comprehensive data-quality checks and exception-based final acceptance | PASS, 18 Dec 2026 |

## Module 03: Data quality validation

The 17-step SQL script evaluates:

- Portfolio totals and Retail/Wholesale split.
- Customer and loan identifiers; critical NULL values.
- Product, region and delinquency distributions.
- Credit score, income, loan amount and outstanding balance.
- LTV, DTI and years on book.
- GDP growth, unemployment and interest rate ranges.
- PD and LGD ranges; EAD/balance reconciliation.
- Observed defaults and portfolio summary statistics.
- Step 17 mandatory acceptance assertions, which raise a PostgreSQL exception on failure.

**Verified result:** `MODULE 03 ACCEPTANCE: PASS (200000 records)`; PostgreSQL exit code `0`.

## Safe execution

From `V2_SQL_PostgreSQL` in PowerShell:

```powershell
& "C:\Program Files\PostgreSQL\18\bin\psql.exe" -X -U postgres -d banking_stress_testing -v ON_ERROR_STOP=1 -f ".\Queries\03_Data_Validation.sql"
$LASTEXITCODE
```

**Do not run the Module 02 load script for routine checks.** It contains `TRUNCATE`. The original load script also has outdated comments referring to 24 columns and `record_id`; the verified CSV and target mapping contain 20 columns.

**Scope note:** A successful Module 03 run proves its configured mandatory checks for synthetic data, not complete row-by-row CSV equivalence or regulatory approval. Customer ID uniqueness is a portfolio-specific assumption requiring review before reuse with multi-loan customers.

[Back to V2 overview](../README.md)
