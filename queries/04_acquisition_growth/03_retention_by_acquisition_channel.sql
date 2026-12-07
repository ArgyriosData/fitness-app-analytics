WITH user_activity AS (
    SELECT
        u.user_id,
        u.acquisition_channel,
        u.signup_date,
        MAX(
            CASE
                WHEN CAST(e.event_timestamp AS DATE)
                     BETWEEN u.signup_date + INTERVAL '1 day'
                     AND u.signup_date + INTERVAL '30 days'
                THEN 1
                ELSE 0
            END
        ) AS returned_within_30_days
    FROM users u
    LEFT JOIN events e
        ON u.user_id = e.user_id
       AND e.event_type = 'app_open'
    GROUP BY
        u.user_id,
        u.acquisition_channel,
        u.signup_date
)
SELECT
    acquisition_channel,
    COUNT(DISTINCT user_id) AS total_users,
    SUM(returned_within_30_days) AS returned_users,
    ROUND(
        100.0 * SUM(returned_within_30_days)
        / NULLIF(COUNT(DISTINCT user_id), 0),
        2
    ) AS retention_rate_pct
FROM user_activity
WHERE signup_date <= CURRENT_DATE - INTERVAL '30 days'
GROUP BY acquisition_channel
ORDER BY retention_rate_pct DESC;
