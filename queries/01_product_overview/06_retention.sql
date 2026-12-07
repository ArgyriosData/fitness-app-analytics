WITH app_activity AS (
    SELECT DISTINCT
        user_id,
        CAST(event_timestamp AS DATE) AS activity_date
    FROM events
    WHERE event_type = 'app_open'
),

cohort_activity AS (
    SELECT
        u.user_id,
        u.signup_date,
        MAX(CASE
            WHEN a.activity_date = u.signup_date + INTERVAL '1 day'
            THEN 1 ELSE 0
        END) AS d1_retained,
        MAX(CASE
            WHEN a.activity_date = u.signup_date + INTERVAL '7 days'
            THEN 1 ELSE 0
        END) AS d7_retained,
        MAX(CASE
            WHEN a.activity_date = u.signup_date + INTERVAL '30 days'
            THEN 1 ELSE 0
        END) AS d30_retained
    FROM users u
    LEFT JOIN app_activity a
        ON u.user_id = a.user_id
    GROUP BY u.user_id, u.signup_date
)

SELECT
    signup_date,
    COUNT(*) AS cohort_users,
    SUM(d1_retained) AS d1_users,
    SUM(d7_retained) AS d7_users,
    SUM(d30_retained) AS d30_users,
    ROUND(100.0 * SUM(d1_retained) / COUNT(*), 2) AS d1_retention_pct,
    ROUND(100.0 * SUM(d7_retained) / COUNT(*), 2) AS d7_retention_pct,
    ROUND(100.0 * SUM(d30_retained) / COUNT(*), 2) AS d30_retention_pct
FROM cohort_activity
WHERE signup_date <= (
    SELECT MAX(CAST(event_timestamp AS DATE)) - INTERVAL '30 days'
    FROM events
)
GROUP BY signup_date
ORDER BY signup_date;
