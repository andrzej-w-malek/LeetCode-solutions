WITH total_player_count AS (
    SELECT
        COUNT(DISTINCT player_id) AS tpc
    FROM Activity
), first_day AS (
    SELECT
        player_id,
        MIN(event_date) AS first_date
    FROM Activity
    GROUP BY
        player_id
), logged_day_after AS (
    SELECT
        COUNT(*) as lda
    FROM first_day AS tab1
        INNER JOIN Activity AS tab2
        ON tab1.player_id = tab2.player_id
        AND tab1.first_date + INTERVAL '1 day' = tab2.event_date

)
SELECT
    ROUND(lda::numeric/tpc, 2) AS fraction
FROM total_player_count
    CROSS JOIN logged_day_after