SELECT
    CAST(payment_date AS DATE) AS payment_date,
    COUNT(DISTINCT payment_id) AS successful_payments,
    ROUND(SUM(amount), 2) AS total_revenue
FROM payments
WHERE payment_status = 'Successful'
GROUP BY 1
ORDER BY 1;
