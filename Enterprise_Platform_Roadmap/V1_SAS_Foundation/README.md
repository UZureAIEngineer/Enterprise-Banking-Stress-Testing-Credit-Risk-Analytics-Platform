# V1 | SAS Foundation

**Enterprise Banking Stress Testing & Credit Risk Analytics Platform**  
**Track:** Traditional banking stress testing and credit risk analytics  
**Technology:** SAS  
**Historical portfolio scale:** 10,000 records  
**Repository component:** `Enterprise_Platform_Roadmap/V1_SAS_Foundation/`

> **Historical artifact disclosure:** V1 represents the original traditional **10K portfolio** implementation. The SAS source scripts remain available in this repository. Historical execution logs, generated results, and screenshots were lost during a repository/storage cleanup and are **not currently available as execution evidence**. Recovery of copies or commit-history references may be investigated separately. The presence of source scripts must not be interpreted as proof of a newly verified execution.

## 1. Project overview

V1 documents the SAS foundation of a self-directed banking stress-testing and credit-risk analytics portfolio. It presents a traditional, modular workflow from input validation and data preparation through risk segmentation, scenario construction, stress impacts, expected credit loss (ECL) calculation, portfolio reporting, and a Power BI-oriented export step.

The **10,000-record** scale describes the historical original portfolio. It is **not** a claim that the corresponding input dataset or its original generated results can presently be downloaded or reproduced from this folder.

### Business context

Bank credit portfolios can be assessed under baseline and adverse scenarios to understand how changing economic assumptions could affect credit-risk measures and loss estimates. V1 is an educational implementation of that workflow, not an institution-approved capital, accounting, or regulatory reporting system.

### Objectives

- Organize traditional SAS analytics as an auditable sequence of modules.
- Represent input-quality, portfolio preparation and risk-segmentation stages.
- Show an analytical path from economic scenarios to PD/LGD stress impact, ECL and reporting.
- Provide an export-oriented endpoint for downstream visualization.
- Retain original source logic as historical portfolio evidence, while transparently identifying missing run artifacts.

## 2. Historical scope and current availability

| Area | Status | Interpretation |
|---|---|---|
| Original traditional portfolio | Historical 10K implementation | Portfolio scale was 10,000 records in the original work. |
| SAS source code | **Retained** | Modular scripts are present under `SAS_Scripts/`. |
| Original execution logs | **Lost during cleanup** | No original log-based verification is claimed here. |
| Generated results / datasets | **Lost during cleanup** | Original output values cannot be cited as currently available. |
| Screenshots | **Lost during cleanup** | No historical visual run evidence is presently linked. |
| Original folder layout | Partially reconstructed / reorganized | The current file paths reflect the surviving GitHub organization. |
| Restoration or re-execution | Not part of this README's current evidence | A later recovery or rerun would be documented with its actual date. |

## 3. Current repository layout

The following navigation reflects the visible GitHub folder names. **Some V1 module directories themselves end in `.sas`**, and contain the script of the same name plus a module README.

```text
V1_SAS_Foundation/
├── SAS_Scripts/
│   ├── 01_Input_Validation.sas/
│   ├── 02_Data_Preparation.sas/
│   ├── 03_Risk_Segmentation.sas/
│   ├── 04_Scenario_Creation.sas/
│   ├── 05_Scenario_Application.sas/
│   ├── 06_PD_Stress_Impact.sas/
│   ├── 07_LGD_Stress_Impact.sas/
│   ├── 08_ECL_Calculation.sas/
│   ├── 09_Portfolio_Stress_Reporting.sas/
│   ├── 10_Export_For_PowerBI.sas/
│   └── README.md
└── README.md
```

## 4. SAS module catalogue

The descriptions below explain each module's **intended function from its repository naming and historical project scope**. Exact variables, rules, formulas, parameter values and output filenames must be taken from the source code, rather than assumed from these labels.

| Module | Repository folder | Functional responsibility |
|---|---|---|
| 01 | [`01_Input_Validation.sas/`](SAS_Scripts/01_Input_Validation.sas/) | Input file, field and basic validation stage. |
| 02 | [`02_Data_Preparation.sas/`](SAS_Scripts/02_Data_Preparation.sas/) | Prepare analytic fields and data for subsequent modules. |
| 03 | [`03_Risk_Segmentation.sas/`](SAS_Scripts/03_Risk_Segmentation.sas/) | Organize exposures into risk-oriented segments. |
| 04 | [`04_Scenario_Creation.sas/`](SAS_Scripts/04_Scenario_Creation.sas/) | Define stress-scenario assumptions. |
| 05 | [`05_Scenario_Application.sas/`](SAS_Scripts/05_Scenario_Application.sas/) | Apply scenario assumptions to portfolio analytics. |
| 06 | [`06_PD_Stress_Impact.sas/`](SAS_Scripts/06_PD_Stress_Impact.sas/) | Analyze the scenario effect on probability-of-default measures. |
| 07 | [`07_LGD_Stress_Impact.sas/`](SAS_Scripts/07_LGD_Stress_Impact.sas/) | Analyze the scenario effect on loss-given-default measures. |
| 08 | [`08_ECL_Calculation.sas/`](SAS_Scripts/08_ECL_Calculation.sas/) | Calculate a project-defined expected-loss measure. |
| 09 | [`09_Portfolio_Stress_Reporting.sas/`](SAS_Scripts/09_Portfolio_Stress_Reporting.sas/) | Prepare portfolio-level stress outputs and reporting. |
| 10 | [`10_Export_For_PowerBI.sas/`](SAS_Scripts/10_Export_For_PowerBI.sas/) | Prepare an output interface intended for Power BI consumption. |

See the [`SAS_Scripts` index](SAS_Scripts/README.md) and the module folders for surviving source code and any detailed explanations.

## 5. Logical processing sequence

The module numbering conveys the intended analytical flow:

1. **Quality gate:** evaluate inputs and prepare usable analytical records.
2. **Portfolio view:** establish segmentation and the basic risk context.
3. **Scenario design:** specify and apply economic stress assumptions.
4. **Impact measures:** examine PD and LGD effects under scenarios.
5. **Loss and communication:** derive project-defined ECL, create portfolio reporting and export a visualization-oriented dataset.

This is an architectural description, **not a verified claim** that all intermediate datasets or validations are currently reproducible.

## 6. Risk methodology and interpretation

- **PD (Probability of Default):** a credit risk measure representing the likelihood of default within a defined context.
- **LGD (Loss Given Default):** the loss proportion or measure conditional on default, as defined by the project rules.
- **ECL (Expected Credit Loss):** a loss estimate using project-specific risk inputs and calculation rules.
- **Stress scenario:** a set of assumptions used to examine departures from baseline conditions.

V1 is described as **traditional, rule-based portfolio analytics**. No claim is made that statistical PD/LGD models were trained, calibrated or independently validated, or that its ECL implementation satisfies the complete requirements of IFRS 9 or CECL. Consult the retained scripts for the actual mathematical implementations.

## 7. Inputs, outputs and dependencies

**Inputs:** The historical 10K portfolio and any scenario/parameter files referenced by the scripts formed the original analytical context. Their current availability and schemas are not established by the folder screenshot.

**Processing dependencies:** The modules are presented in numerical order. Actual SAS `LIBNAME`, macro, file path and intermediate-dataset dependencies must be read from each source script before execution.

**Outputs:** Portfolio-preparation results, scenario impacts, expected-loss summaries, reporting datasets and a Power BI-oriented export are functional output categories. Their historical files were lost during cleanup; this README does not invent artifact names, result values or locations.

## 8. Evidence, quality and reproducibility

### Evidence presently available

- Surviving SAS scripts in the ten module folders.
- Existing module-level README files where present.
- GitHub repository structure and any accessible commit records of retained source files.

### Evidence presently unavailable

- Original execution logs and timestamps from the lost logs.
- Generated datasets and tabular/HTML/PDF results from the historical run.
- Original screenshots and run-level validation records.

**Verification boundary:** Code inspection can establish intended transformations and assertions; it cannot independently certify that those steps passed in the historical run. Any future recovered artifact should retain its original context and date. A later rerun, if undertaken, is separate reconstruction evidence, not retroactive proof of the original execution.

## 9. Relationship to subsequent portfolio tracks

| Track | Relationship to V1 |
|---|---|
| [V3 Python Migration](../V3_Python_Migration/) | Companion traditional 10K-domain migration track, preserving a separate Python implementation. |
| [V5 Statistical Risk Modelling](../V5_Statistical_Risk_Modelling/) | Later **200K synthetic Retail/Wholesale** work: Phase 1 is rule-based SAS/Python analytics; statistical modelling belongs to **planned Phase 2**. |

These are related portfolio stages, not claims of record-level reconciliation between currently unavailable V1 datasets and later V5 outputs.

## 10. Limitations and disclosure

- This repository is a **self-directed educational/portfolio demonstration**, not a client production deployment.
- No proprietary banking records or client datasets are represented as part of the public portfolio.
- The historical 10K results and their original execution timestamps cannot presently be verified from lost logs or screenshots.
- Recovery assessments may use surviving Git history or independent copies **without changing the current program structure**; recovery success is not assumed.
- No current regulatory certification, independent model validation or production-readiness assessment is implied.

## 11. Navigation

- [SAS scripts and module documentation](SAS_Scripts/)
- [Enterprise platform roadmap](../README.md)
- [V3 Python migration](../V3_Python_Migration/)
- [V5, 200K rule-based Phase 1 / planned statistical Phase 2](../V5_Statistical_Risk_Modelling/)

---

**Documentation status:** Historical source-code preservation with explicit disclosure of missing run evidence.  
**Implementation classification:** Traditional SAS-based credit risk and stress-testing portfolio work; original 10K track.
