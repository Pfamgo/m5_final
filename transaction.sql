BEGIN TRANSACTION;

-- 1. Crear el pedido 
INSERT INTO pedidos (usuario_id, total)
VALUES (5, 0, );

-- 2. Registrar los productos comprados en el detalle

INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario)
VALUES (currval('pedidos_id_seq'), 12, 1, 39.99);


-- 3. Actualizar el stock la cantidad comprada
UPDATE stock
SET cantidad = cantidad - 1,
    ultima_actualizacion = CURRENT_TIMESTAMP
WHERE producto_id = 12;

COMMIT;


