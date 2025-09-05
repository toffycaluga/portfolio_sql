/*=============================
    Updates y deletes
===============================*/

USE portfolio_store_db;

-- Actualizar dirección de un cliente (ejemplo de DML)
UPDATE clientes
SET direccion = 'Av. Actualizada 999'
WHERE id_cliente = 2;

-- Eliminar un pedido no procesado (estado 'pendiente')
-- Gracias a ON DELETE CASCADE en pedido_items, elimina su detalle.
DELETE p
FROM pedidos p
WHERE p.estado = 'pendiente' AND p.id_pedido = 1;
