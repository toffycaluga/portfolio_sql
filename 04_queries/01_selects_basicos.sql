/*=================================
    Consultas SQL (SELECT/WHERE/ORDER BY)
===================================*/


USE portfolio_store_db;

-- Todos los clientes
SELECT * FROM clientes;

-- Todos los productos disponibles
SELECT id_producto, nombre, precio, stock
FROM productos
ORDER BY nombre;

-- Pedidos por cliente específico (ej: cliente id=1)
SELECT *
FROM pedidos
WHERE id_cliente = 1;
