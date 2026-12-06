CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.silver.tyres AS
SELECT DISTINCT
    xxhash64(upper(trim(l.Compound))) AS tyre_id,
    upper(trim(l.Compound)) AS compound
FROM motorsport_dev.bronze.laps_raw l
WHERE l.Compound IS NOT NULL
  AND trim(l.Compound) <> '';   