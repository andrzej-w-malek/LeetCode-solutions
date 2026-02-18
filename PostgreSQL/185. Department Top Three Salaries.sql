SELECT
    Department AS "Department",
    Employee AS "Employee",
    Salary AS "Salary"
FROM (
    SELECT
        tab2.name AS Department,
        tab1.name AS Employee,
        tab1.salary AS Salary,
        DENSE_RANK() OVER (PARTITION BY tab1.departmentId ORDER BY tab1.salary DESC) AS rank
    FROM
        Employee AS tab1
        LEFT JOIN Department AS tab2
            ON tab1.departmentId = tab2.id
)
WHERE
    rank < 4