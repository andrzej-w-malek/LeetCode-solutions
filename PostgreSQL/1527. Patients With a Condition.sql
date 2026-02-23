SELECT
    *
FROM
    patients
WHERE
    POSITION(' DIAB1' IN conditions) > 0
    OR conditions LIKE 'DIAB1%'