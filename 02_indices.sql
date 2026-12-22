-- Índices sobre las columnas de la condición JOIN y de los filtros.
CREATE INDEX idx_orders_cliente_fecha ON orders(customer_id, fecha);
CREATE INDEX idx_customers_status_id ON customers(status, id);
ANALYZE;
