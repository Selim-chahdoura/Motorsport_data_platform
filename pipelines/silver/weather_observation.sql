CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.weather_observation AS
SELECT
    s.session_id,
    w.Time AS observation_time,
    w.AirTemp AS air_temperature,
    w.TrackTemp AS track_temperature,
    w.Humidity AS humidity,
    w.Pressure AS pressure,
    w.Rainfall AS rainfall,
    w.WindSpeed AS wind_speed,
    CAST(w.WindDirection AS INT) AS wind_direction
FROM motorsport_dev.bronze.weather_raw w
JOIN motorsport_dev.silver.event e
    ON w.season = e.season
   AND w.event = e.event_name
JOIN motorsport_dev.silver.session s
    ON s.event_id = e.event_id
   AND w.session = s.session_type
WHERE w.Time IS NOT NULL;