CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.lap_fact AS
SELECT
    l.lap_id,
    l.driver_id,
    l.constructor_id,
    c.circuit_id,
    l.session_id,
    l.tyre_id,
    l.lap_time_seconds,

    CASE
        WHEN l.lap_time_seconds > 0
         AND l.is_accurate = true
         AND COALESCE(l.deleted, 0) = 0
         AND l.pit_in_time_seconds IS NULL
         AND l.pit_out_time_seconds IS NULL
         AND l.track_status = '1'
        THEN true
        ELSE false
    END AS is_valid_pace_lap,

    CAST(l.tyre_age AS INT) AS tyre_age,
    l.lap_number,
    l.pit_in_time_seconds,
    l.pit_out_time_seconds,
    l.lap_start_time_seconds,
    w.track_temperature,
    w.air_temperature,
    w.humidity

FROM motorsport_dev.silver.lap l

JOIN motorsport_dev.silver.session s
    ON l.session_id = s.session_id
JOIN motorsport_dev.silver.event e
    ON s.event_id = e.event_id

LEFT JOIN motorsport_dev.gold.circuit c
    ON c.circuit_id = xxhash64(lower(trim(e.event_name)))

LEFT JOIN motorsport_dev.silver.weather_observation w
    ON w.session_id = l.session_id
   AND w.observation_time <= CAST(l.lap_start_time_seconds * 1000000000 AS BIGINT)

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY l.lap_id
    ORDER BY w.observation_time DESC NULLS LAST
) = 1;
