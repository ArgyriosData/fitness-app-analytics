WITH user_funnel AS (
    SELECT
        u.user_id,
        MAX(CASE
            WHEN e.event_type = 'signup_completed'
            THEN 1 ELSE 0
        END) AS signed_up,
        MAX(CASE
            WHEN e.event_type = 'onboarding_completed'
            THEN 1 ELSE 0
        END) AS completed_onboarding,
        MAX(CASE
            WHEN w.user_id IS NOT NULL
            THEN 1 ELSE 0
        END) AS completed_first_workout
    FROM users u
    LEFT JOIN events e
        ON u.user_id = e.user_id
    LEFT JOIN (
        SELECT
            user_id,
            MIN(workout_date) AS first_workout_date
        FROM workouts
        GROUP BY user_id
    ) w
        ON u.user_id = w.user_id
    GROUP BY u.user_id
)
SELECT
    'Signup Completed' AS funnel_step,
    1 AS step_order,
    SUM(signed_up) AS users
FROM user_funnel

UNION ALL

SELECT
    'Onboarding Completed',
    2,
    SUM(completed_onboarding)
FROM user_funnel

UNION ALL

SELECT
    'First Workout Completed',
    3,
    SUM(completed_first_workout)
FROM user_funnel

ORDER BY step_order;
