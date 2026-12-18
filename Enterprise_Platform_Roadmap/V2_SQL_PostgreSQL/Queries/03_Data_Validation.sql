/*********************************************************************
 PROGRAM      : 03_Data_Validation.sql
 PROJECT      : Enterprise Banking Stress Testing Platform
 VERSION      : V2 SQL PostgreSQL
 DOMAIN       : Banking / Credit Risk / Stress Testing

 PURPOSE      :
     Perform comprehensive data-quality and reconciliation checks
     on the 200,000-record enterprise banking portfolio loaded into
     PostgreSQL.

 TARGET       :
     Database : banking_stress_testing
     Schema   : stress_testing
     Table    : enterprise_portfolio_200k

 EXPECTED     :
     Total Records     : 200,000
     Retail Records    : 100,000
     Wholesale Records : 100,000
     Target Columns    : 20

 DEPENDENCIES :
     01_Create_Enterprise_Portfolio_Table.sql
     02_Load_Enterprise_Portfolio_200K.sql

 VALIDATION SCOPE:
     01. Execution context
     02. Total record count
     03. Portfolio reconciliation
     04. Duplicate identifiers
     05. Critical NULL checks
     06. Product distribution
     07. Region distribution
     08. Delinquency distribution
     09. Credit score validation
     10. Financial-value validation
     11. LTV / DTI checks
     12. Macroeconomic range checks
     13. PD / LGD validation
     14. EAD reconciliation
     15. Observed-default validation
     16. Portfolio summary statistics
     17. Final validation summary

 NOTE:
     Validation failures should be investigated before downstream
     segmentation, risk analytics or stress-testing modules run.
*********************************************************************/

\set ON_ERROR_STOP on


/*********************************************************************
 STEP 01 - EXECUTION CONTEXT
*********************************************************************/

SELECT
    clock_timestamp() AS validation_start_time,
    current_database() AS database_name,
    current_user AS database_user;


/*********************************************************************
 STEP 02 - TOTAL RECORD COUNT

 EXPECTED:
     200000
*********************************************************************/

SELECT
    COUNT(*) AS total_records
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 03 - PORTFOLIO RECONCILIATION

 EXPECTED:
     RETAIL     = 100000
     WHOLESALE  = 100000
*********************************************************************/

SELECT
    portfolio_type,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS portfolio_pct
FROM stress_testing.enterprise_portfolio_200k
GROUP BY portfolio_type
ORDER BY portfolio_type;


/*********************************************************************
 STEP 04 - DUPLICATE IDENTIFIER VALIDATION

 EXPECTED:
     duplicate_customer_ids = 0
     duplicate_loan_ids     = 0
*********************************************************************/

SELECT
    COUNT(*) - COUNT(DISTINCT customer_id)
        AS duplicate_customer_ids,

    COUNT(*) - COUNT(DISTINCT loan_id)
        AS duplicate_loan_ids

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 05 - CRITICAL NULL VALIDATION

 EXPECTED:
     All results = 0
*********************************************************************/

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL)
        AS null_customer_id,

    COUNT(*) FILTER (WHERE loan_id IS NULL)
        AS null_loan_id,

    COUNT(*) FILTER (WHERE portfolio_type IS NULL)
        AS null_portfolio_type,

    COUNT(*) FILTER (WHERE product_type IS NULL)
        AS null_product_type,

    COUNT(*) FILTER (WHERE region IS NULL)
        AS null_region,

    COUNT(*) FILTER (WHERE credit_score IS NULL)
        AS null_credit_score,

    COUNT(*) FILTER (WHERE loan_amount IS NULL)
        AS null_loan_amount,

    COUNT(*) FILTER (WHERE outstanding_balance IS NULL)
        AS null_outstanding_balance,

    COUNT(*) FILTER (WHERE pd IS NULL)
        AS null_pd,

    COUNT(*) FILTER (WHERE lgd IS NULL)
        AS null_lgd,

    COUNT(*) FILTER (WHERE ead IS NULL)
        AS null_ead,

    COUNT(*) FILTER (WHERE observed_default IS NULL)
        AS null_observed_default

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 06 - PRODUCT DISTRIBUTION

 PURPOSE:
     Validate product composition across Retail and Wholesale
     portfolios.
*********************************************************************/

SELECT
    portfolio_type,
    product_type,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0
        / SUM(COUNT(*)) OVER (PARTITION BY portfolio_type),
        2
    ) AS pct_within_portfolio

FROM stress_testing.enterprise_portfolio_200k

GROUP BY
    portfolio_type,
    product_type

ORDER BY
    portfolio_type,
    record_count DESC,
    product_type;


/*********************************************************************
 STEP 07 - REGION DISTRIBUTION
*********************************************************************/

SELECT
    region,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS portfolio_pct

FROM stress_testing.enterprise_portfolio_200k

GROUP BY region
ORDER BY record_count DESC;


/*********************************************************************
 STEP 08 - DELINQUENCY DISTRIBUTION
*********************************************************************/

SELECT
    delinquency_bucket,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS portfolio_pct

FROM stress_testing.enterprise_portfolio_200k

GROUP BY delinquency_bucket
ORDER BY record_count DESC;


/*********************************************************************
 STEP 09 - CREDIT SCORE VALIDATION

 TABLE CONSTRAINT:
     300 <= credit_score <= 849

 EXPECTED:
     invalid_credit_score_records = 0
*********************************************************************/

SELECT
    MIN(credit_score) AS min_credit_score,
    MAX(credit_score) AS max_credit_score,
    ROUND(AVG(credit_score), 2) AS avg_credit_score,

    COUNT(*) FILTER (
        WHERE credit_score < 300
           OR credit_score > 849
    ) AS invalid_credit_score_records

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 10 - FINANCIAL VALUE VALIDATION

 EXPECTED:
     All invalid counts = 0
*********************************************************************/

SELECT
    COUNT(*) FILTER (
        WHERE annual_income < 0
    ) AS invalid_annual_income,

    COUNT(*) FILTER (
        WHERE loan_amount <= 0
    ) AS invalid_loan_amount,

    COUNT(*) FILTER (
        WHERE outstanding_balance < 0
    ) AS invalid_outstanding_balance,

    COUNT(*) FILTER (
        WHERE outstanding_balance > loan_amount
    ) AS balance_exceeds_loan_amount,

    COUNT(*) FILTER (
        WHERE ead < 0
    ) AS invalid_ead

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 11 - LTV / DTI / YEARS-ON-BOOK VALIDATION

 EXPECTED:
     All invalid counts = 0
*********************************************************************/

SELECT
    MIN(ltv) AS min_ltv,
    MAX(ltv) AS max_ltv,

    MIN(dti) AS min_dti,
    MAX(dti) AS max_dti,

    MIN(years_on_book) AS min_years_on_book,
    MAX(years_on_book) AS max_years_on_book,

    COUNT(*) FILTER (
        WHERE ltv < 40
           OR ltv > 100
    ) AS invalid_ltv,

    COUNT(*) FILTER (
        WHERE dti < 5
           OR dti > 60
    ) AS invalid_dti,

    COUNT(*) FILTER (
        WHERE years_on_book < 1
           OR years_on_book > 20
    ) AS invalid_years_on_book

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 12 - MACROECONOMIC VARIABLE VALIDATION

 Generator ranges from canonical portfolio logic:

     GDP Growth Rate   : -2 to 6
     Unemployment Rate :  2 to 10
     Interest Rate     :  4 to 12
*********************************************************************/

SELECT
    MIN(gdp_growth_rate) AS min_gdp_growth,
    MAX(gdp_growth_rate) AS max_gdp_growth,

    MIN(unemployment_rate) AS min_unemployment,
    MAX(unemployment_rate) AS max_unemployment,

    MIN(interest_rate) AS min_interest_rate,
    MAX(interest_rate) AS max_interest_rate,

    COUNT(*) FILTER (
        WHERE gdp_growth_rate < -2
           OR gdp_growth_rate > 6
    ) AS invalid_gdp_growth,

    COUNT(*) FILTER (
        WHERE unemployment_rate < 2
           OR unemployment_rate > 10
    ) AS invalid_unemployment,

    COUNT(*) FILTER (
        WHERE interest_rate < 4
           OR interest_rate > 12
    ) AS invalid_interest_rate

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 13 - PD / LGD VALIDATION

 EXPECTED:
     PD  : 0.0000 to 0.2000
     LGD : 0.0000 to 0.7000

     Invalid counts = 0
*********************************************************************/

SELECT
    MIN(pd) AS min_pd,
    MAX(pd) AS max_pd,
    ROUND(AVG(pd), 4) AS avg_pd,

    MIN(lgd) AS min_lgd,
    MAX(lgd) AS max_lgd,
    ROUND(AVG(lgd), 4) AS avg_lgd,

    COUNT(*) FILTER (
        WHERE pd < 0
           OR pd > 0.20
    ) AS invalid_pd,

    COUNT(*) FILTER (
        WHERE lgd < 0
           OR lgd > 0.70
    ) AS invalid_lgd

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 14 - EAD RECONCILIATION

 SOURCE LOGIC:
     EAD = OUTSTANDING_BALANCE

 EXPECTED:
     ead_balance_mismatches = 0
*********************************************************************/

SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE ead <> outstanding_balance
    ) AS ead_balance_mismatches,

    ROUND(SUM(outstanding_balance), 2)
        AS total_outstanding_balance,

    ROUND(SUM(ead), 2)
        AS total_ead

FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 15 - OBSERVED DEFAULT VALIDATION

 PURPOSE:
     Review default / non-default population.

 BOOLEAN representation:
     FALSE = Non-default
     TRUE  = Observed default
*********************************************************************/

SELECT
    observed_default,
    COUNT(*) AS record_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS portfolio_pct

FROM stress_testing.enterprise_portfolio_200k

GROUP BY observed_default
ORDER BY observed_default;


/*********************************************************************
 STEP 16 - PORTFOLIO SUMMARY STATISTICS

 PURPOSE:
     PostgreSQL equivalent of the high-level numerical portfolio
     summary used during source validation.
*********************************************************************/

SELECT
    COUNT(*) AS records,

    ROUND(AVG(credit_score), 2)
        AS avg_credit_score,

    ROUND(AVG(annual_income), 2)
        AS avg_annual_income,

    ROUND(AVG(loan_amount), 2)
        AS avg_loan_amount,

    ROUND(AVG(outstanding_balance), 2)
        AS avg_outstanding_balance,

    ROUND(AVG(ltv), 2)
        AS avg_ltv,

    ROUND(AVG(dti), 2)
        AS avg_dti,

    ROUND(AVG(pd), 4)
        AS avg_pd,

    ROUND(AVG(lgd), 4)
        AS avg_lgd,

    ROUND(SUM(ead), 2)
        AS total_ead

FROM stress_testing.enterprise_portfolio_200k;


/*
============================================================
STEP 17 - COMPREHENSIVE DATA QUALITY ACCEPTANCE
PURPOSE:
    Enforce mandatory data-quality rules for the existing
    200,000-record synthetic banking portfolio.

EXPECTED:
    All invalid counts = 0
    Total records = 200000
    Retail records = 100000
    Wholesale records = 100000

BEHAVIOUR:
    PASS -> Validation completes successfully.
    FAIL -> PostgreSQL raises an exception.
    The target table is not modified.
============================================================
*/

DO $module03$
DECLARE
    v RECORD;
    v_failed_checks TEXT := '';
BEGIN

    SELECT
        COUNT(*) AS total_records,

        COUNT(*) FILTER (
            WHERE portfolio_type = 'RETAIL'
        ) AS retail_records,

        COUNT(*) FILTER (
            WHERE portfolio_type = 'WHOLESALE'
        ) AS wholesale_records,

        COUNT(*) - COUNT(DISTINCT customer_id)
            AS duplicate_customer_ids,

        COUNT(*) - COUNT(DISTINCT loan_id)
            AS duplicate_loan_ids,

        COUNT(*) FILTER (
            WHERE customer_id IS NULL
               OR loan_id IS NULL
               OR portfolio_type IS NULL
               OR product_type IS NULL
               OR region IS NULL
               OR credit_score IS NULL
               OR loan_amount IS NULL
               OR outstanding_balance IS NULL
               OR pd IS NULL
               OR lgd IS NULL
               OR ead IS NULL
               OR observed_default IS NULL
        ) AS critical_null_records,

        COUNT(*) FILTER (
            WHERE credit_score NOT BETWEEN 300 AND 849
        ) AS invalid_credit_scores,

        COUNT(*) FILTER (
            WHERE annual_income IS NULL
               OR annual_income < 0
               OR loan_amount <= 0
               OR outstanding_balance < 0
               OR outstanding_balance > loan_amount
               OR ead < 0
        ) AS invalid_financial_records,

        COUNT(*) FILTER (
            WHERE ltv IS NULL
               OR ltv NOT BETWEEN 40 AND 100
               OR dti IS NULL
               OR dti NOT BETWEEN 5 AND 60
               OR years_on_book IS NULL
               OR years_on_book NOT BETWEEN 1 AND 20
        ) AS invalid_ltv_dti_records,

        COUNT(*) FILTER (
            WHERE gdp_growth_rate IS NULL
               OR gdp_growth_rate NOT BETWEEN -2 AND 6
               OR unemployment_rate IS NULL
               OR unemployment_rate NOT BETWEEN 2 AND 10
               OR interest_rate IS NULL
               OR interest_rate NOT BETWEEN 4 AND 12
        ) AS invalid_macro_records,

        COUNT(*) FILTER (
            WHERE pd NOT BETWEEN 0 AND 0.20
               OR lgd NOT BETWEEN 0 AND 0.70
        ) AS invalid_pd_lgd_records,

        COUNT(*) FILTER (
            WHERE ead IS DISTINCT FROM outstanding_balance
        ) AS ead_balance_mismatches

    INTO v
    FROM stress_testing.enterprise_portfolio_200k;

    IF v.total_records <> 200000 THEN
        v_failed_checks := v_failed_checks || 'TOTAL_RECORDS; ';
    END IF;

    IF v.retail_records <> 100000
       OR v.wholesale_records <> 100000 THEN
        v_failed_checks := v_failed_checks || 'PORTFOLIO_SPLIT; ';
    END IF;

    IF v.duplicate_customer_ids > 0 THEN
        v_failed_checks := v_failed_checks || 'CUSTOMER_ID_DUPLICATES; ';
    END IF;

    IF v.duplicate_loan_ids > 0 THEN
        v_failed_checks := v_failed_checks || 'LOAN_ID_DUPLICATES; ';
    END IF;

    IF v.critical_null_records > 0 THEN
        v_failed_checks := v_failed_checks || 'CRITICAL_NULLS; ';
    END IF;

    IF v.invalid_credit_scores > 0 THEN
        v_failed_checks := v_failed_checks || 'CREDIT_SCORE_RANGE; ';
    END IF;

    IF v.invalid_financial_records > 0 THEN
        v_failed_checks := v_failed_checks || 'FINANCIAL_VALUES; ';
    END IF;

    IF v.invalid_ltv_dti_records > 0 THEN
        v_failed_checks := v_failed_checks || 'LTV_DTI_YEARS; ';
    END IF;

    IF v.invalid_macro_records > 0 THEN
        v_failed_checks := v_failed_checks || 'MACRO_RANGES; ';
    END IF;

    IF v.invalid_pd_lgd_records > 0 THEN
        v_failed_checks := v_failed_checks || 'PD_LGD_RANGES; ';
    END IF;

    IF v.ead_balance_mismatches > 0 THEN
        v_failed_checks := v_failed_checks || 'EAD_RECONCILIATION; ';
    END IF;

    IF v_failed_checks <> '' THEN
        RAISE EXCEPTION
            'MODULE 03 VALIDATION FAILED: %',
            v_failed_checks;
    END IF;

    RAISE NOTICE
        'MODULE 03 ACCEPTANCE: PASS (% records)',
        v.total_records;

END;
$module03$;

SELECT
    'PASS' AS validation_status,
    COUNT(*) AS validated_records,
    clock_timestamp() AS validation_end_time
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 ACCEPTANCE CRITERIA

 Critical validation passes when:

     Total Records         = 200,000
     Retail Records        = 100,000
     Wholesale Records     = 100,000
     Duplicate Customer IDs = 0
     Duplicate Loan IDs     = 0
     Critical NULLs         = 0
     Invalid Credit Scores  = 0
     Invalid Financial Data = 0
     Invalid PD / LGD       = 0
     EAD Mismatches         = 0
     Final Status           = PASS

 NEXT MODULE:
     04_Portfolio_Segmentation.sql
*********************************************************************/


/*********************************************************************
 END OF PROGRAM
*********************************************************************/