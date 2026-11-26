
SELECT
    Geography,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE Exited = 1) AS churned_customers,
	round(
	count(*) filter(where exited =1)*100.0/count(*),2
	) as churn_rate_percentage
FROM churn_modelling
GROUP BY Geography
ORDER BY churned_customers DESC;