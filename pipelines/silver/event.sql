CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.event AS
SELECT DISTINCT
    xxhash64(season, event) AS event_id,
    CAST(NULL AS BIGINT) AS circuit_id,
    season,
    event AS event_name
FROM motorsport_dev.bronze.laps_raw
WHERE season IS NOT NULL
  AND event IS NOT NULL;