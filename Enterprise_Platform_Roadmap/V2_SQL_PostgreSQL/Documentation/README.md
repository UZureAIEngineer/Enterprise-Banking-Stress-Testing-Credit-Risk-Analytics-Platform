# Documentation | V2 PostgreSQL

This folder contains technical reference guides for the synthetic Enterprise Banking Stress Testing & Credit Risk Analytics Platform. Generated execution-result PDFs are stored separately in [`../Results/`](../Results/); raw logs are in [`../Logs/`](../Logs/).

## Published reference documents

| Document | Purpose |
| --- | --- |
| [`V2_PostgreSQL_Password_Recovery_and_Module01_Restoration_20261214.pdf`](V2_PostgreSQL_Password_Recovery_and_Module01_Restoration_20261214.pdf) | Local PostgreSQL access/recovery and Module 01 restoration reference. |
| [`V2_PostgreSQL_Modules_01_02_Command_Reference.pdf`](V2_PostgreSQL_Modules_01_02_Command_Reference.pdf) | Consolidated PostgreSQL, PowerShell, verification, evidence and Git commands for Modules 01 and 02. |
| [`V2_PostgreSQL_README_Folder_Workaround_Commands.pdf`](V2_PostgreSQL_README_Folder_Workaround_Commands.pdf) | README-folder backup, replacement, Git staging and synchronization workaround reference. |

## Module 03 data-quality guide

- **File:** [`V2_PostgreSQL_Module03_Data_Validation_Guide.pdf`](V2_PostgreSQL_Module03_Data_Validation_Guide.pdf)
- **Purpose:** Documents the 17-step SQL validation framework, enhanced final acceptance assertions, execution commands, verified results and limitations.
- **Verified run:** 18 December 2026; 200,000 records; SQL PASS, PDF PASS, Overall PASS; duration 10.092 seconds.
- **Supporting evidence:** [`03_Data_Validation.sql`](../Queries/03_Data_Validation.sql), [`03_Run_Module03_Verification.ps1`](../Scripts/03_Run_Module03_Verification.ps1), [`03_Data_Validation_Log_20261218_154955.txt`](../Logs/03_Data_Validation_Log_20261218_154955.txt), [`03_Data_Validation_Results_20261218_154955.pdf`](../Results/03_Data_Validation_Results_20261218_154955.pdf), and [`Module03_Evidence_Summary.PNG`](../Screenshots/Module03_Evidence_Summary.PNG).

> **Publication note:** Add the Module 03 guide PDF and this updated README to the same Git commit. The guide link becomes available on GitHub after both files are pushed.

## Documentation principles

1. Describe only verified functionality and actual synthetic portfolio outcomes.
2. Preserve exact SQL, runner and evidence filenames in relative links.
3. Keep execution evidence in Logs, Results and Screenshots; avoid duplicating large artifacts here.
4. Treat successful acceptance checks as dataset-specific verification, not proof of regulatory approval, production deployment or complete source-to-target equality.
5. Do not publish database credentials or sensitive information.

## Future updates

Extend this index when subsequent V2 modules are implemented and independently verified. Detailed source-to-target reconciliation and additional stress-testing analytics remain separate follow-on work.

[Back to V2 overview](../README.md)
