SELECT DISTINCT
    tab3.num AS "ConsecutiveNums"
FROM
    Logs tab1
    INNER JOIN Logs tab2
    ON tab1.id +1 = tab2.id AND tab1.num = tab2.num
    INNER JOIN Logs tab3
    ON tab2.id + 1 = tab3.id AND tab1.num = tab3.num