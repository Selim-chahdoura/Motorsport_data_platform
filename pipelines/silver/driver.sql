CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.driver AS
SELECT DISTINCT
    xxhash64(r.DriverId, r.FirstName, r.LastName) AS driver_id,
    r.FirstName AS first_name,
    r.LastName AS last_name,
    CAST(NULL AS DATE) AS date_of_birth,
    CAST(NULL AS STRING) AS nationality
FROM motorsport_dev.bronze.results_raw r
WHERE r.DriverId IS NOT NULL
  AND r.FirstName IS NOT NULL
  AND r.LastName IS NOT NULL;