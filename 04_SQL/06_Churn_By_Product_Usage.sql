
-- =====================================================
-- PROJECT: Customer Churn Analysis
-- FILE: 06_Churn_By_Product_Usage.sql
-- PURPOSE: Analyze customer churn by product usage
-- DATABASE: BANKING
-- TABLE: churn_modelling
-- =====================================================


-- QUERY 1: Total and churned customers by product usage

SELECT
    NumOfProducts,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers

FROM churn_modelling

GROUP BY NumOfProducts

ORDER BY NumOfProducts;


-- QUERY 2: Churn rate by product usage

SELECT
    NumOfProducts,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY NumOfProducts

ORDER BY NumOfProducts;


-- =====================================================
-- KEY BUSINESS INSIGHTS:
-- 1. Customers with 4 products have a 100% churn rate.
-- 2. Customers with 3 products have an 82.71% churn rate.
-- 3. Customers with 2 products have the lowest churn
--    rate at 7.58%.
-- 4. Customers with 1 product have a 27.71% churn rate.
--
-- BUSINESS RECOMMENDATION:
-- Investigate why customers with 3 or 4 products
-- have significantly higher churn rates. Explore
-- product suitability, complexity, and service issues.
-- =====================================================
