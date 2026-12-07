WITH user_workouts AS (
    SELECT
        user_id,
        COUNT(DISTINCT workout_id) AS total_workouts
    FROM workouts
    GROUP BY user_id
)

SELECT
    CAST(DATE_TRUNC('month', u.signup_date) AS DATE) AS signup_cohort,
    COUNT(DISTINCT u.user_id) AS total_users,
    SUM(w.total_workouts) AS total_workouts,
    ROUND(AVG(w.total_workouts), 2) AS avg_workouts_per_user
FROM users u
JOIN user_workouts w
    ON u.user_id = w.user_id
GROUP BY 1
ORDER BY 1;
