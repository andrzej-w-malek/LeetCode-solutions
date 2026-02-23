DELETE FROM
    person
WHERE
    (email, id) NOT IN (
        SELECT
            email,
            MIN(id)
        FROM
            person
        GROUP BY
            email
    )