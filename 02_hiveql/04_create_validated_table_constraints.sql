USE energy_project;

DROP TABLE IF EXISTS energy_consumption_validated;

CREATE TABLE energy_consumption_validated (
    building_id INT NOT NULL ENABLE,
    site_id INT NOT NULL ENABLE,
    meter INT NOT NULL ENABLE,
    reading_timestamp STRING NOT NULL ENABLE,
    meter_reading DOUBLE NOT NULL ENABLE,
    primary_use STRING,
    square_feet INT,
    air_temperature DOUBLE,
    year INT,
    month INT,
    CONSTRAINT chk_meter_reading CHECK (meter_reading >= 0) ENABLE NOVALIDATE,
    CONSTRAINT chk_square_feet CHECK (square_feet > 0) ENABLE NOVALIDATE,
    CONSTRAINT chk_month CHECK (month >= 1 AND month <= 12) ENABLE NOVALIDATE
)
STORED AS PARQUET;

INSERT OVERWRITE TABLE energy_consumption_validated
SELECT
    building_id,
    site_id,
    meter,
    reading_timestamp,
    meter_reading,
    primary_use,
    square_feet,
    air_temperature,
    year,
    month
FROM energy_consumption_parquet
WHERE meter_reading IS NOT NULL
  AND meter_reading >= 0
  AND square_feet > 0
  AND month BETWEEN 1 AND 12;

SELECT COUNT(*) AS nb_rows
FROM energy_consumption_validated;

DESCRIBE FORMATTED energy_consumption_validated;