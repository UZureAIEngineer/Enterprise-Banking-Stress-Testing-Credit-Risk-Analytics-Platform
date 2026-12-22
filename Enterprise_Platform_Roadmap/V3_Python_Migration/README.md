# V3 | Python Migration

**Enterprise Banking Stress Testing & Credit Risk Analytics Platform**  
**Track:** Traditional SAS-to-Python analytics modernization  
**Technology:** Python  
**Historical portfolio scale:** 10,000 records  
**Repository component:** `Enterprise_Platform_Roadmap/V3_Python_Migration/`

> **Historical artifact disclosure:** V3 is the Python counterpart to the original traditional **10K banking portfolio** workflow. Python source scripts have been retained. Historical execution logs, generated results and screenshots were lost during the repository/storage cleanup. These missing outputs are **not presented as currently verified artifacts**. Historical Git objects or separate copies may be investigated later, if available.

## 1. Project overview

V3 represents a self-directed migration of a traditional banking credit-risk and stress-testing workflow from **SAS to Python**. The modules mirror the main stages of the earlier SAS foundation: validation, data preparation, risk segmentation, scenarios, PD/LGD impacts, expected credit loss, reporting and export for Power BI.

The historical implementation used a **10,000-record portfolio**. This number describes the earlier project context; it does not imply that the original input dataset or Python-run output files remain in the repository.

### Business and modernization goals

- Preserve the business meaning of traditional banking risk calculations while changing the implementation language.
- Separate processing into traceable Python modules.
- Demonstrate migration concepts such as data transformation, scenario processing and analytical reporting.
- Enable a comparable workflow structure for SAS and Python source-level review.
- Make historical evidence limitations explicit following repository cleanup.

## 2. Historical scope and availability

| Area | Status | Interpretation |
|---|---|---|
| Original traditional Python portfolio | Historical 10K implementation | An earlier SAS-to-Python portfolio track. |
| Python source code | **Retained** | Scripts remain organized in `python_scripts/` module folders. |
| Historical run logs | **Lost during cleanup** | No original Python log results are claimed. |
| Generated outputs/results | **Lost during cleanup** | Original metrics, datasets and reports are not available for inspection here. |
| Screenshots | **Lost during cleanup** | Original execution screenshots are not supplied as evidence. |
| SAS-to-Python parity results | **Not currently verifiable from lost outputs** | Conceptual workflow similarity does not prove numerical equivalence. |
| Original organization | Repository recovery/reorganization occurred | Current folders are the surviving published structure. |

## 3. Current repository layout

The GitHub screenshot identifies the following directories inside `python_scripts/`:

```text
V3_Python_Migration/
├── python_scripts/
│   ├── 01_Input_Validation/
│   ├── 02_Data_Preparation/
│   ├── 03_Risk_Segmentation/
│   ├── 04_Scenario_Creation/
│   ├── 05_Scenario_Application/
│   ├── 06_PD_Stress_Impact/
│   ├── 07_LGD_Stress_Impact/
│   ├── 08_ECL_Calculation/
│   ├── 09_Portfolio_Stress_Reporting/
│   ├── 10_Export_For_PowerBI/
│   └── README.md
└── README.md
```

Individual Python script filenames and any notebooks inside these folders are **not specified by the screenshot**; they should be taken from each directory's actual inventory rather than assumed.

## 4. Python module catalogue

These functional descriptions follow the visible folder labels and the historical workflow; exact implementation details can be determined only from the retained code.

| Module | Folder | Intended role |
|---|---|---|
| 01 | [`01_Input_Validation/`](python_scripts/01_Input_Validation/) | Examine incoming portfolio inputs and quality conditions. |
| 02 | [`02_Data_Preparation/`](python_scripts/02_Data_Preparation/) | Prepare and transform analytical input datasets. |
| 03 | [`03_Risk_Segmentation/`](python_scripts/03_Risk_Segmentation/) | Assign or summarize portfolio risk segments. |
| 04 | [`04_Scenario_Creation/`](python_scripts/04_Scenario_Creation/) | Construct stress-scenario assumptions. |
| 05 | [`05_Scenario_Application/`](python_scripts/05_Scenario_Application/) | Apply scenarios to analytical fields. |
| 06 | [`06_PD_Stress_Impact/`](python_scripts/06_PD_Stress_Impact/) | Assess scenario effects on PD measures. |
| 07 | [`07_LGD_Stress_Impact/`](python_scripts/07_LGD_Stress_Impact/) | Assess scenario effects on LGD measures. |
| 08 | [`08_ECL_Calculation/`](python_scripts/08_ECL_Calculation/) | Calculate a project-defined expected-credit-loss result. |
| 09 | [`09_Portfolio_Stress_Reporting/`](python_scripts/09_Portfolio_Stress_Reporting/) | Prepare portfolio stress summaries and reports. |
| 10 | [`10_Export_For_PowerBI/`](python_scripts/10_Export_For_PowerBI/) | Prepare an export intended for dashboard/reporting workflows. |

Navigate to the [`python_scripts` index](python_scripts/README.md) and module source for exact dependencies and implementation.

## 5. Migration design: business equivalence vs technical equivalence

A SAS-to-Python migration can be evaluated at several different levels:

| Dimension | What it means for this portfolio | Current evidence status |
|---|---|---|
| **Workflow correspondence** | Same ten named analytical stages across V1 and V3. | Visible from folder structures. |
| **Business-rule correspondence** | Matching segmentation, stress assumptions and calculation definitions. | Requires source-by-source review. |
| **Schema correspondence** | Inputs and outputs have compatible fields, types and keys. | Not established from screenshots. |
| **Numerical reconciliation** | Comparable results for an aligned input snapshot, including rounding and missing-value behavior. | Historical result files unavailable. |
| **Execution verification** | Logs, checks and reports substantiate specific runs. | Historical run artifacts lost. |
| **Operational performance** | Comparable recorded run times and resource use. | Cannot be established from missing logs. |

The repository demonstrates a **migration-oriented code structure**, not a claim that production deployment, formal user acceptance testing or full SAS/Python parity has been established.

## 6. Logical workflow

1. **Input and preparation:** validate source records and construct prepared analytical data.
2. **Risk understanding:** classify portfolio risk using logic defined by the scripts.
3. **Scenario analysis:** build and apply predefined stress assumptions.
4. **Risk impacts:** evaluate PD/LGD changes under the scenarios.
5. **Aggregate results:** calculate project-defined ECL, prepare stress reporting and export an analytical dataset for visualization.

This describes the module design. Exact formulas, values, package imports and paths should be read from the scripts; none are invented here.

## 7. Credit-risk concepts and boundaries

- **PD:** Probability of Default; definitions and transformations depend on the implemented rules.
- **LGD:** Loss Given Default; implementation may follow project-specific assumptions.
- **ECL:** Expected Credit Loss; calculation scope must be assessed against the source code before comparison with credit-loss accounting frameworks.
- **Scenario analysis:** predefined shocks or assumptions applied to portfolio metrics.

V3 is described as **traditional rule-based analytics / migration work**, not a trained statistical modelling implementation. It does not claim independently validated predictive credit models or full regulatory compliance.

## 8. Inputs, outputs and dependency handling

- **Historical source data:** original 10K portfolio. The present availability of its data files is not established.
- **Technical inputs:** Python scripts and any supporting paths, libraries or configuration referenced within them.
- **Intermediate outputs:** data-preparation, segmentation and stress results defined by the code, but not currently available from the original run.
- **Final outputs:** project-intended stress reporting and Power BI-oriented export; historical artifacts were lost during cleanup.

Package versions, exact commands, output formats and operating system requirements should not be inferred from folder names. The retained scripts are the source of truth for those details.

## 9. Surviving evidence and limitations

### Available

- Python source files in the ten module directories, as reported in the project history.
- The visible GitHub directory list and `python_scripts/README.md`.
- Surviving repository history, to the extent it remains reachable.

### Unavailable

- Original logs and their associated execution timestamps.
- Original output files, statistical result tables and generated reports.
- Original screenshots and linked artifact-level validation evidence.

**Reproducibility statement:** The code can be reviewed without recreating the past execution. If recovery or re-execution ever occurs, recovered historical evidence and newly generated evidence should remain separately dated and labelled. No new run is represented by this documentation.

## 10. Relationship to V1 and V5

| Track | Relationship |
|---|---|
| [V1 SAS Foundation](../V1_SAS_Foundation/) | Original traditional **10K** SAS counterpart and source-side workflow. |
| [V5 Statistical Risk Modelling](../V5_Statistical_Risk_Modelling/) | Later **200K Retail/Wholesale** implementation, with **Phase 1 rule-based SAS/Python** work and **Phase 2 statistical modelling planned**. |

The 10K historical migration and the later 200K implementation should remain distinct. V3 is not described as containing V5's 200K dataset, models or current artifact inventory.

## 11. Portfolio integrity and disclosure

- This is a **self-led technical portfolio**, not a claim of banking-client production deployment.
- The retained Python scripts support code-level historical continuity; they do not replace missing execution evidence.
- Dataset provenance, model performance, measured scalability improvements and numerical SAS/Python parity are **not asserted** without surviving artifacts.
- Cleanup-related artifact loss is documented openly rather than concealed or reconstructed with fabricated dates.

## 12. Navigation

- [Python module source and index](python_scripts/)
- [V1 traditional SAS foundation](../V1_SAS_Foundation/)
- [V5 200K Phase 1 and planned modelling Phase 2](../V5_Statistical_Risk_Modelling/)
- [Enterprise platform roadmap](../README.md)

---

**Documentation status:** Historical source-code preservation with missing run artifacts disclosed.  
**Implementation classification:** Traditional Python migration, original 10K credit-risk and stress-testing track.
