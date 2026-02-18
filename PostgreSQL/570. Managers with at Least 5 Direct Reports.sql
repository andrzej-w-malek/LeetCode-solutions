SELECT
    MAX(tab1.name) AS name
FROM
    Employee tab1
    LEFT JOIN
        Employee tab2
    ON 
        tab1.id = tab2.managerId
GROUP BY 
    tab1.id
HAVING
    COUNT(tab2.id) >= 5