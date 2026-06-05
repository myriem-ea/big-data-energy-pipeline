#!/bin/bash

# Ce script documente le transfert des fichiers depuis sandbox-host vers le conteneur HDP.
# Les fichiers avaient d'abord été copiés avec WinSCP dans /root/data côté sandbox-host.

docker exec sandbox-hdp-security mkdir -p /root/data

docker cp /root/data/train.csv sandbox-hdp-security:/root/data/train.csv
docker cp /root/data/building_metadata.csv sandbox-hdp-security:/root/data/building_metadata.csv
docker cp /root/data/weather_train.csv sandbox-hdp-security:/root/data/weather_train.csv

docker exec -it sandbox-hdp-security bash