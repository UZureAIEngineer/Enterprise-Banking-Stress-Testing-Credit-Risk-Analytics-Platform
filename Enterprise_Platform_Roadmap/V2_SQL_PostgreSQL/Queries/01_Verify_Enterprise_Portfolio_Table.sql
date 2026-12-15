/*********************************************************************
 PROGRAM      : 01_Verify_Enterprise_Portfolio_Table.sql
 PROJECT      : Enterprise Banking Stress Testing Platform
 VERSION      : V2 SQL PostgreSQL
 PURPOSE      : Non-destructive verification of Module 01
 TARGET       : stress_testing.enterprise_portfolio_200k

 IMPORTANT:
 - This script does NOT recreate or modify the existing table.
 - No DROP / TRUNCATE / INSERT / UPDATE / DELETE / ALTER is performed.
 - Designed to generate execution evidence for Module 01.
*********************************************************************/

\set ON_ERROR_STOP on
\timing on

\echo '============================================================'
\echo ' MODULE 01 - ENTERPRISE PORTFOLIO TABLE VERIFICATION'
\echo '============================================================'


/*********************************************************************
 STEP 01 - EXECUTION CONTEXT
*********************************************************************/

\echo ''
\echo 'STEP 01 - EXECUTION CONTEXT'

SELECT
    current_database() AS database_name,
    current_user       AS database_user,
    current_schema()   AS current_schema,
    clock_timestamp()  AS verification_start_time;


/*********************************************************************
 STEP 02 - VERIFY SCHEMA
*********************************************************************/

\echo ''
\echo 'STEP 02 - VERIFY STRESS_TESTING SCHEMA'

SELECT
    schema_name,
    schema_owner
FROM information_schema.schemata
WHERE schema_name = 'stress_testing';


/*********************************************************************
 STEP 03 - VERIFY TABLE EXISTS
*********************************************************************/

\echo ''
\echo 'STEP 03 - VERIFY ENTERPRISE PORTFOLIO TABLE'

SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema = 'stress_testing'
  AND table_name = 'enterprise_portfolio_200k';


/*********************************************************************
 STEP 04 - VERIFY COLUMN DEFINITIONS
*********************************************************************/

\echo ''
\echo 'STEP 04 - VERIFY COLUMN DEFINITIONS'

SELECT
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    numeric_precision,
    numeric_scale,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'stress_testing'
  AND table_name = 'enterprise_portfolio_200k'
ORDER BY ordinal_position;


/*********************************************************************
 STEP 05 - VERIFY CONSTRAINTS
*********************************************************************/

\echo ''
\echo 'STEP 05 - VERIFY PRIMARY KEY AND CHECK CONSTRAINTS'

SELECT
    c.conname AS constraint_name,

    CASE c.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'c' THEN 'CHECK'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'f' THEN 'FOREIGN KEY'
        ELSE c.contype::text
    END AS constraint_type,

    pg_get_constraintdef(c.oid) AS constraint_definition

FROM pg_constraint c

JOIN pg_class t
    ON t.oid = c.conrelid

JOIN pg_namespace n
    ON n.oid = t.relnamespace

WHERE n.nspname = 'stress_testing'
  AND t.relname = 'enterprise_portfolio_200k'

ORDER BY
    constraint_type,
    constraint_name;


/*********************************************************************
 STEP 06 - VERIFY INDEXES
*********************************************************************/

\echo ''
\echo 'STEP 06 - VERIFY INDEXES'

SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'stress_testing'
  AND tablename = 'enterprise_portfolio_200k'
ORDER BY indexname;


/*********************************************************************
 STEP 07 - CURRENT TABLE STATE
*********************************************************************/

\echo ''
\echo 'STEP 07 - CURRENT RECORD COUNT'
\echo 'NOTE: Row count is informational. Module 02 owns load validation.'

SELECT
    COUNT(*) AS current_record_count
FROM stress_testing.enterprise_portfolio_200k;


/*********************************************************************
 STEP 08 - VERIFICATION END
*********************************************************************/

\echo ''
\echo 'STEP 08 - VERIFICATION COMPLETION'

SELECT
    clock_timestamp() AS verification_end_time;


\echo ''
\echo '============================================================'
\echo ' MODULE 01 VERIFICATION COMPLETED'
\echo '============================================================'

\timing off