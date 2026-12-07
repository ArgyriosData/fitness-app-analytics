SELECT
    signup_date,
    COUNT(DISTINCT user_id) AS new_users
FROM users
GROUP BY signup_date
ORDER BY signup_date;
