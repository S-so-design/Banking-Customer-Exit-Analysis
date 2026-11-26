
-- =====================================================
-- PROJECT: Customer Churn Analysis
-- FILE: 05_Churn_By_Age_Group.sql
-- PURPOSE: Analyze customer churn across age groups
-- DATABASE: BANKING
-- TABLE: churn_modelling
-- =====================================================


-- QUERY 1: Total and churned customers by age group

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 30 THEN '18-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE '51+'
    END AS age_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers

FROM churn_modelling

GROUP BY age_group

ORDER BY age_group;


-- QUERY 2: Churn rate by age group

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 30 THEN '18-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE '51+'
    END AS age_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY age_group

ORDER BY age_group;


-- =====================================================
-- KEY BUSINESS INSIGHT:
-- Customers aged 51+ have the highest churn rate
-- at 44.65%, followed by customers aged 41-50
-- at 33.97%.
-- The churn rate increases across the age groups
-- in this dataset.
-- =====================================================
