SELECT
    tab1.employee_id
FROM
    Employees tab1
    LEFT JOIN Employees tab2
    ON tab1.manager_id = tab2.employee_id
WHERE
    tab1.manager_id IS NOT NULL
    AND tab1.salary < 30000
    AND tab2.employee_id IS NULL
ORDER BY
    tab1.employee_id