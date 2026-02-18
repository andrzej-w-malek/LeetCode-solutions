SELECT
    TO_CHAR(trans_date, 'yyyy-mm') AS month,
    country,
    COUNT(*) AS trans_count,
    COALESCE(COUNT(CASE WHEN Transactions.state = 'approved' THEN 1 END), 0) AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(CASE WHEN Transactions.state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM
    Transactions
GROUP BY
    TO_CHAR(trans_date, 'yyyy-mm'),
    country