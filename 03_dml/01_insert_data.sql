/* ======================
    Inserciones iniciales
=========================*/

USE portfolio_store_db;

-- CLIENTES
INSERT INTO clientes (nombre, apellido, direccion, correo) VALUES
('Juan','Pérez','Calle Falsa 123','juan.perez@mail.com'),
('María','Gómez','Av. Central 456','maria.gomez@mail.com'),
('Luis','Torres','Pasaje Norte 12','luis.torres@mail.com');

-- PRODUCTOS
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Laptop X','14" 16GB RAM 512GB SSD', 799.99, 10),
('Mouse Óptico','USB 1600dpi', 8.50, 100),
('Teclado Mecánico','Switch azul, RGB', 45.90, 25),
('Monitor 24"','FHD 75Hz', 129.00, 15);

-- Un pedido simple (sin transacción, sólo como demo)
INSERT INTO pedidos (id_cliente, fecha_pedido, estado)
VALUES (1, CURDATE(), 'pendiente');

-- Agregamos items
INSERT INTO pedido_items (id_pedido, id_producto, cantidad, precio_unitario)
VALUES
(LAST_INSERT_ID(), 2, 2, 8.50),     -- 2 mouse
(LAST_INSERT_ID(), 3, 1, 45.90);    -- 1 teclado

-- (No ajustamos stock aquí para mostrar luego transacciones ACID correctamente)
