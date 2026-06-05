USE energy_project;

CREATE OR REPLACE VIEW v_consumption_by_building AS
SELECT
    building_id,
    site_id,
    primary_use,
    square_feet,
    COUNT(*) AS nb_readings,
    SUM(meter_reading) AS total_consumption,
    AVG(meter_reading) AS avg_consumption,
    MAX(meter_reading) AS max_consumption
FROM energy_consumption_validated
GROUP BY building_id, site_id, primary_use, square_feet;

CREATE OR REPLACE VIEW v_consumption_by_primary_use AS
SELECT
    primary_use,
    COUNT(DISTINCT building_id) AS nb_buildings,
    COUNT(*) AS nb_readings,
    SUM(meter_reading) AS total_consumption,
    AVG(meter_reading) AS avg_consumption,
    MAX(meter_reading) AS max_consumption
FROM energy_consumption_validated
GROUP BY primary_use;

CREATE OR REPLACE VIEW v_hourly_consumption AS
SELECT
    reading_timestamp,
    year,
    month,
    SUM(meter_reading) AS total_hourly_consumption,
    AVG(air_temperature) AS avg_air_temperature,
    COUNT(*) AS nb_readings
FROM energy_consumption_validated
GROUP BY reading_timestamp, year, month;

CREATE OR REPLACE VIEW v_peak_consumption AS
SELECT
    building_id,
    site_id,
    primary_use,
    reading_timestamp,
    meter_reading,
    square_feet,
    air_temperature,
    year,
    month
FROM energy_consumption_validated
WHERE meter_reading > 0;

SHOW VIEWS;