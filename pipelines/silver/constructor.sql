CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.constructor AS
SELECT DISTINCT
    xxhash64(r.TeamId, r.TeamName) AS constructor_id,
    r.TeamName AS constructor_name,
    CAST(NULL AS STRING) AS nationality
FROM motorsport_dev.bronze.results_raw r
WHERE r.TeamId IS NOT NULL
  AND r.TeamName IS NOT NULL;