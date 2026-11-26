SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 100000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS balance_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY 1

ORDER BY 1;