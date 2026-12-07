
WITH active_days AS (
    SELECT DISTINCT
        CAST(event_timestamp AS DATE) AS activity_date,
        user_id
    FROM events
    WHERE event_type = 'app_open'
      AND user_id IS NOT NULL
),

dau AS (
    SELECT
        activity_date AS period_start,
        'DAU' AS metric,
        COUNT(DISTINCT user_id) AS active_users
    FROM active_days
    GROUP BY activity_date
),

wau AS (
    SELECT
        CAST(DATE_TRUNC('week', activity_date) AS DATE) AS period_start,
        'WAU' AS metric,
        COUNT(DISTINCT user_id) AS active_users
    FROM active_days
    GROUP BY 1
),

mau AS (
    SELECT
        CAST(DATE_TRUNC('month', activity_date) AS DATE) AS period_start,
        'MAU' AS metric,
        COUNT(DISTINCT user_id) AS active_users
    FROM active_days
    GROUP BY 1
)

SELECT * FROM dau

UNION ALL

SELECT * FROM wau

UNION ALL

SELECT * FROM mau

ORDER BY period_start, metric;
