CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.tyres AS
SELECT
    tyre_id,
    compound
FROM motorsport_dev.silver.tyres;
