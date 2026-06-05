USE energy_project;

SET hive.exec.dynamic.partition=true;
SET hive.exec.dynamic.partition.mode=nonstrict;
SET hive.vectorized.execution.enabled=false;

DROP TABLE IF EXISTS energy_consumption_parquet;

CREATE TABLE energy_consumption_parquet (
    building_id INT,
    site_id INT,
    meter INT,
    reading_timestamp STRING,
    meter_reading DOUBLE,
    primary_use STRING,
    square_feet INT,
    year_built INT,
    floor_count INT,
    air_temperature DOUBLE,
    cloud_coverage DOUBLE,
    dew_temperature DOUBLE,
    precip_depth_1_hr DOUBLE,
    sea_level_pressure DOUBLE,
    wind_direction DOUBLE,
    wind_speed DOUBLE
)
PARTITIONED BY (
    year INT,
    month INT
)
STORED AS PARQUET;

-- Insertion filtrée sur janvier 2016 pour respecter les limites de la VM HDP.
INSERT OVERWRITE TABLE energy_consumption_parquet
PARTITION (year, month)
SELECT
    m.building_id,
    b.site_id,
    m.meter,
    m.reading_timestamp,
    m.meter_reading,
    b.primary_use,
    b.square_feet,
    b.year_built,
    b.floor_count,
    w.air_temperature,
    w.cloud_coverage,
    w.dew_temperature,
    w.precip_depth_1_hr,
    w.sea_level_pressure,
    w.wind_direction,
    w.wind_speed,
    CAST(SUBSTR(m.reading_timestamp, 1, 4) AS INT) AS year,
    CAST(SUBSTR(m.reading_timestamp, 6, 2) AS INT) AS month
FROM ext_meter_readings m
JOIN ext_building_metadata b
    ON m.building_id = b.building_id
LEFT JOIN ext_weather w
    ON b.site_id = w.site_id
   AND m.reading_timestamp = w.weather_timestamp
WHERE m.meter_reading IS NOT NULL
  AND m.reading_timestamp >= '2016-01-01 00:00:00'
  AND m.reading_timestamp <  '2016-02-01 00:00:00';

SHOW PARTITIONS energy_consumption_parquet;