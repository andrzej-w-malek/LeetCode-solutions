WITH turn_weight AS(
    SELECT
        person_id,
        person_name,
        SUM(weight) OVER (ORDER BY turn) AS turn_weight
    FROM
        Queue
)
SELECT
    person_name
FROM
    turn_weight
WHERE
    turn_weight <= 1000
ORDER BY
    turn_weight DESC
LIMIT
    1