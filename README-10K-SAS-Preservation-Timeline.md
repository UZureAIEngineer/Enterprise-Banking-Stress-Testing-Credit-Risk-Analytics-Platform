# Banking Stress Testing Framework — 10K Original Phase
## Preservation and Timeline Note

Author: Umesh Zure

This note preserves the original sequence of the project and explains the evidence available for the first 10K portfolio phase. No SAS logs, results, screenshots, datasets, or reports in this phase were regenerated. Original dates and artefacts are retained as evidence.

## Project Sequence

| Date | Phase | Portfolio | Evidence method |
|---|---|---|---|
| 2026-10-07 | GitHub account and Enterprise repository created | — | Repository folder structure created with README placeholders |
| 2026-10-09 to 2026-10-14 | Original SAS and Python stress testing | 10,000 accounts | SAS Studio log/result windows, manual screenshots, permanent SAS datasets, CSV exports, PowerBI dashboards |
| 2026-10-11 | SAS scripts uploaded to GitHub | 10,000 accounts | Scripts 01, 02, 04–10 uploaded via GitHub web interface |
| 2026-10-13 to 2026-10-19 | Python migration evidence and dashboards uploaded | 10,000 accounts | Python screenshot DOCX files 01–10 and PowerBI dashboard PNG files |
| 2026-10-22 | Placeholder repositories deleted during consolidation | — | SAS-to-Python-Migration, Banking-Credit-Risk-Analytics, and PowerBI-Banking-Dashboards contained README placeholders only |
| 2026-10-29 to 2026-10-30 | Enterprise phase begins | 200,000 accounts | 10K dashboards copied into Enterprise structure; automated HTML/PDF reporting begins |
| 2026-11-06 to 2026-11-10 | Enterprise V5 Statistical Risk Modelling | 200,000 accounts | SAS and Python HTML/PDF results for modules 01–10 |
| 2026-12-14 onward | V2 PostgreSQL phase | 200,000 accounts | PostgreSQL execution results preserved as HTML/PDF |

## Original 10K Design

### SAS structure

```text
01_Input_Validation.sas
02_Data_Preparation.sas        Includes 03 Risk Segmentation
04_Scenario_Creation.sas
05_Scenario_Application.sas
06_PD_Stress_Impact.sas
07_LGD_Stress_Impact.sas
08_ECL_Calculations.sas
09_Portfolio_Stress_Reporting.sas
10_Export_For_PowerBI.sas
```

There is no separate `03_Risk_Segmentation.sas` file in the original SAS design. Risk segmentation was accommodated inside SAS `02_Data_Preparation.sas`. During Python migration, this combined step was refactored into two separate modules:

```text
02_Data_Preparation
03_Risk_Segmentation
```

The GitHub folder `03_Risk_Segmentation.sas` therefore contained only a README placeholder. This is intentional original design, not a missing script.

SAS export to PowerBI was a separate step in `10_Export_For_PowerBI.sas`.

### Scenario expansion

The original portfolio contained 10,000 accounts. Scenario application expanded the portfolio across three macro scenarios:

- Baseline
- Mild_Stress
- Severe_Stress

Therefore permanent SAS result datasets such as `portfolio_ecl.sas7bdat` contain 30,000 rows:

```text
10,000 accounts x 3 scenarios = 30,000 records
```

### PD stress methodology example

In `06_PD_Stress_Impact.sas`:

- Base PD by risk segment: Low Risk 2%, Medium Risk 5%, High Risk 10%, other 15%
- Scenario PD factor: Baseline 1.00, Mild_Stress 1.25, Severe_Stress 1.75
- Stressed PD = Base PD x Scenario Factor
- PD band: Low PD up to 3%, Medium PD up to 8%, High PD above 8%
- Validation included record count, scenario-wise PROC MEANS, Scenario x PD Band PROC FREQ, sample PROC PRINT, and PROC CONTENTS

## Evidence Preserved for 10K

- SAS scripts 01, 02, 04–10
- Python notebooks/scripts 01–10 with screenshot DOCX evidence
- Input portfolio of 10,000 accounts
- Permanent SAS datasets including clean, segmented, DPD, scenario, PD, LGD, ECL, and summary datasets
- ECL summary CSV files exported for PowerBI
- PowerBI dashboards and dashboard screenshots
- Local SAS Phase I–III screenshot documentation

## SAS Logs and Results: Honest Limitation

The original 10K SAS scripts did not contain ODS HTML, ODS PDF, ODS LISTING file output, or PROC PRINTTO log redirection.

SAS execution evidence was produced through:

- `%PUT` and `PUT` messages in the SAS Log window
- `PROC PRINT`, `PROC MEANS`, `PROC FREQ`, `PROC SQL`, and `PROC CONTENTS` output in the SAS Results window
- Manual screenshots of those windows

Consequently, SAS Cloud and local `Logs` and `Results` folders are blank by original design. Automated HTML/PDF reporting was introduced later, from the 200K Enterprise phase onward.

SAS Phase IV–X log/result screenshots were not found in local storage, SAS Cloud, Enterprise Git history, or deleted GitHub repositories checked in December 2026. The deleted placeholder repositories contained README files only. Those screenshots are therefore recorded as local-only captures lost during cleanup, rather than recreated.

## Why Outputs Were Not Regenerated

Regenerating SAS logs or results in December 2026 would create new timestamps and break the historical sequence from the original 10K portfolio to the 200K Enterprise portfolio and then to V2 PostgreSQL.

For portfolio integrity:

- Original 10K artefacts are preserved without re-execution
- Missing SAS Phase IV–X screenshots are disclosed explicitly
- Surviving datasets, scripts, CSV summaries, dashboards, and Python evidence are used as proof of execution
- Automated reporting improvement is shown in the later 200K phase

## Evolution of Reporting Method

```text
10K SAS phase
Manual SAS Log/Results window screenshots
        |
        v
200K Enterprise V5 phase
Automated SAS and Python HTML/PDF results
        |
        v
V2 PostgreSQL phase
Automated HTML/PDF execution results
```

This progression reflects the project maturing from initial execution in the first week after GitHub account creation to structured, automated, reproducible reporting in later phases.
