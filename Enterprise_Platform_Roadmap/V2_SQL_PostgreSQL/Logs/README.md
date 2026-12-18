# Logs | V2 PostgreSQL Execution Evidence

This folder contains selected raw execution logs produced by the SQL verification runners. They support the status summaries in the generated PDFs.

## Selected successful evidence

| Module | Log file | Verification |
| --- | --- | --- |
| 01 | `01_Create_Enterprise_Portfolio_Table_Log_20261214_211524.txt` | Structural verification evidence |
| 02 | [`02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt`](02_Load_Enterprise_Portfolio_200K_Log_20261217_133717.txt) | SQL PASS, 200K reconciliation |
| 03 | [`03_Data_Validation_Log_20261218_154955.txt`](03_Data_Validation_Log_20261218_154955.txt) | SQL PASS, enhanced acceptance |

Earlier Module 01 `Latest` logs may also be tracked. Local `Latest` copies or additional run logs are not automatically published.

## Module 03 confirmed result

- `MODULE 03 ACCEPTANCE: PASS (200000 records)`.
- SQL, PDF and overall runner statuses: **PASS**.
- Start: **18 Dec 2026, 15:49:55.348 IST**.
- End: **18 Dec 2026, 15:50:05.441 IST**.
- Duration: **10.092 seconds**.

## Evidence policy

- Preserve successful timestamped logs with their matching Results PDFs.
- Keep failed intermediate runs and unrelated diagnostic files out of the curated published evidence.
- The `Logs` directory may be ignored by `.gitignore`; stage only an approved log explicitly when necessary.
- Never publish credentials or real client/banking information.

[Back to V2 overview](../README.md)
