/*********************************************************************
 PROGRAM      : 01_Create_Enterprise_Portfolio_Table.sql
 PROJECT      : Enterprise Banking Stress Testing Platform
 VERSION      : V2 SQL PostgreSQL
 PURPOSE      : Create PostgreSQL table for the 200K enterprise
                retail and wholesale credit-risk portfolio
 SOURCE       : SAS V5 Enterprise Portfolio Generator
*********************************************************************/

CREATE TABLE stress_testing.enterprise_portfolio_200k
(
    customer_id           VARCHAR(20)    NOT NULL,
    loan_id               VARCHAR(20)    PRIMARY KEY,
    portfolio_type        VARCHAR(15)    NOT NULL,
    product_type          VARCHAR(30)    NOT NULL,
    region                VARCHAR(20)    NOT NULL,
    delinquency_bucket    VARCHAR(20)    NOT NULL,

    record_id              INTEGER        NOT NULL UNIQUE,
    product_random         SMALLINT       NOT NULL,
    region_random          SMALLINT       NOT NULL,
    credit_score           SMALLINT       NOT NULL,

    annual_income          NUMERIC(14,2)  NOT NULL,
    loan_amount            NUMERIC(14,2)  NOT NULL,
    outstanding_balance    NUMERIC(14,2)  NOT NULL,

    ltv                    NUMERIC(5,2)   NOT NULL,
    dti                    NUMERIC(5,2)   NOT NULL,
    years_on_book          SMALLINT       NOT NULL,
    random_dpd             SMALLINT       NOT NULL,

    gdp_growth_rate        NUMERIC(5,2)   NOT NULL,
    unemployment_rate      NUMERIC(5,2)   NOT NULL,
    interest_rate          NUMERIC(5,2)   NOT NULL,

    pd                     NUMERIC(6,4)   NOT NULL,
    lgd                    NUMERIC(6,4)   NOT NULL,
    ead                    NUMERIC(14,2)  NOT NULL,

    observed_default       BOOLEAN        NOT NULL,

    CONSTRAINT chk_portfolio_type
        CHECK (portfolio_type IN ('RETAIL', 'WHOLESALE')),

    CONSTRAINT chk_product_random
        CHECK (product_random BETWEEN 1 AND 4),

    CONSTRAINT chk_region_random
        CHECK (region_random BETWEEN 1 AND 5),

    CONSTRAINT chk_credit_score
        CHECK (credit_score BETWEEN 300 AND 849),

    CONSTRAINT chk_annual_income
        CHECK (annual_income >= 0),

    CONSTRAINT chk_loan_amount
        CHECK (loan_amount > 0),

    CONSTRAINT chk_outstanding_balance
        CHECK (
            outstanding_balance >= 0
            AND outstanding_balance <= loan_amount
        ),

    CONSTRAINT chk_ltv
        CHECK (ltv BETWEEN 40 AND 100),

    CONSTRAINT chk_dti
        CHECK (dti BETWEEN 5 AND 60),

    CONSTRAINT chk_years_on_book
        CHECK (years_on_book BETWEEN 1 AND 20),

    CONSTRAINT chk_random_dpd
        CHECK (random_dpd BETWEEN 1 AND 4),

    CONSTRAINT chk_pd
        CHECK (pd BETWEEN 0 AND 0.20),

    CONSTRAINT chk_lgd
        CHECK (lgd BETWEEN 0 AND 0.70),

    CONSTRAINT chk_ead
        CHECK (ead >= 0),

    CONSTRAINT chk_ead_balance
        CHECK (ead = outstanding_balance)
);