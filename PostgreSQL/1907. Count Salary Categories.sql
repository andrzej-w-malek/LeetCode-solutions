SELECT
    tab2.category,
    COUNT(account_id) as accounts_count
FROM (
    SELECT
        account_id,
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income > 50000 THEN 'High Salary'
            ELSE 'Average Salary'
        END AS category
    FROM
        Accounts
)  AS tab1
RIGHT JOIN (
    SELECT 'Low Salary' AS category
    UNION ALL
    SELECT 'High Salary' AS category
    UNION ALL
    SELECT 'Average Salary' AS category
) AS tab2 ON tab1.category = tab2.category
GROUP BY
    tab2.category