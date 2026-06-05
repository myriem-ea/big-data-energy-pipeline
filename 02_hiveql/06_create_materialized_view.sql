USE energy_project;

DROP MATERIALIZED VIEW IF EXISTS mv_monthly_consumption_by_use;

CREATE MATERIALIZED VIEW mv_monthly_consumption_by_use
STORED AS PARQUET
AS
SELECT
    year,
    month,
    primary_use,
    COUNT(*) AS nb_readings,
    COUNT(DISTINCT building_id) AS nb_buildings,
    SUM(meter_reading) AS total_consumption,
    AVG(meter_reading) AS avg_consumption,
    MAX(meter_reading) AS max_consumption
FROM energy_consumption_validated
GROUP BY year, month, primary_use;

-- Rafraîchissement de la vue matérialisée.
ALTER MATERIALIZED VIEW mv_monthly_consumption_by_use REBUILD;

SELECT *
FROM mv_monthly_consumption_by_use
LIMIT 20;