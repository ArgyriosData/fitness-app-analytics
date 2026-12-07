SELECT
    status AS subscription_status,
    COUNT(DISTINCT subscription_id) AS total_subscriptions,
    COUNT(DISTINCT user_id) AS total_users
FROM subscriptions
GROUP BY status
ORDER BY total_subscriptions DESC;
