# Logs | PostgreSQL execution evidence

This folder preserves selected **raw text** from actual verification runs. Log files document SQL output, timestamps, execution status and failures; a green status should be supported by the underlying SQL results.

## Published logs (confirmed)
- `01_Create_Enterprise_Portfolio_Table_Log_20261214_211524.txt`: earlier Module 01 verification evidence.
- `01_Create_Enterprise_Portfolio_Table_Log_Latest.txt`: Module 01 rolling convenience log, published previously.
- `02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt`: successful Module 02 verification run.

*Local newer logs may exist but are not necessarily committed.* The repository `.gitignore` may exclude logs automatically; add only approved successful logs explicitly when producing evidence, and never force-add whole directories.

## Interpretation
- Module 02 expected outcome: SQL PASS; PDF PASS; Overall PASS. The 200K recorded counts are also independently printed by SQL verification.
- An earlier Module 02 runner failure was triggered by PowerShell treating a PostgreSQL `NOTICE` on stderr as exceptional; that failed-run evidence is not the successful reference.

Please do not commit credentials, authentication material or production banking information.

[Back to V2 overview](../README.md)
