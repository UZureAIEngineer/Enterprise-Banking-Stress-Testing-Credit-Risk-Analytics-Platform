# Banking Stress Testing Framework - Traditional 10K

Original Oct 2026 traditional 10K architecture, preserved as-is alongside Enterprise_Platform_Roadmap restructured view. Duplication of scripts/notebooks between this folder and V1/V3 roadmap is intentional source archive.

## Structure
- Input/portfolio_sample_10000.csv - 10,000 row synthetic portfolio, 9 Oct 2026
- Input/SAS_Scripts - 01,02,04-10 SAS scripts, no 03 file because Phase 03 logic accommodated inside 02 in SAS version
- Input/Google Colab Scripts - Python notebooks/scripts 01-10, 03 separate in Python, execution 13 Oct 2026
- Input/SAS Screenshots - Phase I-III surviving, Phase IV-X screenshots lost in Oct/Nov cleanup, not regenerated
- Input/Python Screenshots - 01-10 surviving
- PowerBI_Data - V1 dashboard pbix, screenshots, ECL summary CSVs, 11 Oct 2026
- 10K_Preservation_Audit_20261223 - Dec 2026 read-only metadata audit evidence

## Metadata Evidence
SAS scenario/PD/LGD/ECL datasets created 11 Oct 2026 21:00-21:23, 10K expanded to 30K scenario rows, variables 21 to 40. Clean/Segmented/DPD datasets 13 Oct 2026 05:36:11. SAS scripts 01-10 modified 10-11 Oct 2026, audit script 11 modified 23 Dec 2026.

## Integrity Note
Missing SAS log/result screenshots were not recreated by re-running original scripts, to preserve 10K to 200K to V2_PostgreSQL historical sequence. Metadata audit was read-only dictionary.tables and PROC CONTENTS.

## Going Forward Evidence Standard
All future large stress testing modules will auto-capture run_id, start/end timestamp, duration, input/output row counts, status, and dedicated PDF/HTML/log output per run with timestamped filenames, never overwrite.
