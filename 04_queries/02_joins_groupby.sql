/*=================================
Consultas SQL (SELECT/WHERE/JOIN/ORDER BY/ GROUP BY)
===================================*/

USE portfolio_store_db;

-- Clientes con sus pedidos (LEFT JOIN para ver clientes sin pedidos también)
SELECT c.id_cliente, c.nombre, c.apellido,
       p.id_pedido, p.fecha_pedido, p.estado
FROM clientes c
LEFT JOIN pedidos p ON p.id_cliente = c.id_cliente
ORDER BY c.id_cliente, p.id_pedido;

-- Detalle de pedidos (JOIN múltiples)
SELECT p.id_pedido, c.nombre AS cliente, pr.nombre AS producto,
       i.cantidad, i.precio_unitario, (i.cantidad * i.precio_unitario) AS subtotal
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
JOIN pedido_items i ON i.id_pedido = p.id_pedido
JOIN productos pr ON pr.id_producto = i.id_producto
ORDER BY p.id_pedido;

-- Total por pedido
SELECT p.id_pedido,
       SUM(i.cantidad * i.precio_unitario) AS total_pedido
FROM pedidos p
JOIN pedido_items i ON i.id_pedido = p.id_pedido
GROUP BY p.id_pedido
ORDER BY p.id_pedido;

-- Total gastado por cliente
SELECT c.id_cliente, CONCAT(c.nombre,' ',c.apellido) AS cliente,
       SUM(i.cantidad * i.precio_unitario) AS total_gastado
FROM clientes c
JOIN pedidos p ON p.id_cliente = c.id_cliente
JOIN pedido_items i ON i.id_pedido = p.id_pedido
GROUP BY c.id_cliente, cliente
ORDER BY total_gastado DESC;
