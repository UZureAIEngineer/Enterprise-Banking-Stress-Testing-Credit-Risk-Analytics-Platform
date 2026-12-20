# V5 | Enterprise Banking Credit Risk Analytics & Rule-Based Stress Testing

**Phase 1: Traditional SAS/Python implementation | Synthetic 200K Retail/Wholesale portfolio**

> **Scope and provenance:** This is an independent learning portfolio using synthetic banking data. V5 Phase 1 is traditional **rule-based** analytics. No statistical PD/LGD/EAD model has been fitted, calibrated, or validated. No regulator has certified the calculations or reporting. V5 Phase 2 statistical modelling is **planned**. The original 10K V1/V3 cloud implementations are a separate historical track.

> **Evidence discipline:** “Implemented in code” is not equivalent to “successfully executed in the current environment.” File paths in the scripts are historical/environment-specific. Reports listed as code outputs are not necessarily confirmed to exist in the supplied bundle. The uploaded review contains source code, notebooks, selected SAS logs and READMEs, but not the complete DATA/OUTPUT/Screenshots trees.


## What V5 actually demonstrates

V5 Phase 1 expands the earlier 10,000-record traditional SAS/Python work to a **200,000-record** synthetic enterprise portfolio, with **100,000 Retail and 100,000 Wholesale** records. The ten-module SAS and Python workflows cover portfolio generation/validation, feature engineering, segmentation, PD/LGD/EAD analytics, simplified ECL, rule-based stress testing, executive risk reporting and benchmarking. They do **not** implement fitted statistical credit-risk models or certified regulatory submissions.

## Documentation and implementation status

| Component | Status / qualification |
|---|---|
| SAS source modules 01-10 | Source files available; selected execution logs supplied. Module 10 log contains unresolved missing-dataset errors. |
| Python scripts and notebooks 01-10 | Source files available; Module 01 notebook contains saved validation output; many later notebooks have no saved outputs. |
| Phase 1 methodology | Rule-based synthetic risk analytics and scenario calculations. |
| Phase 1 execution history | User reports completion; uploaded source/log bundle supports some runs, not complete revalidation of all artifacts. |
| Phase 2 statistical modelling | **Planned, not started as an implemented statistical model.** |
| Azure / Fabric V6 | **Not started.** |

## Technology documentation

- **[SAS implementation and 10-module technical guide](SAS/README.md)**
- **[Python implementation and 10-module technical guide](PYTHON/README.md)**
- [SAS Module 01 source](SAS/Module_01_Enterprise_Portfolio_Generator/01_Enterprise_Portfolio_Generator.sas)
- [Python Module 01 source](PYTHON/Module_01_Enterprise_Portfolio_Generator/01_Enterprise_Portfolio_Generator.py)

## Module map

| Module | Business purpose | Methodology |
|---|---|---|
| 01 - Enterprise Portfolio Generator | Create the 200,000-row synthetic Retail/Wholesale foundation, identifiers, products, regional, credit, delinquency, macro and risk attributes. | Rule-based / descriptive; see SAS and Python READMEs. |
| 02 - Risk Feature Engineering | Derive credit-score, exposure, LTV, DTI, PD/LGD bands and a weighted rule-based risk score and grade. | Rule-based / descriptive; see SAS and Python READMEs. |
| 03 - Risk Segmentation | Classify exposures into risk segments and create portfolio monitoring summaries. | Rule-based / descriptive; see SAS and Python READMEs. |
| 04 - PD Analytics | Summarize existing synthetic PD values by risk segment, grade, portfolio, product and geography. | Rule-based / descriptive; see SAS and Python READMEs. |
| 05 - LGD Analytics | Analyze existing LGD and recovery/loss-severity metrics across the portfolio. | Rule-based / descriptive; see SAS and Python READMEs. |
| 06 - EAD Analytics | Calculate or summarize exposure and utilization/CCF-related metrics using rule-based formulas. | Rule-based / descriptive; see SAS and Python READMEs. |
| 07 - ECL Calculation | Calculate simplified expected credit loss using rule-based PD, LGD and EAD values. | Rule-based / descriptive; see SAS and Python READMEs. |
| 08 - Stress Testing | Apply predefined adverse/scenario assumptions to quantify portfolio stress impacts. | Rule-based / descriptive; see SAS and Python READMEs. |
| 09 - Executive Risk Dashboard | Produce management-oriented portfolio risk dashboards and visual summaries. | Rule-based / descriptive; see SAS and Python READMEs. |
| 10 - SAS vs Python Benchmarking | Compare SAS and Python analytical outputs and runtime/portfolio KPI metrics. | Rule-based / descriptive; see SAS and Python READMEs. |

## Retail and Wholesale coverage

**Retail products:** Mortgage, Personal Loan, Auto Loan and Credit Card. **Wholesale products:** Corporate Loan, SME Loan, Trade Finance and Project Finance. Both segments are synthetically generated and processed within the analytical platform. Grouping by portfolio/product and risk segment is useful for risk MI, but the synthetic values are not bank-calibrated borrower estimates.

**Risk methodology:** Initial PD and LGD are synthetic inputs, EAD initially equals outstanding balance, and observed default is simulated. Later modules use risk bands, thresholds, aggregations and predefined stress adjustments. A simplified `PD × LGD × EAD` loss measure is not a complete IFRS 9/CECL engine.

## Data architecture and important schema distinction

- SAS Module 01 log: **200,000 observations, 24 variables**, SAS `WORK.ENTERPRISE_PORTFOLIO_200K`, CSV exported successfully on **29 October 2026**.
- Python Module 01 validation notebook: reads **200,000 rows and 24 columns** from a SAS-generated CSV, with saved output dated **30 October 2026**.
- Standalone Python Module 01 generator: constructs a **20-column** DataFrame. SAS and Python are therefore not documented as identical record-level generator outputs.
- The later PostgreSQL V2 track has its own 20-column target schema and separate ETL/ELT roadmap; it is not part of this V5 Phase 1 deliverable.

## Evidence and reporting

Source code refers to CSV/SAS datasets, logs, HTML/PDF reports, PNG charts and dashboards. The consolidated review upload includes code, notebooks, selected SAS logs and existing READMEs, **not the complete binary output, screenshot and dataset inventory**. Output availability and links should be confirmed before marking every artifact as GitHub-published.

## Important findings and known limitations

1. **Module 01 schema:** The SAS log confirms 200,000 rows and **24 variables**. The Python Module 01 validation notebook reads that 24-column SAS CSV, but the standalone Python generator defines a **20-column** DataFrame. Do not claim byte-for-byte or column-for-column generator parity without mapping and reconciliation.
2. **Python path handling:** The standalone Module 01 generator uses an absolute Windows `PROJECT_ROOT`. Several later Python scripts use `Path(__file__).resolve().parents[1]`, which resolves to the `PYTHON` folder from a module subfolder, not necessarily the V5 root. Some notebook cells also reference `__file__`, which may be unavailable in notebook execution. Review runtime paths before rerunning.
3. **Execution evidence:** Many `.ipynb` files in the bundle have empty cell outputs. Module 01's saved notebook does contain recorded output. Existing SAS logs are present for selected modules, not every module.
4. **SAS Module 10:** The supplied log records **two `ERROR:` messages** for missing `BANK.BENCHMARKING_RESULTS.DATA` and warnings. Do not mark the entire benchmarking run cleanly validated based solely on its final completion text.
5. **Regulatory boundaries:** Risk bands, synthetic PD/LGD/EAD, ECL proxies and scenario adjustments are not a complete IFRS 9, CECL, PRA BCST, CCAR or EBA implementation.
6. **Historical evidence:** Original 10K cloud datasets/outputs are unavailable; historical Colab screenshots are locally retained. This V5 documentation concerns the 200K Phase 1 work.
## V5 Phase 2 - future statistical modelling

Planned: calibrated statistical PD/LGD/EAD models, model discrimination/calibration tests, out-of-time validation, back-testing, sensitivity analysis and model governance. **No statistical modelling has been implemented in the current Phase 1 work.**

## Other portfolio tracks (context only)

- V1 SAS / V3 Python: original 10K traditional cloud-based work, source scripts retained; original cloud datasets/outputs lost, with historical Colab screenshots retained locally.
- V2 PostgreSQL: later 200K SQL ETL work; DuckDB ELT is a planned second phase.
- V6 Azure / Microsoft Fabric: not started.

## Next documentation gate

Review the actual `DATA`, `LOGS`, `OUTPUT` and `Screenshots` inventories, reconcile SAS/Python calculations and resolve the Module 10 SAS log errors before claiming end-to-end validated parity. No need to rerun all modules solely to rewrite READMEs.

*Documentation revision: 19 December 2026. Prepared from supplied consolidated source review; no code was rerun.*
