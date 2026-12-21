# Banking Stress Testing & Credit Risk Analytics Platform

**200K synthetic portfolio | Retail 100K + Wholesale 100K | SAS + Python**

End-to-end Banking Stress Testing Framework for rule-based PD, LGD, EAD and ECL analysis across Retail and Wholesale credit portfolios, with scenario-based stress projections and SAS vs Python benchmarking.

`SAS` `Python` `SQL` `Power BI` `IFRS 9` `Basel`

---

## Portfolio Summary

| Portfolio | Accounts | Segments |
|---|---:|---|
| Retail | 100,000 | Mortgage, Credit Card, Auto, Personal Loan |
| Wholesale | 100,000 | SME, Large Corporate, Commercial Real Estate |
| **Total** | **200,000** | Synthetic data generated for portfolio analytics |

> Synthetic data only. No client or confidential data used. Currency: USD (synthetic portfolio).

## Modelling Approach - Current Version

Current completed version is **rule-based PD/LGD/EAD stress testing**, not statistical model development.

- **PD:** Assigned by segment, risk band, rating / score band, LTV and DTI rules
- **LGD:** Assigned by product, collateral type and LTV / security rules
- **EAD:** Outstanding balance plus credit conversion factor (CCF) on undrawn limits
- **ECL:** Calculated as **ECL = PD x LGD x EAD**
- **Stress:** Rule-based macro overlays / multipliers applied to PD and LGD under each scenario

Statistical PD/LGD model development (logistic regression, scorecards, model validation, AUC/Gini) is planned as a future phase.

## What This Platform Does

- Generates a realistic Retail + Wholesale credit portfolio
- Assigns rule-based PD, LGD and EAD at account level
- Calculates Expected Credit Loss (ECL) at portfolio level
- Applies Baseline, Adverse and Severe stress scenarios
- Produces ECL and loss projections for MI reporting
- Benchmarks SAS vs Python implementation for migration validation

## Modules Completed

| Module | Topic | Status |
|---|---|---|
| 01 | Enterprise Portfolio Generator - 200K Accounts | Completed |
| 02 | Risk Feature Engineering | Completed |
| 03 | Risk Segmentation | Completed |
| 04 | PD Analytics - Rule-Based | Completed |
| 05 | LGD Analytics - Rule-Based | Completed |
| 06 | EAD Analytics - Rule-Based | Completed |
| 07 | ECL Calculation | Completed |
| 08 | Stress Testing Scenarios | Completed |
| 09 | Executive Risk Dashboard / MI Reporting | Completed |
| 10 | SAS vs Python Benchmarking | Completed |

## Module 08 Results - Stress Testing Summary

200,000 accounts. Rule-based PD/LGD overlays applied by scenario. Currency: USD (synthetic portfolio).

| Scenario | Accounts | Total ECL (USD) | Avg ECL (USD) | Uplift vs Baseline |
|---|---:|---:|---:|---:|
| Baseline | 200,000 | 18,547,760,503 | 92,739 | - |
| Adverse | 200,000 | 26,778,329,226 | 133,892 | +44.4% |
| Severe | 200,000 | 36,724,565,795 | 183,623 | +98.1% |

Python results shown. SAS implementation reconciles within 0.25% across all scenarios, see Module 10 SAS vs Python Benchmarking.

## Stress Testing Approach

1. **Segmentation:** Retail and Wholesale portfolios with sub-segments
2. **Rule-Based Assignment:** PD/LGD/EAD by segment, risk band, collateral and exposure rules
3. **Scenario Application:** Rule-based macro overlays to PD and LGD - unemployment, GDP, house prices, interest rates
4. **ECL Projection:** Baseline vs Stress ECL
5. **Validation:** Range checks, portfolio totals, movement explanation, SAS vs Python reconciliation

Framework reference: UK PRA Bank Capital Stress Test (BCST) concepts, group internal stress testing concepts, IFRS 9 ECL and Basel credit risk principles. 
Synthetic portfolio for learning and portfolio demonstration, not a regulatory submission.

## Repository Structure

- `Enterprise_Platform_Roadmap/` - Platform versions: SAS Foundation, SQL/PostgreSQL, Python Migration, AI Risk Insights, Statistical Risk Modelling (future phase), Azure AI
- Detailed module code, outputs and screenshots are inside the platform folders

## Technology

SAS, Python (pandas, numpy), SQL, PostgreSQL, Power BI, Jupyter Notebook

## Author

**Umesh Zure** - Senior Data & Analytics Professional  
Banking Risk | Retail & FMCG | Manufacturing  
GitHub: https://github.com/UZureAIEngineer
