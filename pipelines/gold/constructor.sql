CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.constructor AS
SELECT
    constructor_id,
    constructor_name,
    nationality
FROM motorsport_dev.silver.constructor;
