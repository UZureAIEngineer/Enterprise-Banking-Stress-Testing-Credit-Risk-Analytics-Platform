/*********************************************************************
 PROGRAM      : 02_Verify_Enterprise_Portfolio_Load.sql
 PROJECT      : Enterprise Banking Stress Testing & Credit Risk Analytics Platform
 VERSION      : V2_SQL_PostgreSQL
 MODULE       : 02 - Existing 200K Portfolio Load Verification
 TARGET       : banking_stress_testing / stress_testing.enterprise_portfolio_200k
 PURPOSE      : Validate existing records without reloading data.
 DEPENDENCIES : Module 01 table and previously loaded synthetic CSV.
 SAFETY       : No DROP, TRUNCATE, INSERT, UPDATE, DELETE, or ALTER.
 EXPECTED     : 200000 total; RETAIL 100000; WHOLESALE 100000;
                200000 distinct and non-null loan IDs; 20 target columns.
 NOTE         : Does not prove row-by-row equality with the source CSV.
                Detailed business-rule checks belong to Module 03.
*********************************************************************/
\set ON_ERROR_STOP on
\timing on

\echo '============================================================'
\echo ' MODULE 02 - ENTERPRISE PORTFOLIO LOAD VERIFICATION'
\echo '============================================================'

-- STEP 01: Execution context
\echo 'STEP 01 - EXECUTION CONTEXT'
SELECT current_database() AS database_name,
       current_user AS database_user,
       clock_timestamp() AS verification_start_time;

-- STEP 02: Verify the target and its 20-column structure
\echo 'STEP 02 - TARGET STRUCTURE'
SELECT to_regclass('stress_testing.enterprise_portfolio_200k') AS target_table,
       COUNT(c.column_name) AS target_column_count
FROM (SELECT 1) AS anchor
LEFT JOIN information_schema.columns AS c
       ON c.table_schema = 'stress_testing'
      AND c.table_name = 'enterprise_portfolio_200k';

-- STEP 03: Report portfolio metrics
\echo 'STEP 03 - PORTFOLIO RECONCILIATION METRICS'
SELECT COUNT(*) AS total_records,
       COUNT(*) FILTER (WHERE UPPER(BTRIM(portfolio_type)) = 'RETAIL') AS retail_records,
       COUNT(*) FILTER (WHERE UPPER(BTRIM(portfolio_type)) = 'WHOLESALE') AS wholesale_records,
       COUNT(*) FILTER (WHERE portfolio_type IS NULL
           OR COALESCE(UPPER(BTRIM(portfolio_type)), '')
               NOT IN ('RETAIL','WHOLESALE')) AS unexpected_portfolio_type_records,
       COUNT(DISTINCT loan_id) AS distinct_loan_ids,
       COUNT(*) FILTER (WHERE loan_id IS NULL) AS null_loan_ids
FROM stress_testing.enterprise_portfolio_200k;

-- STEP 04: Enforce pass/fail acceptance criteria.
-- RAISE EXCEPTION ensures psql ON_ERROR_STOP returns a failure.
\echo 'STEP 04 - ACCEPTANCE ASSERTIONS'
DO $verification$
DECLARE
    v_total bigint;
    v_retail bigint;
    v_wholesale bigint;
    v_unexpected bigint;
    v_distinct_loans bigint;
    v_null_loans bigint;
    v_columns bigint;
BEGIN
    IF current_database() <> 'banking_stress_testing' THEN
        RAISE EXCEPTION 'FAIL: Connected database is %, expected banking_stress_testing', current_database();
    END IF;

    SELECT COUNT(*) INTO v_columns
    FROM information_schema.columns
    WHERE table_schema = 'stress_testing'
      AND table_name = 'enterprise_portfolio_200k';

    IF v_columns <> 20 THEN
        RAISE EXCEPTION 'FAIL: Target column count is %, expected 20', v_columns;
    END IF;

    SELECT COUNT(*),
           COUNT(*) FILTER (WHERE UPPER(BTRIM(portfolio_type)) = 'RETAIL'),
           COUNT(*) FILTER (WHERE UPPER(BTRIM(portfolio_type)) = 'WHOLESALE'),
           COUNT(*) FILTER (WHERE COALESCE(UPPER(BTRIM(portfolio_type)), '')
                                      NOT IN ('RETAIL', 'WHOLESALE')),
           COUNT(DISTINCT loan_id),
           COUNT(*) FILTER (WHERE loan_id IS NULL)
      INTO v_total, v_retail, v_wholesale, v_unexpected,
           v_distinct_loans, v_null_loans
    FROM stress_testing.enterprise_portfolio_200k;

    IF v_total <> 200000 THEN
        RAISE EXCEPTION 'FAIL: Total records %, expected 200000', v_total;
    END IF;
    IF v_retail <> 100000 OR v_wholesale <> 100000 OR v_unexpected <> 0 THEN
        RAISE EXCEPTION 'FAIL: Portfolio split retail=%, wholesale=%, unexpected=%',
            v_retail, v_wholesale, v_unexpected;
    END IF;
    IF v_distinct_loans <> 200000 OR v_null_loans <> 0 THEN
        RAISE EXCEPTION 'FAIL: Loan IDs distinct=%, null=%', v_distinct_loans, v_null_loans;
    END IF;

    RAISE NOTICE 'MODULE 02 ACCEPTANCE: PASS (200000 records, 100000 retail, 100000 wholesale, 200000 unique/non-null loan IDs, 20 columns)';
END
$verification$;

-- STEP 05: Completion
\echo 'STEP 05 - VERIFICATION COMPLETION'
SELECT 'PASS' AS module_02_sql_status,
       clock_timestamp() AS verification_end_time;
\echo '============================================================'
\echo ' MODULE 02 VERIFICATION COMPLETED - PASS'
\echo '============================================================'
\timing off
