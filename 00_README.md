# BigData Energy Project

## Sujet
Plateforme d'Analyse Prédictive de la Consommation Énergétique des Bâtiments Publics.

## Environnement
- Hortonworks Sandbox HDP 3.0
- VirtualBox
- HDFS
- Hive
- Spark2
- Zeppelin

## Dataset
ASHRAE Great Energy Predictor III.

Fichiers utilisés :
- train.csv
- building_metadata.csv
- weather_train.csv

## Périmètre exécuté
Le pipeline complet a été exécuté sur le sous-ensemble janvier 2016, soit :
- 1 708 850 lignes dans la table Parquet partitionnée
- 1 699 418 lignes dans la table validée

Ce choix est lié aux limites de ressources de la VM HDP locale. L'architecture reste généralisable aux autres partitions year/month.

## Ordre d'exécution
1. Exécuter les scripts HDFS dans `01_hdfs_shell`.
2. Exécuter les scripts HiveQL dans `02_hiveql`.
3. Importer ou ouvrir le notebook Zeppelin dans `03_zeppelin_spark`.
4. Consulter les résultats dans `04_results`.

## Connexion utile
Depuis Windows :
```bash
ssh root@127.0.0.1 -p 2222