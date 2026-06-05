# Execution Notes

## Environment
The project was executed on Hortonworks Sandbox HDP 3.0 inside VirtualBox.

## Access
Ambari:
http://127.0.0.1:8080

Zeppelin:
http://127.0.0.1:9995

SSH:
ssh root@127.0.0.1 -p 2222

Container:
docker exec -it sandbox-hdp-security bash

## Important note
The full transformation of the complete training dataset was too heavy for the local HDP sandbox.
The complete pipeline was therefore executed on January 2016.

## Spark/Hive metastore issue
Zeppelin Spark only showed the default database, while Beeline could access energy_project.
As a workaround, Spark read the physical Parquet folder of the Hive partition directly from HDFS.