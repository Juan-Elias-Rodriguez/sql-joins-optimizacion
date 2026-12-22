-- Consulta optimizada (usa los índices de 02_indices.sql).
-- 1) Clientes activos y sin duplicados: GROUP BY id, nombre (50 clientes venían repetidos).
-- 2) Órdenes recientes y sin customer_id NULL: se reducen filas ANTES del JOIN.
-- 3) Solo las columnas necesarias.
WITH clientes_activos AS (
  SELECT id, nombre
  FROM customers
  WHERE status = 'active'
  GROUP BY id, nombre
),
ordenes_recientes AS (
  SELECT id, customer_id, monto
  FROM orders
  WHERE fecha >= '2026-10-01'
    AND customer_id IS NOT NULL
)
SELECT c.id, c.nombre, COUNT(o.id) AS cant_ordenes, SUM(o.monto) AS total
FROM clientes_activos c
JOIN ordenes_recientes o ON c.id = o.customer_id
GROUP BY c.id, c.nombre;
