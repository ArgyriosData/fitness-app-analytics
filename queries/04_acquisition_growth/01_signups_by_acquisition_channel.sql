SELECT
    acquisition_channel,
    COUNT(DISTINCT user_id) AS new_users
FROM users
GROUP BY acquisition_channel
ORDER BY new_users DESC;
