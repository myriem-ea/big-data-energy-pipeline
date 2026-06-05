USE energy_project;

-- Table externe des relevés de compteurs.
DROP TABLE IF EXISTS ext_meter_readings;

CREATE EXTERNAL TABLE ext_meter_readings (
    building_id INT,
    meter INT,
    reading_timestamp STRING,
    meter_reading DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/bigdata_energy/raw/meter_readings'
TBLPROPERTIES ("skip.header.line.count"="1");

-- Table externe des métadonnées bâtiments.
DROP TABLE IF EXISTS ext_building_metadata;

CREATE EXTERNAL TABLE ext_building_metadata (
    site_id INT,
    building_id INT,
    primary_use STRING,
    square_feet INT,
    year_built INT,
    floor_count INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/bigdata_energy/raw/building_metadata'
TBLPROPERTIES ("skip.header.line.count"="1");

-- Table externe météo.
DROP TABLE IF EXISTS ext_weather;

CREATE EXTERNAL TABLE ext_weather (
    site_id INT,
    weather_timestamp STRING,
    air_temperature DOUBLE,
    cloud_coverage DOUBLE,
    dew_temperature DOUBLE,
    precip_depth_1_hr DOUBLE,
    sea_level_pressure DOUBLE,
    wind_direction DOUBLE,
    wind_speed DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/bigdata_energy/raw/weather'
TBLPROPERTIES ("skip.header.line.count"="1");

SHOW TABLES;

SELECT * FROM ext_meter_readings LIMIT 5;
SELECT * FROM ext_building_metadata LIMIT 5;
SELECT * FROM ext_weather LIMIT 5;