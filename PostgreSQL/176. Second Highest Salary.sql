SELECT COALESCE((
    SELECT DISTINCT
        salary
    FROM (
        SELECT
            salary,
            DENSE_RANK() OVER (ORDER BY salary DESC) AS rank
        FROM
            Employee
    )
    WHERE
        rank = 2),
    NULL
)  AS "SecondHighestSalary"