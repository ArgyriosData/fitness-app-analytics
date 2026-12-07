SELECT
    CAST(workout_date AS DATE) AS workout_date,
    COUNT(DISTINCT workout_id) AS total_workouts,
    ROUND(AVG(duration_minutes), 2) AS avg_duration_minutes
FROM workouts
GROUP BY 1
ORDER BY 1;
