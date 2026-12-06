CREATE OR REFRESH MATERIALIZED VIEW motorsport_dev.gold.driver AS
SELECT
    driver_id,
    first_name,
    last_name,
    date_of_birth,
    nationality
FROM motorsport_dev.silver.driver;
