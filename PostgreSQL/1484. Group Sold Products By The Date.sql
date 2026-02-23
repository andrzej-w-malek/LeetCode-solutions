SELECT
    sell_date,
    COUNT(*) AS num_sold,
    STRING_AGG(product, ',' ORDER BY product) AS products
FROM
    (
        SELECT DISTINCT
            *
        FROM
            activities
    )
GROUP BY
    sell_date
ORDER BY
    sell_date