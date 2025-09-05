/*==============================================
 Crear pedido con items y ajustar stock de forma atómica
================================================*/

USE portfolio_store_db;

-- Supongamos: cliente 2 compra 1 Laptop y 3 Mouse
START TRANSACTION;

-- 1) Crear pedido
INSERT INTO pedidos (id_cliente, fecha_pedido, estado)
VALUES (2, CURDATE(), 'pendiente');

SET @pedido_id = LAST_INSERT_ID();

-- 2) Validar stock y agregar items
-- Laptop (id_producto=1, qty=1)
SELECT stock INTO @stock_lap FROM productos WHERE id_producto = 1 FOR UPDATE;
IF (@stock_lap < 1) THEN ROLLBACK; END IF;

INSERT INTO pedido_items (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (@pedido_id, 1, 1, (SELECT precio FROM productos WHERE id_producto=1));

UPDATE productos SET stock = stock - 1 WHERE id_producto = 1;

-- Mouse (id_producto=2, qty=3)
SELECT stock INTO @stock_mouse FROM productos WHERE id_producto = 2 FOR UPDATE;
IF (@stock_mouse < 3) THEN ROLLBACK; END IF;

INSERT INTO pedido_items (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (@pedido_id, 2, 3, (SELECT precio FROM productos WHERE id_producto=2));

UPDATE productos SET stock = stock - 3 WHERE id_producto = 2;

-- 3) Marcar como pagado (ejemplo)
UPDATE pedidos SET estado = 'pagado' WHERE id_pedido = @pedido_id;

COMMIT;
