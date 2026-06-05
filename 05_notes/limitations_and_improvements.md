# Limitations and Improvements

## Limitations
- The execution was limited to January 2016 due to VM resource constraints.
- Spark in Zeppelin did not access the same Hive metastore as Beeline.
- The prediction target meter_reading contains many zeros and extreme peaks.
- R2 values are weak, so the ML models are baselines.

## Improvements
- Add the remaining monthly partitions.
- Use log1p(meter_reading) to reduce the effect of extreme peaks.
- Apply outlier treatment.
- Train separate models by meter type.
- Try Gradient-Boosted Trees.
- Add cross-validation and hyperparameter tuning.
- Fix Spark/Hive metastore integration.
- Add governance tools such as Atlas or Ranger if time allows.