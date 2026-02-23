SELECT
    user_id,
    SUBSTRING(UPPER(name) FROM 1 FOR 1) || SUBSTRING(LOWER(name) FROM 2) AS name
FROM
    users
ORDER BY
    user_id