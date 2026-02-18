WITH top_user AS (
    SELECT
        u.name
    FROM
        users u INNER JOIN movierating m
        ON u.user_id = m.user_id
    GROUP BY
        u.name
    ORDER BY
        COUNT(*) DESC,
        name ASC
    LIMIT 1
), top_movie AS (
    SELECT
        m.title
    FROM
        movies m LEFT JOIN movierating mr
        ON m.movie_id = mr.movie_id
    WHERE
        created_at >= '2020-02-01' AND created_at < '2020-03-01'
    GROUP BY
        title
    ORDER BY
        AVG(mr.rating) DESC,
        title ASC
    LIMIT 1
)
SELECT name AS results FROM top_user
UNION ALL
SELECT title AS results FROM top_movie;