#!/bin/bash

# Copie locale dans /tmp/data pour permettre à l'utilisateur hdfs de lire les fichiers.
# /root/data n'est pas toujours accessible à l'utilisateur hdfs.

mkdir -p /tmp/data

cp /root/data/train.csv /tmp/data/
cp /root/data/building_metadata.csv /tmp/data/
cp /root/data/weather_train.csv /tmp/data/

chmod -R 755 /tmp/data

# Dépôt des fichiers CSV dans HDFS.

sudo -u hdfs hdfs dfs -put /tmp/data/train.csv /user/bigdata_energy/raw/meter_readings/
sudo -u hdfs hdfs dfs -put /tmp/data/building_metadata.csv /user/bigdata_energy/raw/building_metadata/
sudo -u hdfs hdfs dfs -put /tmp/data/weather_train.csv /user/bigdata_energy/raw/weather/