CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.session AS
SELECT DISTINCT
    xxhash64(l.season, l.event, l.session) AS session_id,
    e.event_id,
    l.session AS session_type
FROM motorsport_dev.bronze.laps_raw l
JOIN motorsport_dev.silver.event e
    ON l.season = e.season
   AND l.event = e.event_name
WHERE l.season IS NOT NULL
  AND l.event IS NOT NULL   
  AND l.session IS NOT NULL;