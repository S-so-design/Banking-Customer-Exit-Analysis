SELECT
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary <= 100000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS salary_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY 1

ORDER BY 1;