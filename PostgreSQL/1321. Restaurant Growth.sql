SELECT
    *
FROM
    (
        SELECT
            visited_on,
            ROUND(SUM(daily_amount) OVER (ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS amount,
            ROUND(AVG(daily_amount) OVER (ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS average_amount
        FROM
            (
                SELECT
                    visited_on,
                    SUM(amount) AS daily_amount
                FROM
                    customer
                GROUP BY
                    visited_on
                ORDER BY
                    visited_on
            ) daily
    )
WHERE
    visited_on >= (SELECT MIN(visited_on) FROM customer) + INTERVAL '6 days'