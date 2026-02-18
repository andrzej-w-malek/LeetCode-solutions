WITH earliest AS (
    SELECT
        customer_id,
        MIN(order_date) AS order_date,
        MIN(customer_pref_delivery_date) AS customer_pref_delivery_date
    FROM
        Delivery
    GROUP BY
        customer_id
)
SELECT
    ROUND(
        100 * COUNT(CASE WHEN customer_pref_delivery_date = order_date THEN 1 END)::decimal / COUNT(*),
        2
    ) AS immediate_percentage
FROM
    earliest