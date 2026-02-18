WITH cte1 AS (
    SELECT
        product_id,
        COALESCE(MAX(change_date) FILTER (WHERE change_date <= '2019-08-16'),MAX(change_date)) AS changed_before
    FROM 
        Products
    GROUP BY
        product_id
)
SELECT
    tab1.product_id,
    CASE
        WHEN tab1.change_date <= '2019-08-16' THEN new_price
        ELSE '10'::NUMERIC
    END AS price
FROM
    Products tab1
    INNER JOIN cte1
    ON tab1.change_date = cte1.changed_before
    AND tab1.product_id = cte1.product_id