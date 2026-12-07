SELECT
    payment_method,
    COUNT(DISTINCT payment_id) AS successful_payments,
    ROUND(SUM(amount), 2) AS total_revenue
FROM payments
WHERE payment_status = 'Successful'
GROUP BY payment_method
ORDER BY total_revenue DESC;
