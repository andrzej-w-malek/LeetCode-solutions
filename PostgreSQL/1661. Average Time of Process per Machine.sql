SELECT
    tab1.machine_id,
    ROUND((SUM(tab2.timestamp - tab1.timestamp) / COUNT(*))::numeric, 3) AS processing_time
FROM Activity AS tab1
INNER JOIN Activity AS tab2
    ON tab1.machine_id = tab2.machine_id AND tab1.process_id = tab2.process_id
WHERE
    tab1.activity_type = 'start'
    AND tab2.activity_type = 'end'
GROUP BY
    tab1.machine_id