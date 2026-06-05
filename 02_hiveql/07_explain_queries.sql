USE energy_project;

-- EXPLAIN léger pour la soutenance.
EXPLAIN
SELECT *
FROM mv_monthly_consumption_by_use
LIMIT 20;

-- EXPLAIN sur une vue métier.
EXPLAIN
SELECT *
FROM v_consumption_by_primary_use
LIMIT 20;

-- EXPLAIN sur la table validée.
EXPLAIN
SELECT
    primary_use,
    SUM(meter_reading) AS total_consumption
FROM energy_consumption_validated
WHERE year = 2016
  AND month = 1
GROUP BY primary_use;