WITH first_workout AS (
    SELECT
        user_id,
        MIN(workout_date) AS first_workout_date
    FROM workouts
    WHERE completion_status = 'Completed'
    GROUP BY user_id
)

SELECT
    u.user_id,
    u.signup_date,
    fw.first_workout_date,

    DATE_DIFF(
        'hour',
        CAST(u.signup_date AS TIMESTAMP),
        fw.first_workout_date
    ) / 24.0 AS days_to_first_workout

FROM users u
INNER JOIN first_workout fw
    ON u.user_id = fw.user_id

WHERE fw.first_workout_date >= CAST(u.signup_date AS TIMESTAMP)

ORDER BY u.signup_date;
