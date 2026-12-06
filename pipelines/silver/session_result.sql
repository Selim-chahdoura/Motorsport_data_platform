CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.session_result AS
SELECT DISTINCT
    xxhash64(r.season, r.event, r.session, r.DriverNumber) AS result_id,
    s.session_id,
    d.driver_id,
    c.constructor_id,
    CAST(r.GridPosition AS INT) AS start_position,
    CAST(r.Position AS INT) AS finish_position,
    r.Status AS finish_status,
    r.Points AS points
FROM motorsport_dev.bronze.results_raw r
JOIN motorsport_dev.silver.session s
    ON s.session_id = xxhash64(r.season, r.event, r.session)
JOIN motorsport_dev.silver.driver d
    ON d.driver_id = xxhash64(r.DriverId, r.FirstName, r.LastName)
JOIN motorsport_dev.silver.constructor c
    ON c.constructor_id = xxhash64(r.TeamId, r.TeamName)
WHERE r.DriverNumber IS NOT NULL;