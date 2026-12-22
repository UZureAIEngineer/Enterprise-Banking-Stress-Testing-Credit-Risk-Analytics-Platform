
# V5 Phase 1 | Business Requirements Document (BRD)

> **Document status:** Retrospective Business Analysis specification for an independent synthetic-data portfolio. These requirements are reconstructed from existing SAS/Python Phase 1 work, not client-elicited, signed-off or regulatory-approved requirements. Phase 1 is rule-based; statistical PD/LGD/EAD modelling is reserved for the unimplemented V5 Phase 2.

## 1. Business context and opportunity

Banking risk teams require coherent views of exposures, portfolio segmentation, credit-risk indicators, illustrative losses and scenario sensitivity. V5 Phase 1 is an independent learning simulation of these needs across synthetic Retail and Wholesale lending. Its purpose is to demonstrate business-to-analytics translation, not to claim a live bank deployment.

## 2. Business objectives

- Establish a synthetic enterprise portfolio with 100,000 Retail and 100,000 Wholesale records.
- Provide interpretable, rule-based portfolio risk indicators and reporting.
- Compare illustrative baseline and stressed loss outcomes.
- Demonstrate SAS/Python implementation coverage, reproducibility and evidence governance.

## 3. Stakeholder-role model (illustrative)

| Role | Business interest |
|---|---|
| Credit risk leadership | Portfolio exposure, loss and scenario MI |
| Retail risk SME | Retail product, delinquency, credit-score and LTV interpretation |
| Wholesale risk SME | Corporate/SME exposure, facility and product concentration interpretation |
| Business analyst | Requirements, assumptions, traceability, scope and changes |
| SAS/Python developer | Data processing, calculations, logs and output artifacts |
| QA / governance reviewer | Evidence, exceptions, control effectiveness and reproducibility |

No actual named client stakeholder approvals are represented.

## 4. In-scope business capabilities

Portfolio generation/validation; feature engineering; segmentation; descriptive PD/LGD/EAD; simplified ECL; predefined stress scenarios; executive reports; SAS/Python benchmarking; execution and evidence traceability.

## 5. Out of scope

Actual customer data; bank-calibrated statistical risk models; IFRS 9/CECL-compliant impairment; regulatory capital submission; production controls; cloud deployment; V5 Phase 2 model estimation and back-testing.

## 6. Business requirements catalogue

| ID | Business need | Proposed business acceptance measure |
|---|---|---|
| BR-001 | Synthetic enterprise portfolio: Represent 200,000 synthetic loan records with Retail and Wholesale portfolios, including segment-specific product labels. | 200K total; 100K per segment; reproducible counts. |
| BR-002 | Risk feature interpretation: Enable consistent, explainable feature bands, grades and portfolio risk segments. | Explicit thresholds and segment distribution. |
| BR-003 | Risk parameter monitoring: Summarize synthetic PD, LGD and EAD measures by relevant portfolio dimensions. | Group counts, ranges and totals reconcile. |
| BR-004 | Loss and scenario comparison: Produce simplified expected-loss and scenario-based risk comparisons. | Traceable baseline/stress summaries. |
| BR-005 | Management information: Provide interpretable portfolio dashboards, tables and reports. | Report figures reconcile to source. |
| BR-006 | Technology comparison: Demonstrate SAS and Python analytical implementations and document differences. | Controlled input mapping and comparison exceptions. |
| BR-007 | Validation and provenance: Support traceable inputs, outputs, logs, quality controls and exception management. | Test/evidence references and issue records. |
| BR-008 | Methodology transparency: Distinguish rule-based Phase 1 from planned statistical Phase 2. | No unsupported statistical modelling or compliance claims. |

## 7. Retail and Wholesale business interpretation

**Retail:** Mortgage, Personal Loan, Auto Loan and Credit Card categories; synthetic credit score, income, LTV, DTI, delinquency, exposure and PD/LGD/EAD fields support illustrative retail portfolio analysis.

**Wholesale:** Corporate Loan, SME Loan, Trade Finance and Project Finance categories support synthetic facility/product exposure reporting. No independently calibrated obligor ratings, industry risk model or collateral workout model is implied.

The 200K dataset is synthetic, and common generation rules can apply to both segments. Business users should not interpret generated values as actual bank portfolio distributions.

## 8. Constraints, assumptions and risks

- **Data:** SAS Module 01 recorded 200K observations and 24 variables; standalone Python generator defines 20 columns, while Python validation notebook reads the 24-column SAS CSV.
- **Dependency:** Cross-platform comparisons require aligned input snapshots, schema mapping and consistent rule definitions.
- **Evidence:** Original source and selected logs exist, but complete DATA/OUTPUT/screenshot inventories were not included in the supplied consolidated review.
- **Known exception:** SAS Module 10 log records missing `BANK.BENCHMARKING_RESULTS.DATA` errors.
- **Regulatory:** Outputs are educational/management-oriented, not approved regulatory submissions.

## 9. Business acceptance and governance

Acceptance is proposed retrospectively. A requirement may be **implemented** without having **verified test evidence**. Review statuses and supporting artifacts are maintained in the RTM. Formal stakeholder sign-off is **not applicable / not obtained** for this independent portfolio.

## 10. Phase 2 boundary

Statistical PD/LGD/EAD model estimation, calibration, discrimination, out-of-time validation, back-testing and model governance are planned in Phase 2, and are not Phase 1 deliverables.

## Basis and references

- Existing V5 Phase 1 SAS/Python scripts, notebooks and selected logs in the previously supplied consolidated source review.
- Historical SAS Module 01 log and saved Python Module 01 validation notebook.
- [IIBA requirements traceability guidance](https://production.iiba.org/contentassets/7d0078edc4b842649ce8f91f1155268f/all-task-cards-req-and-designs-life-cycle-mgmt.pdf).

