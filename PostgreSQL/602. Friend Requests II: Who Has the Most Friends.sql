SELECT
    id,
    SUM(n) AS num
FROM
    (
        SELECT
            requester_id AS id,
            COUNT(*) AS n
        FROM 
            requestaccepted
        GROUP BY
            requester_id
    UNION ALL
        SELECT
            accepter_id AS id,
            COUNT(*) AS n
        FROM 
            requestaccepted
        GROUP BY
            accepter_id
    )
GROUP BY
    id
ORDER BY
    num DESC
LIMIT 1