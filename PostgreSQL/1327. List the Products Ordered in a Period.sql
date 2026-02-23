SELECT
    p.product_name,
    SUM(unit) AS unit
FROM
    orders o
    JOIN
    products p ON o.product_id = p.product_id
WHERE
    DATE_TRUNC('month', o.order_date) = '2020-02-01'
GROUP BY 
    p.product_name
HAVING
    SUM(unit) >= 100