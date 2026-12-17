# Queries | V2 PostgreSQL SQL modules

## Tracked SQL inventory
| SQL file | Purpose | Current verification |
| --- | --- | --- |
| `01_Create_Enterprise_Portfolio_Table.sql` | Create the enterprise portfolio table and constraints | Module 01 read-only checks passed |
| `01_Verify_Enterprise_Portfolio_Table.sql` | Inspect structure, constraints and indexes without modification | **PASS** |
| `02_Load_Enterprise_Portfolio_200K.sql` | Existing CSV full refresh through `psql` `\copy` with `TRUNCATE` | Do not rerun for validation |
| `02_Verify_Enterprise_Portfolio_Load.sql` | Validate counts, distribution, loan IDs and 20-column target using assertions | **PASS** |
| `03_Data_Validation.sql` | Detailed data-quality rules | **Pending execution/evidence confirmation** |

## Order and execution safety
1. Module 01 table creation precedes loading (already established).
2. An initial synthetic 200K portfolio is already loaded.
3. For routine checks, run `01_Verify_...sql` or `02_Verify_...sql`; these are non-destructive.
4. Do **not** execute the Module 02 load script casually: its `TRUNCATE` removes target records before reloading; path and CSV availability must be checked before any controlled refresh.

Module 02 confirmed: 200,000 total; 100,000 each Retail/Wholesale; 0 invalid portfolio types; 200,000 distinct loan IDs; 0 null loan IDs; 20 target columns. Full source-to-target equality is not yet demonstrated.

**Known documentation discrepancy:** The original load SQL contains outdated 24-column and `record_id` comment/check references although the confirmed CSV and load mapping are 20 columns. Those comments require correction before maintaining the full-refresh script.

[Back to V2 overview](../README.md)
