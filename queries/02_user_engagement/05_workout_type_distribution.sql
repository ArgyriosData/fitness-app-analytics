SELECT
    workout_type,
    COUNT(DISTINCT workout_id) AS total_workouts,
    COUNT(DISTINCT user_id) AS unique_users
FROM workouts
GROUP BY workout_type
ORDER BY total_workouts DESC;
