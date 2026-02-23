WITH non_unique_tiv_2015 AS (
    SELECT
        insurance.tiv_2015
    FROM
        insurance
    GROUP BY
        insurance.tiv_2015
    HAVING
        COUNT(*) > 1
), unique_loc AS (
    SELECT
        insurance.lat,
        insurance.lon
    FROM 
        insurance
    GROUP BY
        insurance.lat,
        insurance.lon
    HAVING
        COUNT(*) = 1
)
SELECT
    ROUND(SUM(tiv_2016)::numeric, 2) AS tiv_2016
FROM
    insurance
WHERE
    tiv_2015 IN (SELECT tiv_2015 FROM non_unique_tiv_2015)
    AND (lat, lon) IN (SELECT lat, lon FROM unique_loc)