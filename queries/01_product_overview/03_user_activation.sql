WITH first_workout AS (
    SELECT
        user_id,
        MIN(workout_date) AS first_workout_date
    FROM workouts
    WHERE completion_status = 'Completed'
    GROUP BY user_id
)

SELECT
    u.signup_date,
    COUNT(DISTINCT u.user_id) AS registered_users,

    COUNT(DISTINCT CASE
        WHEN fw.first_workout_date >= u.signup_date
         AND fw.first_workout_date < u.signup_date + INTERVAL '7 days'
        THEN u.user_id
    END) AS activated_users,

    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN fw.first_workout_date >= u.signup_date
             AND fw.first_workout_date < u.signup_date + INTERVAL '7 days'
            THEN u.user_id
        END) / NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS activation_rate_pct

FROM users u
LEFT JOIN first_workout fw
    ON u.user_id = fw.user_id
GROUP BY u.signup_date
ORDER BY u.signup_date;
