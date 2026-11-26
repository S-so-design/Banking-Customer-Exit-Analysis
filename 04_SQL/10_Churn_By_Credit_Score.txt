SELECT
    CASE
        WHEN CreditScore BETWEEN 350 AND 579 THEN 'Low'
        WHEN CreditScore BETWEEN 580 AND 669 THEN 'Medium'
        WHEN CreditScore BETWEEN 670 AND 850 THEN 'High'
    END AS credit_score_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE Exited = 1) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM churn_modelling

GROUP BY 1

ORDER BY 1;