WITH pairs AS (
    SELECT
        tab1.id AS id1,
        tab2.id AS id2,
        tab1.student AS student1,
        tab2.student AS student2
    FROM
        Seat tab1
        INNER JOIN Seat tab2
        ON tab1.id + 1 = tab2.id
    WHERE
        tab1.id % 2 = 1
)
SELECT
    *
FROM (
    SELECT
        id1 AS id,
        student2 AS student
    FROM pairs
    UNION
    SELECT
        id2 AS id,
        student1 AS student
    FROM pairs
    UNION
    SELECT
        id,
        student
    FROM
        Seat
    WHERE
        id IN (SELECT MAX(id) FROM Seat)
        AND id % 2 = 1
)
ORDER BY
    id 
