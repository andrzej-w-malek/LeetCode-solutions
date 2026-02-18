SELECT
    customer_id,
    COUNT(*) AS count_no_trans
FROM Visits
LEFT JOIN Transactions
ON Visits.visit_id = Transactions.visit_id
WHERE Transactions.transaction_id IS null
GROUP BY
    Visits.customer_id
ORDER BY
    count_no_trans