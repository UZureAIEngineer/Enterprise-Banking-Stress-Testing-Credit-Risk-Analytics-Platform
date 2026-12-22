# Enterprise Platform Roadmap

**Enterprise Banking Stress Testing & Credit Risk Analytics Platform**  
**Independent learning portfolio | Synthetic data | SAS, Python, PostgreSQL, AI and planned cloud modernization**

> **Portfolio integrity:** This is a self-directed professional-development repository, not a client deployment or certified regulatory stress-testing system. The current implemented credit-risk workflows are **rule-based**. Statistical PD/LGD/EAD model estimation has **not** been implemented.

## 1. Current roadmap and repository structure

The **folder names below are the current version identifiers**. Older README files used a different V1–V9 sequence; those historical labels are superseded by the existing six-folder structure.

| Folder / version | Purpose | Current evidence-aware status |
|---|---|---|
| **[V1_SAS_Foundation](V1_SAS_Foundation/README.md)** | Original traditional SAS stress-testing implementation using a 10K synthetic portfolio. | Historically completed; scripts retained. Original cloud datasets/outputs unavailable; surviving execution evidence limited. |
| **[V2_SQL_PostgreSQL](V2_SQL_PostgreSQL/README.md)** | 200K portfolio SQL foundation. **Phase 1:** PostgreSQL ETL and validation. **Phase 2:** DuckDB-based ELT. | PostgreSQL Modules 01–03 verified/documented; remaining SQL analytics and DuckDB ELT planned. |
| **[V3_Python_Migration](V3_Python_Migration/README.md)** | Original traditional Python/Colab 10K migration work. | Historically completed; scripts retained. Original cloud data/outputs unavailable; historical Colab screenshots retained locally. |
| **[V4_AI_Risk_Insights](V4_AI_Risk_Insights/README.md)** | AI-assisted banking risk interpretation and reporting experiments. | Existing work; exact completed scope and evidence to be checked against this version's artifacts. |
| **[V5_Statistical_Risk_Modelling](V5_Statistical_Risk_Modelling/README.md)** | 200K Retail/Wholesale SAS and Python enterprise portfolio. **Phase 1:** traditional rule-based analytics. **Phase 2:** statistical risk modelling. | Phase 1 implemented historically across SAS/Python modules; documentation/evidence reconciliation in progress. Phase 2 **not implemented**. |
| **[V6_Azure_AI_Fabric](V6_Azure_AI_Fabric/README.md)** | Azure and Microsoft Fabric modernization roadmap. | **Not started; planned.** |

### Folder layout (navigation only)

```text
Enterprise_Platform_Roadmap/
├── V1_SAS_Foundation/
├── V2_SQL_PostgreSQL/
├── V3_Python_Migration/
├── V4_AI_Risk_Insights/
├── V5_Statistical_Risk_Modelling/
├── V6_Azure_AI_Fabric/
└── README.md
```

This tree documents existing version-folder names. **No renaming, moving or restructuring is required.** Follow each version's README for actual internal module folders.

## 2. How the portfolio evolved

1. **October 2026:** Traditional **10K** SAS (V1) and Python/Colab (V3) rule-based stress-testing implementations were developed. The source scripts remain, but the original cloud datasets and generated outputs are no longer available. Some Colab execution screenshots are retained locally.
2. **200K enterprise expansion:** The synthetic **200,000-record Retail/Wholesale** portfolio was developed under **V5 Phase 1**, with SAS and Python implementations using rule-based methodology rather than fitted statistical models.
3. **Later PostgreSQL implementation:** **V2 Phase 1** began using the 200K portfolio for PostgreSQL relational storage, load reconciliation and SQL data-quality validation. **V2 Phase 2** is the planned DuckDB ELT layer, not a separate V6 version.
4. **Future:** **V5 Phase 2** will introduce statistical modelling only when actual models are developed and verified. **V6 Azure/Fabric** remains not started.

The 200K V5 work does **not** need to be moved into V1/V3 merely because its methods are traditional. Retaining the established folder architecture protects existing references, logs and evidence.

## 3. Banking domain and data foundation

### 200K enterprise portfolio

- **200,000 synthetic records:** 100,000 Retail and 100,000 Wholesale.
- **Retail products:** Mortgage, Personal Loan, Auto Loan and Credit Card.
- **Wholesale products:** Corporate Loan, SME Loan, Trade Finance and Project Finance.
- **Typical attributes:** customer/loan IDs, segment, product, region, credit score, income, loan amount, outstanding balance, LTV, DTI, delinquency, GDP/unemployment/interest variables, PD, LGD, EAD and simulated observed default.
- **Risk methodology:** Synthetic PD/LGD inputs, rule-based risk scoring, descriptive aggregation, illustrative expected loss and predefined scenario adjustments. No calibrated statistical risk model or production bank-specific estimate is claimed.

**Schema qualification:** The V5 SAS Module 01 log records **24 variables**; its Python validation notebook reads a 24-column SAS-generated CSV. The standalone V5 Python generator defines **20 columns**, while V2 PostgreSQL uses a **20-column target**. These are not proof of identical record-level datasets. Explicit mapping and source-snapshot reconciliation are needed before asserting cross-platform parity.

## 4. Version details and next actions

### V1: Traditional SAS Foundation

SAS-based 10K portfolio preparation, scenario creation/application, rule-based PD and LGD stress adjustments, simplified expected loss, reporting and Power BI exports. Historical completion is distinguished from currently available GitHub execution evidence. **Do not rerun or restore large artifacts solely to update this roadmap.**

### V2: SQL / PostgreSQL with planned DuckDB ELT

**Phase 1, PostgreSQL ETL:**

| Module | Objective | Status |
|---|---|---|
| 01 | Portfolio table creation and structural checks | Verified/documented |
| 02 | 200K load verification, Retail/Wholesale split, ID integrity | Verified/documented |
| 03 | Data-quality checks for identifiers, ranges and financial/risk fields | Verified/documented |
| 04–10 | Segmentation, risk metrics, scenario calculations, reporting, optimization and reconciliation | Planned / not yet verified as implemented |

The verified PostgreSQL relation is `stress_testing.enterprise_portfolio_200k` in database `banking_stress_testing`, with **20 columns**, **200,000 records**, **100K Retail / 100K Wholesale**, and **200,000 distinct non-null loan IDs** in the recorded checks. Refer to [V2 documentation](V2_SQL_PostgreSQL/README.md) for exact scripts and acceptance evidence.

**Phase 2, DuckDB ELT:** Planned analytical transformations and cross-platform verification. Do not describe DuckDB as completed or as a separate numbered version.

### V3: Traditional Python Migration

Python/Colab 10K scripts are retained from the original traditional implementation. Historical Colab screenshots exist locally; cloud datasets and generated outputs are no longer available. Re-execution for evidence recovery is **deferred**, not required for V5 completion.

### V4: AI Risk Insights

This version is an existing AI-related portfolio track. Its precise implementation and evidence status should be taken from its own files and not inferred from a legacy roadmap's checkmarks. Keep the domain anchored to banking credit risk and reporting.

### V5: Enterprise 200K SAS/Python implementation and planned statistical phase

**Phase 1 (implemented historically):** Portfolio generation/validation; feature engineering; segmentation; descriptive PD/LGD/EAD analytics; simplified ECL; rule-based stress scenarios; executive risk reporting; SAS/Python benchmarking. [V5 root README](V5_Statistical_Risk_Modelling/README.md) should show **both phases at the top** and link to its [SAS](V5_Statistical_Risk_Modelling/SAS/README.md) and [Python](V5_Statistical_Risk_Modelling/PYTHON/README.md) guides.

**Evidence note:** The supplied SAS Module 10 benchmarking log includes missing `BANK.BENCHMARKING_RESULTS.DATA` errors. The source code's existence does not establish clean benchmarking parity. The full DATA/OUTPUT/LOGS/screenshot inventory remains a separate verification gate.

**Phase 2 (planned):** Statistical PD/LGD/EAD model development, calibration, discrimination, out-of-time validation, back-testing and governance. **No statistical modelling implemented yet.**

**Business Analysis enhancement (proposed):** BRD, FRD and RTM documents under the existing V5 `Documentation/` folder, retrospectively mapped to actual Phase 1 modules and evidence. These are not client-approved requirements and are not yet asserted to be published.

### V6: Azure AI and Microsoft Fabric

Future architecture exploration only: cloud data engineering, Fabric/lakehouse integration, governed analytics and AI services. **Not started**; no deployment or production cloud capabilities claimed.

## 5. Technology roles

| Technology | Role and implementation boundary |
|---|---|
| **SAS 9.4** | Traditional and 200K rule-based banking analytics, reports and validation. |
| **Python / Jupyter / Colab** | Traditional migration, 200K rule-based analytics, automation, charts and evidence. |
| **PostgreSQL / SQL** | 200K relational table, load validation, data quality; further analytics planned. |
| **DuckDB** | Planned V2 Phase 2 ELT and analytical SQL layer. |
| **Power BI** | Reporting/export context where actual assets substantiate functionality. |
| **AI Risk Insights** | Existing V4 work, evidence-specific claims only. |
| **Azure / Fabric** | Planned V6 track, not implemented. |

## 6. Reconciliation, quality and evidence principles

**Before claiming SAS/Python/PostgreSQL parity:**

1. Freeze the same source snapshot and align the 24/20-column schema differences.
2. Compare business rules, PD/LGD/EAD assumptions, risk bands, scenario parameters and rounding.
3. Match record-level loan keys where applicable; reconcile Retail/Wholesale and product-level aggregates.
4. Record expected versus actual results, run dates, duration, logs, errors and unresolved differences.
5. Link only genuine, verified screenshots and output files; do not treat a source script or README checkmark as independent proof of successful execution.

**Repository safety:** Avoid blind `git add .` or large dataset commits; preserve original artifacts and execution dates. Do not force-push, reset, prune or restructure to improve README presentation. Historical execution timestamps and Git commit dates serve different purposes.

## 7. Current documentation priorities

1. Synchronize this **Enterprise Platform Roadmap README** with the current six-version folder architecture.
2. Complete the **V5 root, SAS and Python README** alignment for Phase 1 and planned Phase 2.
3. Add detailed V5 Phase 1 **BRD, FRD and RTM** as a separate Business Analysis value-add after core README review.
4. Preserve V2 Modules 01–03 verified evidence and progress the PostgreSQL/DuckDB roadmap separately.
5. Leave the original 10K re-execution, V5 statistical modelling and V6 Azure/Fabric as deferred/planned work unless priorities change.

## 8. Portfolio integrity statement

All data is synthetic. The repository demonstrates **independent learning and documented technical implementation**, not employment-based client delivery, regulator certification, live banking production, complete IFRS 9/CECL compliance, or statistical model development. Implementation, historical execution, evidence availability and future plans are intentionally distinguished.

**Maintainer:** Umesh Zure  
**Documentation baseline:** December 2026  
**Scope:** Enterprise Banking Stress Testing & Credit Risk Analytics Platform
