-- Consulta original: total de órdenes recientes por cliente activo.
-- Une las dos tablas completas y filtra después, sin índices.
SELECT c.id, c.nombre, COUNT(o.id) AS cant_ordenes, SUM(o.monto) AS total
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE c.status = 'active'
  AND o.fecha >= '2026-10-01'
GROUP BY c.id, c.nombre;
