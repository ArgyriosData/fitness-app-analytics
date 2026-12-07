WITH user_activation AS (
    SELECT
        u.user_id,
        u.acquisition_channel,
        CASE
            WHEN MIN(w.workout_date) >= u.signup_date
             AND MIN(w.workout_date) < u.signup_date + INTERVAL '7 days'
            THEN 1
            ELSE 0
        END AS activated
    FROM users u
    LEFT JOIN workouts w
        ON u.user_id = w.user_id
    GROUP BY
        u.user_id,
        u.acquisition_channel,
        u.signup_date
)
SELECT
    acquisition_channel,
    COUNT(DISTINCT user_id) AS total_users,
    SUM(activated) AS activated_users,
    ROUND(
        100.0 * SUM(activated) / NULLIF(COUNT(DISTINCT user_id), 0),
        2
    ) AS activation_rate_pct
FROM user_activation
GROUP BY acquisition_channel
ORDER BY activation_rate_pct DESC;
