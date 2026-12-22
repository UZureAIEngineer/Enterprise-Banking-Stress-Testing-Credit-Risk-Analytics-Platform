
# V5 Phase 1 | Requirements Traceability Matrix (RTM)

> **Document status:** Retrospective Business Analysis specification for an independent synthetic-data portfolio. These requirements are reconstructed from existing SAS/Python Phase 1 work, not client-elicited, signed-off or regulatory-approved requirements. Phase 1 is rule-based; statistical PD/LGD/EAD modelling is reserved for the unimplemented V5 Phase 2.

## 1. Traceability purpose and control

Each business requirement maps to functional requirements, the relevant SAS and Python modules, proposed tests, and actual or pending execution evidence. Requirements traceability supports coverage and change-impact analysis; it does not imply test sign-off.

## 2. Status definitions

| Status | Interpretation |
|---|---|
| Implemented, evidence pending | Source logic exists; specific test evidence has not been reviewed |
| Recorded evidence, review pending | Log/notebook output exists; acceptance assertions not fully reconciled |
| Verified | Test expected/actual values reviewed and signed by an identified reviewer |
| Exception | Failure, missing data or unresolved discrepancy recorded |
| Planned | Not yet implemented; excludes V5 Phase 2 from Phase 1 coverage |

## 3. BR → FR → module → test traceability

| BR | FR | Module | Test | Evidence state |
|---|---|---|---|---|
| BR-001 | FR-001, FR-002 | 01 - Enterprise Portfolio Generator | TC-01 | Recorded evidence, review pending |
| BR-002 | FR-003, FR-004 | 02 - Risk Feature Engineering | TC-02 | Recorded evidence, review pending |
| BR-002 | FR-005 | 03 - Risk Segmentation | TC-03 | Recorded evidence, review pending |
| BR-003 | FR-006 | 04 - PD Analytics | TC-04 | Recorded evidence, review pending |
| BR-003 | FR-007 | 05 - LGD Analytics | TC-05 | Implemented, evidence pending |
| BR-003 | FR-008 | 06 - EAD Analytics | TC-06 | Implemented, evidence pending |
| BR-004 | FR-009 | 07 - ECL Calculation | TC-07 | Recorded evidence, review pending |
| BR-004 | FR-010 | 08 - Stress Testing | TC-08 | Recorded evidence, review pending |
| BR-005 | FR-011 | 09 - Executive Risk Dashboard | TC-09 | Recorded evidence, review pending |
| BR-006 | FR-012 | 10 - SAS vs Python Benchmarking | TC-10 | Exception |
| BR-007 | FR-013, FR-014 | All modules | TC-11 | Implemented, evidence pending |
| BR-008 | FR-015 | Documentation | TC-12 | Implemented, evidence pending |

## 4. Test cases and evidence register

| Test ID | Proposed test / acceptance | Available or required evidence |
|---|---|---|
| TC-01 | 200K count, 100K split, product whitelist, ID integrity, schema map. | SAS log and Python Module 01 notebook show 24-column dataset; separate Python generator defines 20 columns. |
| TC-02 | Check boundary conditions, formula, null handling and stack-specific thresholds. | Source scripts available; full outputs not included in reviewed bundle. |
| TC-03 | One valid segment per record, threshold/rank reconciliation. | Source scripts and selected SAS log. |
| TC-04 | Reconcile grouped counts, means, minima/maxima and EAD. | Source scripts and selected SAS log. |
| TC-05 | Check LGD range [0,1], group counts, loss severity interpretation. | Source scripts; corresponding log not supplied in consolidated bundle. |
| TC-06 | Nonnegative exposures, rule recalculation and audit totals. | Source scripts; corresponding log not supplied in consolidated bundle. |
| TC-07 | Sample PD x LGD x EAD recalculation, totals and exceptions. | Source scripts and selected SAS log. |
| TC-08 | Baseline/adverse scenario reconciliation, caps/floors, aggregate tie-out. | Source scripts and selected SAS log; full results not supplied. |
| TC-09 | Reconcile report figures to source aggregates; confirm generated assets. | Source scripts and selected SAS log; output inventory not supplied. |
| TC-10 | Aligned source snapshots, rules, rounding, exception list and tolerances. | SAS log contains missing BANK.BENCHMARKING_RESULTS.DATA errors; parity not established. |
| TC-11 | Check logs, timestamps, run status, output inventory and exceptions | Selected SAS logs exist; full inventory not supplied |
| TC-12 | Review Phase 1/Phase 2 terminology and regulatory claims | README and BRD/FRD review |

## 5. Evidence exceptions and gaps

- **EX-001:** SAS Module 10 recorded missing `BANK.BENCHMARKING_RESULTS.DATA` errors. Do not mark TC-10 verified.
- **EX-002:** SAS-generated/validated 24-column portfolio versus standalone Python generator 20-column output. Reconciliation mapping pending.
- **EX-003:** Python absolute and `__file__`-relative paths require execution-context review.
- **EX-004:** Full DATA, OUTPUT, LOGS and screenshot inventories were not included in the consolidated source-review bundle.

## 6. Requirement change and evidence governance

Record requirement ID, version, change reason, impacted SAS/Python modules, business rules, datasets, test cases, evidence IDs, review outcome and exception closure. Historical run dates must not be replaced by new commit dates.

## 7. Proposed evidence record schema

`Evidence_ID | BR_ID | FR_ID | Test_ID | Module | Stack | Source_Path | Input_Snapshot | Run_Date | Expected | Actual | Status | Exception_ID | Reviewer | Artifact_Link`

No external client sign-off or independent validation is claimed.

## Basis and references

- Existing V5 Phase 1 SAS/Python scripts, notebooks and selected logs in the previously supplied consolidated source review.
- Historical SAS Module 01 log and saved Python Module 01 validation notebook.
- [IIBA requirements traceability guidance](https://production.iiba.org/contentassets/7d0078edc4b842649ce8f91f1155268f/all-task-cards-req-and-designs-life-cycle-mgmt.pdf).


