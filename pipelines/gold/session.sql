CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.session AS
SELECT
    s.session_id,
    e.season,
    CAST(NULL AS INT) AS event_round,
    e.event_name,
    s.session_type,
    CAST(NULL AS DATE) AS session_date
FROM motorsport_dev.silver.session s
JOIN motorsport_dev.silver.event e
    ON s.event_id = e.event_id;
