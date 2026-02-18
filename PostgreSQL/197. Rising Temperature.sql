SELECT
    tab1.id
FROM
    Weather AS tab1
    LEFT JOIN Weather AS tab2 ON tab1.recordDate = tab2.recordDate + INTERVAL '1 day'
WHERE
    tab1.temperature > tab2.temperature