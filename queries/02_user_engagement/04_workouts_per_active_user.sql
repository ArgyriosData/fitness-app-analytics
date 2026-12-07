WITH weekly_workouts AS (
    SELECT
        CAST(DATE_TRUNC('week', workout_date) AS DATE) AS workout_week,
        user_id,
        COUNT(DISTINCT workout_id) AS total_workouts
    FROM workouts
    GROUP BY 1, 2
)

SELECT
    workout_week,
    SUM(total_workouts) AS total_workouts,
    COUNT(DISTINCT user_id) AS active_users,
    ROUND(
        SUM(total_workouts) * 1.0 /
        NULLIF(COUNT(DISTINCT user_id), 0),
        2
    ) AS avg_workouts_per_user
FROM weekly_workouts
GROUP BY 1
ORDER BY 1;
