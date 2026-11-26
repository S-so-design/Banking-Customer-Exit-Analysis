
-- =====================================================
-- PROJECT: Customer Churn Analysis
-- DATABASE: BANKING
-- TABLE: churn_modelling
-- TOOL: PostgreSQL
-- PURPOSE: Initial SQL Data Validation
-- =====================================================


-- 1. Verify total number of customer records

SELECT COUNT(*) AS total_customers
FROM churn_modelling;


-- 2. Check for duplicate Customer IDs

SELECT
    CustomerId,
    COUNT(*) AS duplicate_record
FROM churn_modelling
GROUP BY CustomerId
HAVING COUNT(*) > 1;


-- 3. Check for missing values across all 14 columns

SELECT
    COUNT(*) FILTER (WHERE RowNumber IS NULL) AS missing_row_number,
    COUNT(*) FILTER (WHERE CustomerId IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE Surname IS NULL) AS missing_surname,
    COUNT(*) FILTER (WHERE CreditScore IS NULL) AS missing_credit_score,
    COUNT(*) FILTER (WHERE Geography IS NULL) AS missing_geography,
    COUNT(*) FILTER (WHERE Gender IS NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE Age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE Tenure IS NULL) AS missing_tenure,
    COUNT(*) FILTER (WHERE Balance IS NULL) AS missing_balance,
    COUNT(*) FILTER (WHERE NumOfProducts IS NULL) AS missing_products,
    COUNT(*) FILTER (WHERE HasCrCard IS NULL) AS missing_credit_card,
    COUNT(*) FILTER (WHERE IsActiveMember IS NULL) AS missing_active_status,
    COUNT(*) FILTER (WHERE EstimatedSalary IS NULL) AS missing_salary,
    COUNT(*) FILTER (WHERE Exited IS NULL) AS missing_exited
FROM churn_modelling;


-- 4. Check minimum and maximum values

SELECT
    MIN(CreditScore) AS min_credit_score,
    MAX(CreditScore) AS max_credit_score,
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    MIN(Tenure) AS min_tenure,
    MAX(Tenure) AS max_tenure,
    MIN(Balance) AS min_balance,
    MAX(Balance) AS max_balance
FROM churn_modelling;


-- =====================================================
-- END OF INITIAL DATA VALIDATION
-- =====================================================
