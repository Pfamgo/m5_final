-- 1. CATEGORÍAS 
INSERT INTO categorias (nombre, descripcion) VALUES
    ('Electrónica', 'Dispositivos electrónicos y accesorios'),
    ('Ropa', 'Prendas de vestir para todas las temporadas'),
    ('Hogar', 'Artículos para el hogar y decoración'),
    ('Deportes', 'Equipamiento y accesorios deportivos');

-- 2. USUARIOS 
INSERT INTO usuarios (nombre, email, password, rol) VALUES
    ('Admin Principal', 'admin@ecommerce.com', 'admin123', 'admin'),
    ('María García', 'maria@email.com', 'pass123', 'cliente'),
    ('Carlos López', 'carlos@email.com', 'pass456', 'cliente'),
    ('Ana Martínez', 'ana@email.com', 'pass789', 'cliente'),
    ('Pedro Sánchez', 'pedro@email.com', 'passabc', 'cliente');

-- 3. PRODUCTOS (12)
INSERT INTO productos (nombre, descripcion, precio, categoria_id) VALUES
    ('Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 40000, 1),
    ('Cargador Portátil', 'Batería externa 10000mAh', 20000, 1),
    ('Teclado Mecánico', 'Teclado RGB con switches Cherry MX', 50000, 1),
    ('Camiseta Algodón', 'Camiseta de manga corta 100% algodón', 10000, 2),
    ('Chaqueta Impermeable', 'Chaqueta para lluvia con capucha', 35000, 2),
    ('Zapatillas Running', 'Zapatillas ligeras para correr', 80000, 2),
    ('Lámpara de Mesa', 'Lámpara LED con brazo ajustable', 35000, 3),
    ('Set de Sartenes', 'Set de 3 sartenes antiadherentes', 85000, 3),
    ('Pelota de Fútbol', 'Pelota oficial tamaño 5', 30000, 4),
    ('Pesas 2kg', 'Par de pesas con neopreno', 15000, 4),
    

-- 4. STOCK 
INSERT INTO stock (producto_id, cantidad) VALUES
    (1, 50),
    (2, 30),
    (3, 15),
    (4, 100),
    (5, 25),
    (6, 40),
    (7, 20),
    (8, 10),
    (9, 60),
    (10, 35),

-- 5. PEDIDO Y DETALLE DE PEDIDO

INSERT INTO pedidos (usuario_id, total) VALUES (2, 0);
INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 40000),
    (1, 4, 2, 10000);
