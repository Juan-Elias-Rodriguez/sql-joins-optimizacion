-- BigQuery: mismos datos que en PostgreSQL y MySQL
CREATE OR REPLACE TABLE practica_sql.lab_clientes AS
SELECT id AS id_cliente, CONCAT('Cliente ', CAST(id AS STRING)) AS nombre, CONCAT('C', CAST(MOD(id, 5) AS STRING)) AS ciudad
FROM UNNEST(GENERATE_ARRAY(1, 100000)) AS id;

CREATE OR REPLACE TABLE practica_sql.lab_ordenes_plana AS
SELECT n AS id_orden, MOD(n * 7, 90000) + 1 AS id_cliente,
       DATE_ADD(DATE '2026-11-20', INTERVAL MOD(n, 40) DAY) AS fecha_orden, 10 + MOD(n * 13, 990) AS monto
FROM UNNEST(GENERATE_ARRAY(1, 1000000)) AS n;

CREATE OR REPLACE TABLE practica_sql.lab_ordenes PARTITION BY fecha_orden AS
SELECT * FROM practica_sql.lab_ordenes_plana;

CREATE OR REPLACE TABLE practica_sql.lab_clientes_2022 AS SELECT id_cliente, nombre FROM practica_sql.lab_clientes WHERE id_cliente BETWEEN 1 AND 60000;
CREATE OR REPLACE TABLE practica_sql.lab_clientes_2023 AS SELECT id_cliente, nombre FROM practica_sql.lab_clientes WHERE id_cliente BETWEEN 40001 AND 100000;
