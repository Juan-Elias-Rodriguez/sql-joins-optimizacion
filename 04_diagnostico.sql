-- Diagnóstico de NULLs y duplicados antes de unir.
-- Clientes sin status (no se pueden clasificar como activos)
SELECT COUNT(*) FROM customers WHERE status IS NULL;
-- Órdenes sin cliente (customer_id NULL)
SELECT COUNT(*) FROM orders WHERE customer_id IS NULL;
-- Órdenes huérfanas (customer_id que no existe en customers)
SELECT COUNT(*) FROM orders o LEFT JOIN customers c ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL AND c.id IS NULL;
-- Clientes con id repetido
SELECT id, COUNT(*) AS veces FROM customers GROUP BY id HAVING COUNT(*) > 1;
