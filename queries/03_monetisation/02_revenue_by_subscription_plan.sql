SELECT
    s.plan,
    COUNT(DISTINCT p.payment_id) AS successful_payments,
    ROUND(SUM(p.amount), 2) AS total_revenue
FROM payments p
JOIN subscriptions s
    ON p.subscription_id = s.subscription_id
WHERE p.payment_status = 'Successful'
GROUP BY s.plan
ORDER BY total_revenue DESC;
