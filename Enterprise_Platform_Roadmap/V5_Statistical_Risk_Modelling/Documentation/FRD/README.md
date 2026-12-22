
# V5 Phase 1 | Functional Requirements Document (FRD)

> **Document status:** Retrospective Business Analysis specification for an independent synthetic-data portfolio. These requirements are reconstructed from existing SAS/Python Phase 1 work, not client-elicited, signed-off or regulatory-approved requirements. Phase 1 is rule-based; statistical PD/LGD/EAD modelling is reserved for the unimplemented V5 Phase 2.

## 1. Solution context

Synthetic portfolio → feature enrichment → risk segmentation → PD/LGD/EAD analytics → simplified ECL → scenario analysis → executive reporting → SAS/Python comparison. Modules use explicit rules and aggregations, not fitted statistical models.

## 2. Functional requirements register

| FR ID | BR ID | Module | Required behavior |
|---|---|---|---|
| FR-001 | BR-001 | 01 | Generate/load 200K synthetic portfolio; allocate 100K Retail and 100K Wholesale. |
| FR-002 | BR-001 | 01 | Assign segment-specific product types and synthetic risk/macro variables. |
| FR-003 | BR-002 | 02 | Derive credit score, exposure, LTV, DTI, PD and LGD bands. |
| FR-004 | BR-002 | 02 | Compute weighted rule-based risk score and grade. |
| FR-005 | BR-002 | 03 | Assign ordered risk segments, rank and description. |
| FR-006 | BR-003 | 04 | Aggregate synthetic PD across segment, grade, portfolio, product and region. |
| FR-007 | BR-003 | 05 | Calculate descriptive LGD summaries and loss severity. |
| FR-008 | BR-003 | 06 | Compute exposure and utilization/CCF-related metrics. |
| FR-009 | BR-004 | 07 | Calculate simplified ECL using PD, LGD and EAD. |
| FR-010 | BR-004 | 08 | Apply predefined stress assumptions and summarize scenario impact. |
| FR-011 | BR-005 | 09 | Generate executive summary tables, charts and reports. |
| FR-012 | BR-006 | 10 | Compare SAS/Python selected metrics and record differences. |
| FR-013 | BR-007 | All | Capture execution audit metadata and artifact references. |
| FR-014 | BR-007 | All | Validate counts, required values, bounds and output consistency. |
| FR-015 | BR-008 | Docs | Clearly distinguish Phase 1 rule-based and Phase 2 planned statistical work. |

## 3. Module-level functional specifications

### Module 01 | Enterprise Portfolio Generator

**Business mapping:** BR-001; **functional requirement(s):** FR-001, FR-002.

**Functional behavior:** Generate/validate 200K synthetic records, 100K Retail and 100K Wholesale; product and risk attribute assignment.

**Acceptance design:** 200K count, 100K split, product whitelist, ID integrity, schema map.

**Implementation and evidence context:** SAS log and Python Module 01 notebook show 24-column dataset; separate Python generator defines 20 columns.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 02 | Risk Feature Engineering

**Business mapping:** BR-002; **functional requirement(s):** FR-003, FR-004.

**Functional behavior:** Create bands for score, exposure, LTV, DTI, PD, LGD; rule-based composite score and grade.

**Acceptance design:** Check boundary conditions, formula, null handling and stack-specific thresholds.

**Implementation and evidence context:** Source scripts available; full outputs not included in reviewed bundle.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 03 | Risk Segmentation

**Business mapping:** BR-002; **functional requirement(s):** FR-005.

**Functional behavior:** Classify scores into ordered risk segments and describe high-risk exposures.

**Acceptance design:** One valid segment per record, threshold/rank reconciliation.

**Implementation and evidence context:** Source scripts and selected SAS log.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 04 | PD Analytics

**Business mapping:** BR-003; **functional requirement(s):** FR-006.

**Functional behavior:** Aggregate synthetic PD by portfolio, product, grade, region and risk segment.

**Acceptance design:** Reconcile grouped counts, means, minima/maxima and EAD.

**Implementation and evidence context:** Source scripts and selected SAS log.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 05 | LGD Analytics

**Business mapping:** BR-003; **functional requirement(s):** FR-007.

**Functional behavior:** Summarize synthetic LGD and loss-severity metrics.

**Acceptance design:** Check LGD range [0,1], group counts, loss severity interpretation.

**Implementation and evidence context:** Source scripts; corresponding log not supplied in consolidated bundle.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 06 | EAD Analytics

**Business mapping:** BR-003; **functional requirement(s):** FR-008.

**Functional behavior:** Calculate rule-based exposure and CCF/utilization-related measures.

**Acceptance design:** Nonnegative exposures, rule recalculation and audit totals.

**Implementation and evidence context:** Source scripts; corresponding log not supplied in consolidated bundle.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 07 | ECL Calculation

**Business mapping:** BR-004; **functional requirement(s):** FR-009.

**Functional behavior:** Calculate simplified loss proxy from PD, LGD and EAD.

**Acceptance design:** Sample PD x LGD x EAD recalculation, totals and exceptions.

**Implementation and evidence context:** Source scripts and selected SAS log.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 08 | Stress Testing

**Business mapping:** BR-004; **functional requirement(s):** FR-010.

**Functional behavior:** Apply predefined scenario assumptions to risk measures and report changes.

**Acceptance design:** Baseline/adverse scenario reconciliation, caps/floors, aggregate tie-out.

**Implementation and evidence context:** Source scripts and selected SAS log; full results not supplied.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 09 | Executive Risk Dashboard

**Business mapping:** BR-005; **functional requirement(s):** FR-011.

**Functional behavior:** Produce executive summaries, PD/LGD/ECL/stress charts and reports.

**Acceptance design:** Reconcile report figures to source aggregates; confirm generated assets.

**Implementation and evidence context:** Source scripts and selected SAS log; output inventory not supplied.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

### Module 10 | SAS vs Python Benchmarking

**Business mapping:** BR-006; **functional requirement(s):** FR-012.

**Functional behavior:** Compare selected SAS/Python outputs, runtimes and KPIs.

**Acceptance design:** Aligned source snapshots, rules, rounding, exception list and tolerances.

**Implementation and evidence context:** SAS log contains missing BANK.BENCHMARKING_RESULTS.DATA errors; parity not established.

**Expected failure behavior:** missing input, invalid schema, out-of-range metrics or missing output must be recorded as an exception rather than silently counted as successful validation. This is a **proposed acceptance control**, not proof the current script already implements every failure branch.

## 4. Selected rule definitions and calculation semantics

- **Portfolio split:** 100,000 Retail and 100,000 Wholesale in the SAS-generated 200K reference portfolio.
- **Synthetic input risk values:** Initial PD and LGD are generated synthetically; initial EAD equals outstanding balance. Observed default is simulated.
- **Python Module 02 composite score:** `0.40 × (PD × 100) + 0.30 × (LGD × 100) + 0.20 × DTI + 0.10 × LTV`; classification thresholds must be checked separately in SAS.
- **Python Module 03 segmentation:** LOW `<20`, MODERATE `20–<35`, HIGH `35–<50`, VERY HIGH `>=50` based on risk score.
- **Simplified expected loss:** `PD × LGD × EAD` is an illustrative loss proxy, not a complete IFRS 9/CECL methodology.
- **Stress:** Scenario multipliers and shock definitions are code-specific; their exact values must be verified from source before publishing a fixed regulatory-style scenario catalogue.

## 5. Input/output contract and data-quality controls

| Contract | Proposed control |
|---|---|
| Customer and loan identifiers | Required, non-null; loan ID uniqueness where the dataset grain requires it |
| Portfolio type | Allowed values RETAIL / WHOLESALE |
| Product type | Must be appropriate to portfolio segment |
| PD and LGD | Fractions in [0,1], with explicit missing-value policy |
| EAD / balances | Nonnegative values and coherent exposure conventions |
| Schema | Explicit 24-column SAS reference versus 20-column Python generator mapping |
| Output | Existence, schema, row count, checksum/summary and recorded timestamp where applicable |
| Execution | Start/end, duration, errors/warnings, validation status and artifact paths |

## 6. Non-functional requirements

- **NFR-01 Reproducibility:** input snapshot, random seed where relevant, script version and rule parameters documented.
- **NFR-02 Auditability:** retain log and report provenance; preserve known failures.
- **NFR-03 Portability:** environment-specific paths and notebook `__file__` assumptions identified.
- **NFR-04 Data security:** synthetic data only; no credentials or real client records.
- **NFR-05 Maintainability:** consistent module and file naming; stable links and dependency descriptions.
- **NFR-06 Numerical consistency:** explicit rounding and tolerance rules before cross-stack parity claims.

## 7. Exceptions and constraints

The SAS Module 10 log contains missing `BANK.BENCHMARKING_RESULTS.DATA` errors. This is a documented evidence exception. The supplied bundle does not establish complete output presence or successful execution of every module; RTM statuses must reflect this.

## 8. Acceptance test catalogue

- **TC-01:** 200K count, 100K split, product whitelist, ID integrity, schema map. (Module 01; maps to FR-001, FR-002).
- **TC-02:** Check boundary conditions, formula, null handling and stack-specific thresholds. (Module 02; maps to FR-003, FR-004).
- **TC-03:** One valid segment per record, threshold/rank reconciliation. (Module 03; maps to FR-005).
- **TC-04:** Reconcile grouped counts, means, minima/maxima and EAD. (Module 04; maps to FR-006).
- **TC-05:** Check LGD range [0,1], group counts, loss severity interpretation. (Module 05; maps to FR-007).
- **TC-06:** Nonnegative exposures, rule recalculation and audit totals. (Module 06; maps to FR-008).
- **TC-07:** Sample PD x LGD x EAD recalculation, totals and exceptions. (Module 07; maps to FR-009).
- **TC-08:** Baseline/adverse scenario reconciliation, caps/floors, aggregate tie-out. (Module 08; maps to FR-010).
- **TC-09:** Reconcile report figures to source aggregates; confirm generated assets. (Module 09; maps to FR-011).
- **TC-10:** Aligned source snapshots, rules, rounding, exception list and tolerances. (Module 10; maps to FR-012).
- **TC-11:** Confirm execution logging, input/output provenance, and exceptions for all modules (FR-013/014).
- **TC-12:** Confirm methodology and Phase 2 labels remain accurate (FR-015).

## Basis and references

- Existing V5 Phase 1 SAS/Python scripts, notebooks and selected logs in the previously supplied consolidated source review.
- Historical SAS Module 01 log and saved Python Module 01 validation notebook.
- [IIBA requirements traceability guidance](https://production.iiba.org/contentassets/7d0078edc4b842649ce8f91f1155268f/all-task-cards-req-and-designs-life-cycle-mgmt.pdf).

