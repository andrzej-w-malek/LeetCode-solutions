WITH counts AS (
    SELECT
        s.user_id,
        COUNT(CASE WHEN c.action = 'confirmed' THEN 1 END) AS confirmed_count,
        COUNT(*) AS total_count
    FROM Signups s
        LEFT JOIN Confirmations c
        ON s.user_id = c.user_id
    GROUP BY
        s.user_id
)
SELECT
    user_id,
    CASE
        WHEN total_count <> 0 THEN ROUND(confirmed_count::numeric / total_count, 2)
        ELSE ROUND(0, 2)
    END AS confirmation_rate
FROM
    counts