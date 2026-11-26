
-- =====================================================
-- PROJECT: Customer Churn Analysis
-- FILE: 07_Churn_By_Membership_Activity.sql
-- PURPOSE: Analyze churn by membership activity
-- DATABASE: BANKING
-- TABLE: churn_modelling
-- =====================================================


-- QUERY 1: Total and churned customers by membership activity

SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers

FROM churn_modelling

GROUP BY IsActiveMember

ORDER BY IsActiveMember;


-- QUERY 2: Churn rate by membership activity

SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY IsActiveMember

ORDER BY IsActiveMember;


-- =====================================================
-- KEY BUSINESS INSIGHTS:
-- 1. Inactive customers have a churn rate of 26.85%.
-- 2. Active customers have a churn rate of 14.27%.
-- 3. Inactive customers have approximately 1.9 times
--    the churn rate of active customers.
--
-- BUSINESS RECOMMENDATION:
-- Identify inactive customers early and introduce
-- targeted engagement strategies to improve retention.
-- =====================================================
