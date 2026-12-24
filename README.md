# Enterprise Banking Stress Testing & Credit Risk Analytics Platform

10K Traditional | 200K Retail + Wholesale Rule-Based PD/LGD/EAD, IFRS 9 Stress Testing | 1M Statistical Planned | SAS + Python + PostgreSQL

**Author:** Umesh Zure | Senior Data & Analytics Professional  
**Domain:** Retail & Wholesale Credit Risk, Banking Stress Testing, IFRS 9 ECL  
**Frameworks:** UK PRA Bank Capital Stress Test, Basel Credit Risk Principles, IFRS 9

## 1. Executive overview

This repository documents the evolution of a banking stress testing portfolio from a traditional 10K proof-of-logic build, to a 200K enterprise rule-based build with SAS, Python and PostgreSQL parity, to a planned 1M statistical model based build.

The current verified enterprise portfolio contains **200,000 synthetic loans: 100,000 Retail + 100,000 Wholesale**. Modules 01-03 are verified in SAS, Python and PostgreSQL. Modules 04-10 are implemented and verified in SAS and Python, with PostgreSQL migration in progress.

All data is synthetically generated. No real customer data is used.

### Portfolio evolution: 10K to 200K to 1M

| Stage | Portfolio | Status | Technique | Evidence |
|---|---|---|---|---|
| Traditional 10K | 10,000 loans, Retail + Wholesale | Preserved Oct 2026 | Rule-based PD/LGD/EAD, SAS 01-10 with 02 accommodating 03, Python 01-10 with 03 separate, Power BI V1 | `Banking_Stress_Testing_Framework/Input`, `PowerBI_Data`, Phase I-III SAS screenshots, Python 01-10 screenshots |
| Enterprise 200K | 200,000 loans, 100K Retail + 100K Wholesale | Implemented, V2 Modules 01-03 verified | Rule-based SAS to Python to PostgreSQL parity, same rules, same input, reconciliation | `Enterprise_Platform_Roadmap`, PostgreSQL `stress_testing.enterprise_portfolio_200k`, 20 columns, SQL/PDF evidence |
| Statistical 1M | 1,000,000 loans, 3M scenario rows planned | Planned, V5 Statistical Risk Modelling track | Statistical PD logistic regression, LGD two-part beta/Tobit, EAD/CCF regression, rating migration matrix, macro satellite model, train/test validation, AUC/Gini/KS, calibration | Planned: coefficients, calibration curves, true vs estimated comparison, rule-based vs statistical ECL benchmark, HTML/PDF/log evidence per module |

Rule-based modelling assigns PD/LGD by expert bucket, for example DPD bucket to fixed PD. Statistical modelling estimates PD/LGD/EAD from data with fitted coefficients, so each customer receives an individual estimate. The 10K and 200K builds prove ECL logic and cross-platform parity with rule-based calculations. The 1M build is the separate statistical track and must not be read as already implemented.

Latest preservation artifacts added 23 Dec 2026 in `[STRIPPED 65 bytes]`:
- `11_Metadata_Audit_10K.sas` - read-only SAS metadata audit script
- `Metadata_Audit_20261223.html` - HTML audit output
- `Metadata_Audit_20261223.pdf` - PDF audit output

These audit artifacts document original Oct 2026 SAS dataset/script timestamps for the traditional 10K portfolio, including 10K expanded to 30K scenario rows. Original scripts/datasets were not regenerated. Phase IV-X SAS log/result screenshots lost during Oct/Nov cleanup are documented as lost, not recreated.

## 2. Repository navigation

The repository has two top-level structures: `Banking_Stress_Testing_Framework/` for preserved traditional 10K, and `Enterprise_Platform_Roadmap/` for enterprise 200K and planned statistical 1M tracks. Follow each track README for detailed scripts, evidence and up-to-date module status.

| Track | Purpose | Platform | Status |
|---|---|---|---|
| V1 - Traditional SAS Framework | Traditional 10K Portfolio | SAS | Traditional 10K scripts, Input data, PowerBI_Data and Phase I-III SAS screenshots preserved in `Banking_Stress_Testing_Framework/`; Phase IV-X SAS screenshots lost, documented with metadata audit evidence, not regenerated |
| V2 - Enterprise PostgreSQL Platform | Enterprise 200K Portfolio | PostgreSQL | Modules 01-03 implemented and verified, `enterprise_portfolio_200k` loaded and validated, Modules 04-10 migration in progress |
| V3 - Python Analytics Platform | Traditional 10K Portfolio | Python | Traditional 10K Python notebooks/scripts and 01-10 Python screenshots preserved in `Banking_Stress_Testing_Framework/Input/`; Python execution evidence 13 Oct 2026, 03 separate in Python unlike SAS 02 accommodating 03 |
| V4 - AI & Agentic Risk Intelligence | RAG, Agents, LLM explainability for risk | Python, Ollama, RAG | Planned / in development |
| V5 - Statistical Risk Modelling | Statistical PD/LGD/EAD, 1M portfolio | Python, SAS, PostgreSQL | Planned, 1M statistical model based framework, logistic PD, beta/Tobit LGD, CCF EAD, migration matrix, macro satellite model |
| V6 - Power BI Executive Reporting | Executive dashboards, ECL reporting | Power BI | V1 dashboard preserved in `Banking_Stress_Testing_Framework/PowerBI_Data`, enterprise dashboard in progress |

## 3. Data and technical foundation

- **Traditional 10K:** 10,000 synthetic loans, `portfolio_sample_10000.csv`, 9 Oct 2026, SAS datasets 11 Oct 2026, Python execution 13 Oct 2026
- **Enterprise 200K:** 200,000 synthetic loans, 100K Retail + 100K Wholesale, PostgreSQL table `stress_testing.enterprise_portfolio_200k`, 20 columns
- **Statistical 1M planned:** 1,000,000 synthetic loans, generated in 10 x 100K chunks with fixed seed, expanded to 3,000,000 scenario rows across Baseline, Mild and Severe scenarios
- **Currency:** GBP for banking stress testing portfolio
- **Scenarios:** Baseline, Mild, Severe, linked to GDP, unemployment, house price index and interest rates
- **ECL formula:** `ECL = PD x LGD x EAD`, with IFRS 9 Stage 1, Stage 2 and Stage 3 classification
- **Platforms:** SAS OnDemand, Python, PostgreSQL, Power BI, Databricks, Google Colab, Ollama local LLM for V4

## 4. Modules 01-10

| Module | Name | SAS | Python | PostgreSQL |
|---|---|---|---|---|
| 01 | Data Generation / Ingestion | Verified | Verified | Verified 200K |
| 02 | Data Preparation, includes 03 in SAS | Verified | Verified | Verified 200K |
| 03 | Risk Segmentation | Inside SAS 02 | Verified separate | Verified 200K |
| 04 | Scenario Creation | Verified | Verified | In progress |
| 05 | Scenario Application | Verified | Verified | In progress |
| 06 | PD Stress | Verified | Verified | In progress |
| 07 | LGD Stress | Verified | Verified | In progress |
| 08 | ECL Calculation | Verified | Verified | In progress |
| 09 | Reporting | Verified | Verified | In progress |
| 10 | Export for Power BI | Verified | Verified | In progress |
| 11 | Metadata Audit, Dec 2026 | Verified 10K audit | Planned | Planned |

## 5. Rule-based vs statistical modelling

**Rule-based, 10K and 200K:** PD assigned by DPD bucket, LGD assigned by LTV/collateral bucket, EAD as outstanding balance. Transparent, fast, suitable for stress reporting and cross-platform parity proof. No fitted coefficients, no AUC/calibration.

**Statistical, 1M planned V5:** PD estimated by logistic regression, LGD by two-part beta/Tobit regression, EAD by CCF regression, rating migration by Markov transition matrix, macro stress by satellite model linking GDP/unemployment/HPI to PD. Train/test split, AUC/Gini/KS, calibration by decile, true generation coefficients vs estimated coefficients, and rule-based vs statistical ECL benchmark will be documented.

## 6. Evidence standard

Original Oct 2026 evidence is preserved with original timestamps and is not regenerated. Missing Phase IV-X SAS screenshots are documented as lost.

All future modules, including 1M statistical modules, will auto-capture:
- run_id, module name, portfolio size, seed
- start timestamp, end timestamp, duration, timezone
- input row count, output row count, column count, status
- dedicated HTML, PDF and log output per run with timestamped filenames
- no overwrite of previous evidence, historical sequence 10K to 200K to 1M preserved

## 7. Repository structure

```text
Banking_Stress_Testing_Framework/
  Input/
    portfolio_sample_10000.csv
    SAS_Scripts/              01,02,04-10, no 03, 02 accommodates 03
    Google Colab Scripts/     Python 01-10, 03 separate
    SAS Screenshots/          Phase I-III preserved
    Python Screenshots/       01-10 preserved
  PowerBI_Data/               V1 dashboard, screenshots, ECL summary CSVs
  10K_Preservation_Audit_20261223/
    11_Metadata_Audit_10K.sas
    Metadata_Audit_20261223.html
    Metadata_Audit_20261223.pdf
  README.md

[STRIPPED 213 bytes]

README.md
README-10K-SAS-Preservation-Timeline.md
.gitignore
.gitattributes
```

## 8. Author

Umesh Zure  
Senior Data & Analytics Professional  
Retail & Wholesale Credit Risk | Banking Stress Testing | IFRS 9 ECL | SAS, Python, PostgreSQL, Power BI
