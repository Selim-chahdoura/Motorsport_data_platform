CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.lap AS
SELECT DISTINCT
    xxhash64(l.season, l.event, l.session, l.DriverNumber,
             CAST(l.LapNumber AS INT)) AS lap_id,
    d.driver_id,
    c.constructor_id,
    s.session_id,
    l.LapTime / 1000000000.0 AS lap_time_seconds,
    CAST(l.LapNumber AS INT) AS lap_number,
    t.tyre_id,
    l.TyreLife AS tyre_age,
    l.PitInTime / 1000000000.0 AS pit_in_time_seconds,
    l.PitOutTime / 1000000000.0 AS pit_out_time_seconds,
    l.LapStartTime / 1000000000.0 AS lap_start_time_seconds,
    l.IsAccurate AS is_accurate,
    l.Deleted AS deleted,
    l.TrackStatus AS track_status
FROM motorsport_dev.bronze.laps_raw l
JOIN motorsport_dev.bronze.results_raw r
    ON l.season = r.season
   AND l.event = r.event
   AND l.session = r.session
   AND l.DriverNumber = r.DriverNumber
JOIN motorsport_dev.silver.driver d
    ON d.driver_id = xxhash64(r.DriverId, r.FirstName, r.LastName)
JOIN motorsport_dev.silver.constructor c
    ON c.constructor_id = xxhash64(r.TeamId, r.TeamName)
JOIN motorsport_dev.silver.session s
    ON s.session_id = xxhash64(l.season, l.event, l.session)
LEFT JOIN motorsport_dev.silver.tyres t
    ON t.tyre_id = xxhash64(upper(trim(l.Compound)))
WHERE l.LapNumber IS NOT NULL;