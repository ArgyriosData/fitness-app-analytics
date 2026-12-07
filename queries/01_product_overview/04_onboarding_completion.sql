SELECT
    u.signup_date,

    COUNT(DISTINCT u.user_id) AS registered_users,

    COUNT(DISTINCT CASE
        WHEN e.user_id IS NOT NULL THEN u.user_id
    END) AS onboarding_completed_users,

    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN e.user_id IS NOT NULL THEN u.user_id
        END) / NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS onboarding_completion_rate_pct

FROM users u

LEFT JOIN (
    SELECT DISTINCT user_id
    FROM events
    WHERE event_type = 'onboarding_completed'
) e
    ON u.user_id = e.user_id

GROUP BY u.signup_date
ORDER BY u.signup_date;
