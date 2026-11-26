SELECT
    Tenure,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM churn_modelling
GROUP BY Tenure
ORDER BY Tenure;