-- MySQL/MariaDB: mismos datos que en PostgreSQL
DROP TABLE IF EXISTS ordenes, clientes, clientes_2022, clientes_2023;
CREATE TABLE clientes (id_cliente INT PRIMARY KEY, nombre VARCHAR(30), ciudad VARCHAR(5));
INSERT INTO clientes
  SELECT seq, CONCAT('Cliente ', seq), CONCAT('C', MOD(seq, 5)) FROM seq_1_to_100000;
CREATE TABLE ordenes (id_orden INT, id_cliente INT, fecha_orden DATE, monto INT);
INSERT INTO ordenes
  SELECT seq, MOD(seq * 7, 90000) + 1, DATE_ADD('2026-11-20', INTERVAL MOD(seq, 40) DAY), 10 + MOD(seq * 13, 990)
  FROM seq_1_to_1000000;
CREATE TABLE clientes_2022 AS SELECT id_cliente, nombre FROM clientes WHERE id_cliente BETWEEN 1 AND 60000;
CREATE TABLE clientes_2023 AS SELECT id_cliente, nombre FROM clientes WHERE id_cliente BETWEEN 40001 AND 100000;
ANALYZE TABLE clientes, ordenes, clientes_2022, clientes_2023;
