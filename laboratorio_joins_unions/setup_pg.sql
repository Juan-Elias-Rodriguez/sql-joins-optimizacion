-- PostgreSQL: datos de práctica (reproducibles, sin datos reales)
DROP TABLE IF EXISTS ordenes, clientes, clientes_2022, clientes_2023;
CREATE TABLE clientes AS
  SELECT g AS id_cliente, 'Cliente ' || g AS nombre, 'C' || (g % 5) AS ciudad
  FROM generate_series(1, 100000) g;
ALTER TABLE clientes ADD PRIMARY KEY (id_cliente);
CREATE TABLE ordenes AS
  SELECT n AS id_orden, ((n * 7) % 90000) + 1 AS id_cliente,
         DATE '2026-11-20' + (n % 40) AS fecha_orden,
         10 + ((n * 13) % 990) AS monto
  FROM generate_series(1, 1000000) n;
CREATE TABLE clientes_2022 AS SELECT id_cliente, nombre FROM clientes WHERE id_cliente BETWEEN 1 AND 60000;
CREATE TABLE clientes_2023 AS SELECT id_cliente, nombre FROM clientes WHERE id_cliente BETWEEN 40001 AND 100000;
ANALYZE;
