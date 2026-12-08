/*********************************************************************
 PROGRAM      : 02_Load_Enterprise_Portfolio_200K.sql
 PROJECT      : Enterprise Banking Stress Testing Platform
 VERSION      : V2 SQL PostgreSQL
 DOMAIN       : Banking / Credit Risk / Stress Testing

 PURPOSE      :
     Load the existing 200,000-record Enterprise Banking portfolio
     into PostgreSQL for SQL-based risk analytics and stress testing.

     PostgreSQL consumes the SAME synthetic portfolio dataset used
     across the existing SAS and Python implementations.

     This module does NOT generate a new portfolio.

 SOURCE DATA  :
     Enterprise_Platform_Roadmap/
     V5_Statistical_Risk_Modelling/
     DATA/
     enterprise_portfolio_200k.csv

 LOCAL SOURCE :
     E:/UZureAIEngineer/
     Enterprise-Banking-Stress-Testing-Credit-Risk-Analytics-Platform/
     Enterprise_Platform_Roadmap/
     V5_Statistical_Risk_Modelling/
     DATA/
     enterprise_portfolio_200k.csv

 TARGET       :
     Database : banking_stress_testing
     Schema   : stress_testing
     Table    : enterprise_portfolio_200k

 EXPECTED     :
     Total Records     : 200,000
     Retail Records    : 100,000
     Wholesale Records : 100,000

 DEPENDENCY   :
     01_Create_Enterprise_Portfolio_Table.sql

 EXECUTION    :
     Execute through psql.

     The \copy instruction is a psql client command and therefore
     reads the source CSV from the local client machine.

 RELOAD MODE  :
     CONTROLLED FULL REFRESH

     Existing target rows are removed using TRUNCATE before the
     source portfolio is loaded.

 SECURITY     :
     No credentials are stored in this script.
     Do not commit database passwords or other secrets to GitHub.

 NOTE         :
     The large source CSV is maintained in the local project DATA
     directory and is not required to be stored in the remote
     GitHub repository.
*********************************************************************/


/*********************************************************************
 STEP 01 - EXECUTION CONTEXT
 PURPOSE:
     Capture execution start information and verify that the script
     is running against the intended PostgreSQL database.
*********************************************************************/
\set ON_ERROR_STOP on

SELECT
    clock_timestamp() AS execution_start_time,
    current_database() AS database_name,
    current_user AS database_user;


/*********************************************************************
 STEP 02 - VERIFY TARGET TABLE EXISTS

 EXPECTED:
     table_schema = stress_testing
     table_name   = enterprise_portfolio_200k
*********************************************************************/

SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'stress_testing'
  AND table_name = 'enterprise_portfolio_200k';


/*********************************************************************
 STEP 03 - PRE-LOAD RECORD COUNT

 PURPOSE:
     Capture the number of records already present before the
     controlled full refresh.

 CURRENT EXPECTED RESULT:
     200,000 records may already exist because the initial load
     was performed manually during PostgreSQL setup/testing.
*********************************************************************/

SELECT
    COUNT(*) AS pre_load_record_count
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 04 - CONTROLLED FULL REFRESH

 PURPOSE:
     Ensure the load module is rerunnable.

     Without this step, rerunning the source load against an already
     populated table would conflict with the PRIMARY KEY / UNIQUE
     constraints on identifiers.

 EFFECT:
     Removes existing target records while preserving:
       - table definition
       - primary key
       - unique constraints
       - CHECK constraints
       - schema ownership
*********************************************************************/

TRUNCATE TABLE stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 05 - POST-TRUNCATE VERIFICATION

 EXPECTED:
     0 records
*********************************************************************/

SELECT
    COUNT(*) AS record_count_after_truncate
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 06 - LOAD ENTERPRISE PORTFOLIO

 SOURCE:
     Existing 200K Banking portfolio generated for the enterprise
     stress-testing project.

 SOURCE COLUMNS:
      1. CUSTOMER_ID
      2. LOAN_ID
      3. PORTFOLIO_TYPE
      4. PRODUCT_TYPE
      5. REGION
      6. DELINQUENCY_BUCKET
      7. RECORD_ID
      8. PRODUCT_RANDOM
      9. REGION_RANDOM
     10. CREDIT_SCORE
     11. ANNUAL_INCOME
     12. LOAN_AMOUNT
     13. OUTSTANDING_BALANCE
     14. LTV
     15. DTI
     16. YEARS_ON_BOOK
     17. RANDOM_DPD
     18. GDP_GROWTH_RATE
     19. UNEMPLOYMENT_RATE
     20. INTEREST_RATE
     21. PD
     22. LGD
     23. EAD
     24. OBSERVED_DEFAULT

 EXPECTED psql RESULT:
     COPY 200000
*********************************************************************/

\copy stress_testing.enterprise_portfolio_200k (customer_id, loan_id, portfolio_type, product_type, region, credit_score, annual_income, loan_amount, outstanding_balance, ltv, dti, years_on_book, delinquency_bucket, gdp_growth_rate, unemployment_rate, interest_rate, pd, lgd, ead, observed_default) FROM 'E:/UZureAIEngineer/Enterprise-Banking-Stress-Testing-Credit-Risk-Analytics-Platform/Enterprise_Platform_Roadmap/V5_Statistical_Risk_Modelling/DATA/enterprise_portfolio_200k.csv' WITH (FORMAT CSV, HEADER TRUE)

/*********************************************************************
 STEP 07 - POST-LOAD RECORD COUNT

 EXPECTED:
     post_load_record_count = 200000
*********************************************************************/

SELECT
    COUNT(*) AS post_load_record_count
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 08 - PORTFOLIO SPLIT RECONCILIATION

 EXPECTED:
     RETAIL     = 100000
     WHOLESALE  = 100000
*********************************************************************/

SELECT
    portfolio_type,
    COUNT(*) AS record_count
FROM stress_testing.enterprise_portfolio_200k
GROUP BY portfolio_type
ORDER BY portfolio_type;


/*********************************************************************
 STEP 09 - IDENTIFIER RECONCILIATION

 EXPECTED:
     total_records       = 200000
     distinct_record_ids = 200000
     distinct_loan_ids   = 200000

 PURPOSE:
     Provide immediate evidence that the load did not introduce
     duplicate identifiers or lose source records.
*********************************************************************/

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS distinct_customer_ids,
    COUNT(DISTINCT loan_id) AS distinct_loan_ids
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 10 - RECORD-ID BOUNDARY CHECK

 EXPECTED:
     min_record_id = 1
     max_record_id = 200000
*********************************************************************/
/*****************************************************************************
SELECT
    MIN(record_id) AS min_record_id,
    MAX(record_id) AS max_record_id
FROM stress_testing.enterprise_portfolio_200k;
********************************************************************************/


/*********************************************************************
 STEP 11 - SOURCE/TARGET STRUCTURAL CHECK

EXPECTED:
PostgreSQL target table contains 20 columns.
*********************************************************************/

SELECT
    COUNT(*) AS target_column_count
FROM information_schema.columns
WHERE table_schema = 'stress_testing'
  AND table_name = 'enterprise_portfolio_200k';


/*********************************************************************
 STEP 12 - LOAD COMPLETION SUMMARY

 EXPECTED:
     execution_status = POSTGRESQL PORTFOLIO LOAD COMPLETED
     records_loaded   = 200000
*********************************************************************/

SELECT
    'POSTGRESQL PORTFOLIO LOAD COMPLETED' AS execution_status,
    current_database() AS database_name,
    COUNT(*) AS records_loaded,
    clock_timestamp() AS execution_end_time
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 LOAD ACCEPTANCE CRITERIA

 The load is considered successfully reconciled when:

     [1] psql reports:
             COPY 200000

     [2] Post-load record count:
             200000

     [3] Portfolio distribution:
             RETAIL     = 100000
             WHOLESALE  = 100000

     [4] Identifier reconciliation:
             Total Records       = 200000
             Distinct Record IDs = 200000
             Distinct Loan IDs   = 200000

     [5] Record ID boundaries:
             Minimum = 1
             Maximum = 200000

     [6] Target structure:
             24 columns

 Detailed business and data-quality validation is intentionally
 separated into:

     03_Data_Validation.sql
*********************************************************************/


/*********************************************************************
 NEXT MODULE
*********************************************************************

 03_Data_Validation.sql

 Planned validations include:

     - Total record reconciliation
     - Null analysis
     - Duplicate analysis
     - Portfolio distribution
     - Product distribution
     - Region distribution
     - Delinquency distribution
     - Credit score range validation
     - Financial-value validation
     - LTV / DTI validation
     - Macroeconomic variable validation
     - PD range validation
     - LGD range validation
     - EAD reconciliation
     - Observed-default validation
     - Portfolio summary statistics

*********************************************************************/


/*********************************************************************
 END OF PROGRAM
*********************************************************************/