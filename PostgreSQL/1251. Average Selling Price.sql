WITH master_table AS (
    SELECT
        p.product_id,
        p.price,
        COALESCE(u.units,0) AS units
    FROM
        Prices p
        LEFT JOIN UnitsSold u
        ON p.start_date <= u.purchase_date AND p.end_date >= u.purchase_date 
        AND p.product_id = u.product_id
)
SELECT
    product_id,
    CASE
        WHEN SUM(units) = 0 THEN ROUND(0, 2)
        ELSE ROUND(SUM(price::numeric * units) / SUM(units),2) 
    END AS average_price
FROM
    master_table
GROUP BY
    product_id