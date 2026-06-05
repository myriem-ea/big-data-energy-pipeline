#!/bin/bash

# Correction des droits HDFS pour permettre à Hive de lire et créer les tables externes.

sudo -u hdfs hdfs dfs -chown -R hive:hadoop /user/bigdata_energy
sudo -u hdfs hdfs dfs -chmod -R 775 /user/bigdata_energy