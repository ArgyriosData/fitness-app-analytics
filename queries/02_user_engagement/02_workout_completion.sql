SELECT
    CAST(workout_date AS DATE) AS workout_date,
    COUNT(DISTINCT workout_id) AS total_workouts,
    COUNT(DISTINCT CASE
        WHEN completion_status = 'Completed'
        THEN workout_id
    END) AS completed_workouts,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN completion_status = 'Completed'
            THEN workout_id
        END) / NULLIF(COUNT(DISTINCT workout_id), 0),
        2
    ) AS completion_rate_pct
FROM workouts
GROUP BY 1
ORDER BY 1;
