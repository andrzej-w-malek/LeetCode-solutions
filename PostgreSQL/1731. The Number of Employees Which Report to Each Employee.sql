SELECT
    tab1.employee_id,
    MAX(tab1.name) AS name,
    COUNT(*) AS reports_count,
    ROUND(AVG(tab2.age), 0) AS average_age
FROM
    Employees tab1
INNER JOIN
    Employees tab2
ON
    tab1.employee_id = tab2.reports_to
GROUP BY
    tab1.employee_id
ORDER BY
    tab1.employee_id