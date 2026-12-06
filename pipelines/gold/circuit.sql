CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.circuit AS
SELECT DISTINCT
    xxhash64(lower(trim(event_name))) AS circuit_id,
    CASE lower(trim(event_name))
        WHEN 'monaco' THEN 'Circuit de Monaco'
        WHEN 'monza'  THEN 'Autodromo Nazionale Monza'
    END AS circuit_name,
    CASE lower(trim(event_name))
        WHEN 'monaco' THEN 'Monaco'
        WHEN 'monza'  THEN 'Italy'
    END AS country,
    CASE lower(trim(event_name))
        WHEN 'monaco' THEN 'Street'
        WHEN 'monza'  THEN 'Permanent'
    END AS track_type,
    CASE lower(trim(event_name))
        WHEN 'monaco' THEN 3.337
        WHEN 'monza'  THEN 5.793
    END AS track_length_km
FROM motorsport_dev.silver.event
WHERE lower(trim(event_name)) IN ('monaco', 'monza');
