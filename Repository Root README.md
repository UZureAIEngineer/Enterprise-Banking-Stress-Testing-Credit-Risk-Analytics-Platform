# Enterprise Banking Stress Testing & Credit Risk Analytics Platform

**A self-directed, synthetic-data portfolio for banking risk analytics, rule-based stress testing, SAS-to-Python modernization, PostgreSQL implementation and reproducible technical evidence.**

> **Portfolio integrity:** This repository is an independent professional-development project. It does not contain real bank/customer data, represent a client deployment, or demonstrate regulatory certification. Module and technology statuses below distinguish verified work from plans and historical experiments.

## 1. Executive overview

The platform explores how a consistent banking credit-risk workflow can be implemented, verified and compared across established and modern data technologies. The central enterprise scenario uses a **synthetic 200,000-record Retail and Wholesale loan portfolio**, with related smaller traditional portfolio assets retained where available.

The current emphasis is **rule-based analytics**: data validation, portfolio segmentation, credit-risk calculations, scenario assumptions, stress-testing outputs, reporting and reconciliation. Statistical modelling is a **separate future/ongoing development track** and must not be confused with the rule-based calculations already implemented.

### Business questions

- How is the portfolio distributed across Retail/Wholesale, products, regions and credit-quality segments?
- How do predefined credit-risk rules produce PD, LGD, EAD, illustrative expected-loss and stress-testing measures?
- Can SAS, Python and PostgreSQL implement **the same business rules on the same input data** and produce reconcilable results?
- How can validation, execution timing, logging, report generation and GitHub evidence make the workflow reviewable?
- Which areas remain to be implemented, reconciled or benchmarked?

## 2. Repository navigation

The current top-level development structure uses the following folders under [`Enterprise_Platform_Roadmap/`](Enterprise_Platform_Roadmap/). Follow each track's README for detailed scripts, evidence and up-to-date module status.

| Track | Focus | Evidence-based status / next action |
| --- | --- | --- |
| [V1 - SAS Foundation](Enterprise_Platform_Roadmap/V1_SAS_Foundation/) | SAS-based traditional and enterprise banking analytics foundations | Existing assets preserved; verify module-level evidence in the V1 README before making completion claims. |
| [V2 - SQL / PostgreSQL](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/) | SQL table, 200K load validation, data quality and rule-based SAS/Python parity | **Modules 01-03 verified and published. Modules 04-10 planned.** |
| [V3 - Python Migration](Enterprise_Platform_Roadmap/V3_Python_Migration/) | Python implementation and SAS-to-Python modernization | Existing work preserved; verify actual completed modules and output parity in the V3 README. |
| [V4 - AI Risk Insights](Enterprise_Platform_Roadmap/V4_AI_Risk_Insights/) | AI-assisted banking risk insights | Existing work/assets present; scope and evidence to be checked in the V4 README. |
| [V5 - Statistical Risk Modelling](Enterprise_Platform_Roadmap/V5_Statistical_Risk_Modelling/) | Enterprise portfolio analytics and separate statistical-modelling development | **Do not interpret rule-based PD/LGD/EAD or stress calculations as fitted statistical models.** Confirm individual model implementations before claiming statistical completion. |
| [V6 - Azure AI & Fabric](Enterprise_Platform_Roadmap/V6_Azure_AI_Fabric/) | Planned cloud, AI and Fabric modernization | **Not started / planned** based on the latest project status supplied. |

**Naming note:** The repository has evolved through several folder/version conventions. The links above follow the currently observed folder names. Historical notes may use different version numbers; the actual tracked directory and module evidence take precedence.

## 3. Data and technical foundation

### Enterprise synthetic portfolio

- **Scale:** 200,000 loan records.
- **Portfolio split:** 100,000 Retail and 100,000 Wholesale records in the verified PostgreSQL load.
- **PostgreSQL target:** Database `banking_stress_testing`; relation `stress_testing.enterprise_portfolio_200k`.
- **Confirmed target structure:** 20 columns; 200,000 distinct loan IDs; zero null loan IDs.
- **Example dimensions:** customer/loan identifiers, product, region, credit score, income, loan amount, outstanding balance, LTV, DTI, delinquency, GDP/unemployment/interest variables, PD, LGD, EAD and observed default.

The portfolio is **synthetic**. The currently published counts and structure checks are not a claim of full row-by-row equality between every SAS, Python, CSV and PostgreSQL artifact.

### Technology roles

- **SAS:** Traditional and enterprise analytics scripts, rule-based calculations and reference outputs.
- **Python:** Migration and equivalent analytics implementations, automated checks and evidence.
- **PostgreSQL / SQL:** Relational implementation, data-quality assertions, segmentation and future cross-platform reconciliation.
- **PowerShell:** Automated PostgreSQL execution, logging, timings and PDF evidence.
- **Power BI and AI tracks:** Reporting and risk-insight exploration where individual assets substantiate their status.
- **Azure/Fabric:** Future track; do not present as implemented.

## 4. V2 PostgreSQL: verified implementation

**V2 is the most recently verified implementation track in this repository.** It uses the same synthetic 200K banking portfolio and is deliberately rule-based.

| Module | Objective | Confirmed result |
| --- | --- | --- |
| 01 - Enterprise Portfolio Table Creation | Create and inspect PostgreSQL table structure, columns, constraints and indexes | **SQL / PDF / Overall PASS** |
| 02 - Enterprise Portfolio 200K Load Verification | Validate row totals, portfolio split, loan ID integrity and 20-column structure | **200K records; 100K Retail + 100K Wholesale; SQL / PDF / Overall PASS** |
| 03 - Enterprise Portfolio Data Quality Validation | Check identifiers, missing values, ranges, financial consistency and explicit SQL acceptance | **200K records; SQL / PDF / Overall PASS** |

Module 03 automated verification was recorded on **18 December 2026**, with **10.092 seconds** elapsed and timestamped log/PDF evidence. The corresponding SQL script, PowerShell runner and screenshot are published under the V2 folders.

**Next planned V2 modules:**

| Module | Planned scope |
| --- | --- |
| 04 | Portfolio Segmentation & Risk Profiling |
| 05 | Credit Risk Metrics & Expected Loss |
| 06 | Stress Scenario Framework |
| 07 | Stress Testing & Impact Analysis |
| 08 | SQL Risk Reporting & Analytics Views |
| 09 | PostgreSQL Performance & Optimization |
| 10 | SAS-Python-PostgreSQL Rule-Based Reconciliation & V2 Release |

For the detailed acceptance gates and dependencies, see the [V2 implementation roadmap](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/V2_SQL_PostgreSQL_Roadmap.md). For verified execution details, see the [V2 README](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/README.md) and its [Documentation index](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Documentation/README.md).

## 5. Cross-platform comparison strategy

**Current methodology: rule-based SAS ↔ Python ↔ PostgreSQL.** PostgreSQL should translate existing SAS/Python rules, **not** independently invent risk thresholds or statistical models.

The comparison requires:

1. **Same source snapshot:** Record counts, loan keys, segment labels and input values must match.
2. **Same rules:** Filters, risk bands, scenario assumptions, CASE/IF precedence and NULL/missing handling must be aligned.
3. **Same output grain:** Loan-level results, segment summaries and scenario aggregates must be compared at equivalent levels.
4. **Same numeric policy:** Agree on types, intermediate/final rounding and any justified comparison tolerance.
5. **Reconciliation evidence:** Record matching counts, differences, unresolved exceptions and reproducible outputs.
6. **Independent verification:** Do not claim parity until actual SAS, Python and PostgreSQL artifacts have been compared.

**Statistical phase is deferred:** Regression, fitted PD/LGD models, calibration, statistical diagnostics and model validation will be considered in PostgreSQL only after the corresponding SAS and Python statistical implementations are completed and verified. Rule-based PD/LGD/EAD/ECL calculations are not, by themselves, evidence of statistical model fitting.

## 6. Verification, reproducibility and evidence

Completed modules are expected to have:

- Clearly named SQL/SAS/Python source and dependencies.
- Explicit data-quality and acceptance checks with meaningful failure behavior.
- Start/end timestamps and readable elapsed duration.
- Raw execution logs, curated Results PDFs and genuine execution screenshots.
- README documentation distinguishing verified results from planned work.
- Focused Git commits and a synchronized remote branch.

**V2 evidence layout:** [`Queries/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Queries/), [`Scripts/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Scripts/), [`Logs/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Logs/), [`Results/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Results/), [`Screenshots/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Screenshots/) and [`Documentation/`](Enterprise_Platform_Roadmap/V2_SQL_PostgreSQL/Documentation/).

**Operational safety:** The V2 Module 02 full-refresh load script uses `TRUNCATE`. Routine validation should use its separate non-destructive verification SQL instead. Do not publish credentials, backup copies, failed-run reports or unrelated local files as successful evidence.

## 7. Current development priorities

1. **Repository housekeeping:** Review the top-level and version-level READMEs against actual tracked files, and correct outdated methodology/status claims.
2. **V2 Module 04:** Inspect the existing SAS/Python rule-based segmentation code and outputs before implementing equivalent PostgreSQL logic.
3. **V2 Modules 05-10:** Progress sequentially using the documented roadmap, explicit acceptance checks and cross-platform comparison evidence.
4. **Statistical modelling:** Complete and validate the SAS/Python statistical track separately before planning PostgreSQL statistical parity.
5. **Azure/Fabric:** Remain clearly marked as future work until implementation evidence exists.

## 8. Key skills demonstrated

The repository contains work or planned tracks relevant to:

- Credit Risk Analytics and Stress Testing
- Retail Credit Portfolio Analytics and Segmentation
- SAS Development and SAS-to-Python Migration
- Python Analytics and Automation
- PostgreSQL / SQL Validation and Reporting
- Rule-Based PD, LGD, EAD and Illustrative Expected-Loss Calculations
- Scenario Analysis and Risk Reporting
- Data Validation, Reconciliation and Audit Evidence
- Execution Logging, PDF Reporting and Git/GitHub Version Control
- Power BI Reporting and AI Risk-Insight Exploration (subject to track-specific evidence)

*The skills list describes the portfolio's scope; it does not imply every listed technology or planned module has been implemented or independently validated.*

## 9. Known limitations and integrity statement

- All data is synthetic; no actual client or customer records are used.
- Cross-platform output parity for planned V2 modules remains to be demonstrated.
- Module 03 customer-ID uniqueness is a portfolio-specific assumption; real lending customers may have multiple loans.
- Some historical documentation uses older version naming and may contain stale status descriptions; track-specific evidence is authoritative.
- The V2 Module 02 load script contains legacy comments referring to 24 columns/`record_id`, while the verified source mapping and table use 20 columns.
- Neither regulatory compliance, model approval, statistical-model completion nor production deployment is implied without independent evidence.

---

**Maintainer:** Umesh Zure (`UZureAIEngineer`)  
**Portfolio type:** Independent professional development and technical demonstration  
**Documentation status:** Repository-wide README audit in progress; V2 Modules 01-03 verified and published.
