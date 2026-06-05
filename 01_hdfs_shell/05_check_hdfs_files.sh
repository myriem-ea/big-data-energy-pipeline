#!/bin/bash

# Vérification des fichiers bruts déposés dans HDFS.

hdfs dfs -ls -h /user/bigdata_energy/raw/meter_readings
hdfs dfs -ls -h /user/bigdata_energy/raw/building_metadata
hdfs dfs -ls -h /user/bigdata_energy/raw/weather