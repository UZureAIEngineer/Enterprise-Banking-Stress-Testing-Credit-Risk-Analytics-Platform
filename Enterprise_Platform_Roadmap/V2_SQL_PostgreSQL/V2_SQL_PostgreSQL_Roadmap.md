# V2 SQL / PostgreSQL - Implementation Roadmap

**Project:** Enterprise Banking Stress Testing & Credit Risk Analytics Platform  
**Business domain:** Banking / credit risk / stress testing  
**Dataset:** Synthetic 200,000-row Retail and Wholesale loan portfolio  
**Database:** `banking_stress_testing`  
**Source relation:** `stress_testing.enterprise_portfolio_200k` (20 columns)  
**Roadmap baseline:** 19 December 2026  
**Version:** 1.1 - Rule-Based Cross-Platform Alignment (SAS / Python / PostgreSQL)  
**Scope decision:** PostgreSQL V2 is rule-based only. Statistical modelling is deferred until the SAS and Python statistical implementations have been completed and validated.

## Objective and scope

Build a reproducible **rule-based** SQL/PostgreSQL analytical layer on top of the verified synthetic portfolio, mirroring the existing SAS and Python rule-based business logic for cross-platform comparison, from structure and quality checks through segmentation, risk metrics, scenario analysis, reporting and performance benchmarking. Reuse the existing PowerShell verification, timestamped logs, Results PDFs and genuine screenshots. Keep source data unchanged during routine analytical verification.

This is **independent portfolio work**, not a production bank implementation. All segmentation thresholds, formulas, scenario rules and expected-loss outputs must be aligned with the existing rule-based SAS/Python implementation before SQL development. Any illustrative assumptions must be documented and are not regulatory calibrations or validated statistical models.

## Module register

| ID | Module | Status | Primary deliverable | Dependency |
| --- | --- | --- | --- | --- |
| 01 | Enterprise Portfolio Table Creation | **COMPLETE / published** | PostgreSQL schema/table and structure verification | Synthetic source schema |
| 02 | Enterprise Portfolio 200K Load Verification | **COMPLETE / published** | Existing load + 200K reconciliation and acceptance | 01 |
| 03 | Enterprise Portfolio Data Quality Validation | **COMPLETE / published** | 17-step quality checks, Step 17 exception-based acceptance | 02 |
| 04 | Portfolio Segmentation & Risk Profiling | **PLANNED** | Reproducible segment/exposure/quality summary views | 03 |
| 05 | Credit Risk Metrics & Expected Loss | **PLANNED** | PD/LGD/EAD aggregation and illustrative EL calculations | 04 |
| 06 | Stress Scenario Framework | **PLANNED** | Documented baseline/adverse/severe assumptions and scenario tables | 05 |
| 07 | Stress Testing & Impact Analysis | **PLANNED** | Scenario-adjusted risk and loss impact analysis | 06 |
| 08 | SQL Risk Reporting & Analytics Views | **PLANNED** | Reusable reporting views and export-ready risk summaries | 07 |
| 09 | PostgreSQL Performance & Optimization | **PLANNED** | Query plan, index and benchmark evidence | 08 |
| 10 | SAS-Python-PostgreSQL Rule-Based Reconciliation & V2 Release | **PLANNED** | Cross-stack output comparison, lineage, discrepancies and final V2 release checklist | 01-09 |

**Status rule:** A module becomes COMPLETE only after SQL implementation, SQL acceptance, PowerShell runner, timestamped log, Results PDF, screenshot, README updates and GitHub push are all verified. Proposed names and filenames below do not imply files already exist.

## Rule-based cross-platform parity contract (mandatory)

The V2 implementation is a **SQL translation of existing rule-based SAS and Python workflows**, not an independent statistical modelling project.

1. **Reference precedence:** Inspect actual SAS/Python code and outputs. If SAS and Python disagree, document the difference and resolve the rule before writing PostgreSQL SQL. Neither technology is automatically the truth when outputs conflict.
2. **Input equivalence:** Use the same 200,000 synthetic records, stable loan IDs, portfolio segments and reference snapshot; verify row counts and keys before comparing calculations.
3. **Rule equivalence:** Match eligibility filters, band boundaries (inclusive/exclusive), CASE precedence, delinquency mappings, missing-value handling, default flags, scenario multipliers and calculation order.
4. **Numeric equivalence:** Specify numeric type, intermediate rounding, final precision, denominator handling and an explicit absolute/relative tolerance if exact equality is not appropriate. Do not silently round away material discrepancies.
5. **Output equivalence:** Compare record-level outputs when applicable and aggregate counts, exposure, expected loss, segment/scenario results; produce a mismatch register with keys, metric names and differences.
6. **Evidence:** Preserve reference SAS/Python output versions, PostgreSQL SQL, comparison scripts/queries, PASS/FAIL assertions, logs, PDF and genuine screenshots.
7. **Scope separation:** No regression, statistical fitting, scorecard estimation, ML training, calibration or inference in PostgreSQL V2. A statistical PostgreSQL extension may be proposed **only after** the SAS and Python statistical implementations are completed and validated, and it will have a separate roadmap/status.

### Cross-stack comparison checklist for every new module

| Control | SAS | Python | PostgreSQL |
| --- | --- | --- | --- |
| Same input dataset and version | Verify | Verify | Verify |
| Same filters and rules | Reference | Confirm equivalent | Implement equivalent |
| Same output grain and keys | Record | Record | Record |
| Same numeric precision and rounding | Record | Record | Apply |
| Reconciliation of counts and measures | Export evidence | Export evidence | Compare and assert |
| Exceptions documented | Yes | Yes | Yes |

**Dependency warning:** The actual SAS/Python rule-based implementations and their output artifacts must be inspected before confirming any proposed Module 04-10 calculation is equivalent. This roadmap defines the parity requirement; it does not claim parity has already been demonstrated.

## Modules 01-03: completed foundation

- **01:** Verified target structure, columns, constraints and indexes; non-destructive verification.
- **02:** Confirmed 200,000 rows, 100,000 Retail, 100,000 Wholesale, 200,000 distinct loan IDs, zero null loan IDs and 20 target columns.
- **03:** Enhanced SQL data-quality acceptance reported PASS on 200,000 rows; direct `psql` exit code 0; automated SQL/PDF/Overall PASS on 18 December 2026 (10.092 seconds).

For exact execution evidence and limitations, see the V2 root README and corresponding `Queries/`, `Scripts/`, `Logs/`, `Results/`, `Screenshots/` and `Documentation/` files.

## Module 04 - Portfolio Segmentation & Risk Profiling

**Business objective:** Reproduce the existing SAS/Python rule-based segmentation, exposure concentration and risk-profiling logic by portfolio type, product, region, delinquency and credit-quality bands. Do not invent new band thresholds without first inspecting the SAS/Python reference logic.

**Proposed SQL:** `Queries/04_Portfolio_Segmentation_Risk_Profiling.sql`  
**Proposed runner:** `Scripts/04_Run_Module04_Verification.ps1`

**Deliverables**
1. Read-only analytical views or reproducible queries for Retail/Wholesale, product and region distribution.
2. Segmentation by credit score, delinquency and exposure bands with explicitly defined boundaries.
3. Counts, total outstanding balance/EAD, percentage shares, and weighted averages where applicable.
4. Summary of top concentrations, with denominator and NULL handling documented.

**Acceptance gate**
- Segment record totals reconcile to the 200K source without accidental duplication.
- Mutually exclusive categories are exhaustive, with explicit `UNKNOWN` handling.
- Exposure sums reconcile to the source within documented numeric precision.
- No source-table `TRUNCATE`, `UPDATE` or `DELETE` during verification.

## Module 05 - Credit Risk Metrics & Expected Loss

**Business objective:** Port the existing SAS/Python rule-based PD/LGD/EAD aggregation and expected-loss formulas into SQL. The formula `PD * LGD * EAD` is an illustrative candidate only if it matches the reference implementation; **do not fit, calibrate or claim validated statistical PD/LGD models**.

**Proposed SQL:** `Queries/05_Credit_Risk_Metrics_Expected_Loss.sql`  
**Proposed runner:** `Scripts/05_Run_Module05_Verification.ps1`

**Deliverables:** Exposure-weighted PD and LGD, EAD totals, loan-level illustrative `PD * LGD * EAD` expected loss, portfolio and segment aggregations, calculation methodology and assumptions.

**Acceptance gate:** Nonnegative expected loss; defined NULL/zero-denominator handling; loan-to-segment-to-total reconciliation; spot-check selected calculations; avoid implying IFRS 9/CECL compliance without additional methodology and staging logic.

## Module 06 - Stress Scenario Framework

**Business objective:** Reproduce the rule-based baseline/adverse/severe scenario definitions and stress adjustments already implemented in SAS/Python. Where those rules are not yet confirmed, record a dependency rather than inventing PostgreSQL-specific assumptions.

**Proposed SQL:** `Queries/06_Stress_Scenario_Framework.sql`  
**Proposed runner:** `Scripts/06_Run_Module06_Verification.ps1`

**Deliverables:** Baseline, adverse and severe scenario identifiers, macroeconomic assumptions, assumption version, effective date/description, and transparent mapping from scenario changes to risk-parameter adjustments.

**Acceptance gate:** Scenario keys unique; no missing required parameters; severity ordering and parameter bounds tested; assumptions clearly labelled synthetic, not externally calibrated.

## Module 07 - Stress Testing & Impact Analysis

**Business objective:** Apply the same SAS/Python rule-based scenario adjustments in PostgreSQL, comparing baseline and stressed risk metrics by segment and overall. No statistical estimation, model training or regression in this V2 phase.

**Proposed SQL:** `Queries/07_Stress_Testing_Impact_Analysis.sql`  
**Proposed runner:** `Scripts/07_Run_Module07_Verification.ps1`

**Deliverables:** Scenario-adjusted PD/LGD/EAD where justified by documented assumptions, illustrative stressed expected loss, absolute and percentage deltas, portfolio and segment comparisons.

**Acceptance gate:** One record per expected loan/scenario combination; scenario totals reconcile; sensible parameter bounds; baseline reproduces Module 05 logic; deterministic reruns.

## Module 08 - SQL Risk Reporting & Analytics Views

**Business objective:** Produce SQL reporting outputs with matching metric definitions, groupings and units to the SAS/Python rule-based reports, without introducing a new reporting technology inside V2.

**Proposed SQL:** `Queries/08_SQL_Risk_Reporting_Views.sql`  
**Proposed runner:** `Scripts/08_Run_Module08_Verification.ps1`

**Deliverables:** Portfolio overview, segment mix, baseline/stress comparison and concentration summaries; documented data dictionary and export-ready SQL views. Materialized views may be considered only when freshness and refresh strategy are specified.

**Acceptance gate:** Reconcile views to Modules 04-07; consistent names/units/rounding; no double-counting; reporting outputs reproducible from SQL.

## Module 09 - PostgreSQL Performance & Optimization

**Business objective:** Benchmark PostgreSQL implementations of the **same rule-based business outputs** against their unoptimized SQL equivalents; never trade result equivalence for performance.

**Proposed SQL:** `Queries/09_PostgreSQL_Performance_Benchmark.sql`  
**Proposed runner:** `Scripts/09_Run_Module09_Verification.ps1`

**Deliverables:** Baseline `EXPLAIN (ANALYZE, BUFFERS)` results on selected representative queries, tested index or query alternatives, before/after timings and query plans, assumptions about warm cache and environment.

**Acceptance gate:** Same input data and query semantics; identical result sets; repeated measurements; no invented speedup percentages; explain trade-offs and keep non-beneficial changes out of final design.

## Module 10 - SAS-Python-PostgreSQL Rule-Based Reconciliation & V2 Release

**Business objective:** Consolidate technical assurance and demonstrate SAS vs Python vs PostgreSQL output equivalence for the same synthetic input and agreed rule-based logic, then prepare a reviewable V2 release.

**Proposed SQL:** `Queries/10_End_to_End_Reconciliation.sql`  
**Proposed runner:** `Scripts/10_Run_Module10_Verification.ps1`

**Deliverables:** Module 01-09 acceptance register; SAS/Python/PostgreSQL output comparison by loan, segment, scenario and aggregate where matching reference artifacts are available; discrepancy report and tolerance policy; source-to-target reconciliation where available; lineage, audit manifest, runbook, final PDF, README index and GitHub release checkpoint.

**Acceptance gate:** All mandatory upstream modules PASS; identical rule definitions and data snapshots; expected row counts and keys align; monetary and ratio outputs match under agreed precision/tolerance rules; discrepancies explained; evidence paths resolve; explicit limitations and synthetic-data disclosure.

## Standard delivery contract for Modules 04-10

For each module, use the same order:

1. **Define:** extract the existing SAS/Python rule-based logic first; freeze input dataset/version, rule definitions, thresholds, output grain, SQL object names and acceptance criteria.
2. **Implement:** one SQL module under `Queries/`, keeping source data intact unless a separately approved migration requires writes.
3. **Verify:** direct `psql` with `ON_ERROR_STOP=1`; explicit SQL assertions must fail on violated mandatory rules; reconcile results to available SAS/Python reference outputs.
4. **Automate:** adapt the proven Module 03 PowerShell runner, updating module metadata and all report descriptions.
5. **Evidence:** timestamped raw log, Results PDF, genuine PASS screenshot; validate output content and file sizes.
6. **Document:** update V2 root and relevant folder READMEs, module guide and known limitations.
7. **Publish:** stage exact files, inspect `git diff --cached --name-only`, commit, fetch/reconcile remote if needed, push and verify `main...origin/main`.

Do not stage failed-run PDFs, `Latest` convenience copies, local backups, credentials or unrelated portfolio folders. Avoid `git add .`, `git reset --hard` and `git push --force`.

## Dependencies, open design decisions and guardrails

- **Customer uniqueness:** Module 03 currently treats duplicate `customer_id` as failure. Reconsider if real multi-loan customer relationships are introduced; loan ID remains the record-level key.
- **Data definitions:** Confirm whether `ead` should equal outstanding balance in all future scenarios; document when stressed EAD differs.
- **Model scope:** Existing `pd`, `lgd` and `ead` fields are input data. Modules 05-07 must mirror SAS/Python rule-based calculations. No statistical model fitting, regression, parameter estimation, ML or model validation in V2.
- **Scenario calibration:** Copy the agreed SAS/Python rule-based stress parameters and calculation order. If reference assumptions are missing, resolve them before implementation; do not present synthetic scenarios as bank-approved or regulatory.
- **Source reconciliation:** The current 200K checks are not full row-by-row CSV equivalence; Module 10 addresses this if source availability permits.
- **SQL object lifecycle:** Decide whether outputs are read-only queries, views or persisted tables; prefer reversible, isolated `stress_testing` analytics objects rather than modifying the source table.
- **Cross-version scope:** Rule-based SAS/Python/PostgreSQL **output reconciliation is a primary V2 objective**. Statistical modelling stays in the separate SAS/Python statistical track until both are implemented and verified. AI and Azure/Fabric remain separate tracks.

## Recommended immediate next step

**Module 04 design gate:** First locate the actual SAS and Python rule-based segmentation scripts and outputs. Confirm their input data, field names, band thresholds, NULL handling, category labels and aggregation formulas. Then inspect PostgreSQL distinct values/ranges and implement an equivalent SQL result, with comparison evidence. Do not start SQL band design independently.

## Reference context

- PostgreSQL 18 SQL query features: https://www.postgresql.org/docs/18/queries.html
- PostgreSQL 18 materialized view documentation: https://www.postgresql.org/docs/18/sql-creatematerializedview.html
- Basel Committee stress testing principles: https://www.bis.org/committees/bcbs/basel-consolidated-guidelines/module/rma/30

These references inform the **proposed design**, not claims of completed implementation or regulatory compliance.
