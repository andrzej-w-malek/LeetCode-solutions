SELECT
    s.product_id,
    s.year AS first_year,
    s.quantity,
    s.price
FROM
    Sales AS s
INNER JOIN
    (
        SELECT
            product_id,
            MIN(year) as earliest_year
        FROM
            Sales
        GROUP BY
            product_id
    ) AS tab2
ON
    s.product_id = tab2.product_id
    AND s.year = tab2.earliest_year