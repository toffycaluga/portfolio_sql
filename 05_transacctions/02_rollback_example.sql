/*==================================
    rollback por error controlado
====================================*/

USE portfolio_store_db;

START TRANSACTION;

-- Intento de vender 999 monitores (probablemente excede stock)
SET @id_producto := 4;
SET @q := 999;

SELECT stock INTO @st FROM productos WHERE id_producto = @id_producto FOR UPDATE;

-- Si no hay stock suficiente, hacemos rollback manual:
-- (Revisa el valor impreso y ejecuta ROLLBACK si corresponde)
SELECT @st AS stock_actual, @q AS solicitado;

-- Si decides continuar (sólo demo):
INSERT INTO pedidos (id_cliente, fecha_pedido, estado) VALUES (3, CURDATE(), 'pendiente');
SET @pid := LAST_INSERT_ID();

INSERT INTO pedido_items (id_pedido, id_producto, cantidad, precio_unitario)
VALUES (@pid, @id_producto, @q, (SELECT precio FROM productos WHERE id_producto = @id_producto));

UPDATE productos SET stock = stock - @q WHERE id_producto = @id_producto;

-- Si notaste el error: ROLLBACK;
-- Si todo bien (no debería en este caso): COMMIT;
ROLLBACK;
