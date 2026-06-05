##Mot de passe :

##hadoop

##Entrer dans le conteneur HDP :

docker exec -it sandbox-hdp-security bash

---

# 2. Dossier `01_hdfs_shell/`

## `01_create_hdfs_directories.sh`

À mettre dedans :

```bash
#!/bin/bash

# Création de l'arborescence HDFS du projet.
# La zone raw conserve les fichiers CSV bruts.
# Les dossiers warehouse et output sont prévus pour les données transformées et les résultats.

hdfs dfs -mkdir -p /user/bigdata_energy/raw/meter_readings
hdfs dfs -mkdir -p /user/bigdata_energy/raw/building_metadata
hdfs dfs -mkdir -p /user/bigdata_energy/raw/weather
hdfs dfs -mkdir -p /user/bigdata_energy/warehouse
hdfs dfs -mkdir -p /user/bigdata_energy/output
hdfs dfs -mkdir -p /user/bigdata_energy/spark

hdfs dfs -ls /user/bigdata_energy