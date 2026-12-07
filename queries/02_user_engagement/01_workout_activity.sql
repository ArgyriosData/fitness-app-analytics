SELECT
    CAST(workout_date AS DATE) AS workout_date,
    COUNT(DISTINCT workout_id) AS total_workouts
FROM workouts
GROUP BY 1
ORDER BY 1;
