# Optimización de consultas JOIN (SQLite)
Trabajo del curso *Domina SQL* (Coderhouse), Módulo 2 Unidad 3.

Orden de uso: 00_generar_datos.py → 01 → 02 → 03 → 04.

## Laboratorio: JOINs y UNIONs en PostgreSQL, MySQL (MariaDB) y BigQuery
Carpeta `laboratorio_joins_unions/`: el mismo problema resuelto en tres motores, con el resultado verificado de forma independiente.

- `setup_pg.sql`, `setup_mysql.sql`, `bq.sql`: creación y carga de datos en cada motor.
- `run_local.py`: ejecuta las consultas en PostgreSQL y MariaDB y mide tiempos (mediana de 5 corridas). Las credenciales `lab/lab` son de una base local descartable.
- `local_results.json`: resultados y tiempos.

Resultado común a los tres motores: INNER JOIN del último mes = 775.000 filas, 69.750 clientes, total 391.026.600 (coincide con un recálculo en Python); UNION = 100.000 filas y UNION ALL = 120.000.
Diferencias de dialecto observadas: MariaDB devuelve valores incorrectos sin avisar con `||` y con `fecha + entero`; BigQuery rechaza `UNION` sin `ALL` o `DISTINCT`; PostgreSQL no tiene `DATE_ADD(INTERVAL)`; MariaDB no tiene `generate_series` (usa `seq_1_to_N`) y exige alias en subconsultas.
Tiempos: PostgreSQL 782,9 ms vs MariaDB 1489,4 ms (mediana de 5, misma máquina). En BigQuery, con una sola corrida, la tabla particionada procesó 18,5 MB frente a 23,65 MB sin particionar (−22 %).

## Proyecto final
Ver el repositorio [proyecto-final-sql](https://github.com/Juan-Elias-Rodriguez/proyecto-final-sql).
