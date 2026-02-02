--------------------------------------------------------------------------------- 
2 Sistema venta de productos Retail
----------------------------------------------------------------------------------

----Crear tablas

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    rut VARCHAR(10) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    correo VARCHAR(50)
);

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL
);

CREATE TABLE producto (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    id_categoria INT NOT NULL,
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    fecha_pedido TIMESTAMP NOT NULL,
    estado VARCHAR(30) NOT NULL,
    direccion_envio VARCHAR(100) NOT NULL,
    id_cliente INT NOT NULL,
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- Detalle_pedido es una tabla intermedia creada para manejar la relación
-- N:M entre las tablas producto y pedido, manteniendo las formas normales  1FN,2FN, 3FN.

CREATE TABLE detalle_pedido (
    id_detalle SERIAL PRIMARY KEY,
    cantidad INT NOT NULL,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    CONSTRAINT uq_pedido_producto UNIQUE (id_pedido, id_producto)
);

CREATE TABLE pago (
    id_pago SERIAL PRIMARY KEY,
    fecha_pago TIMESTAMP NOT NULL,
    monto NUMERIC(10,2) NOT NULL,
    forma_pago VARCHAR(30) NOT NULL,
    id_pedido INT NOT NULL,
    CONSTRAINT fk_pago_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido)
);

---poblando tablas---------------------------------------------------------

INSERT INTO categoria (nombre) VALUES
('Electrónica'),
('Ropa'),
('Hogar');

INSERT INTO producto (nombre, descripcion, id_categoria) VALUES
('Smartphone', 'Teléfono inteligente de última generación', 1),
('Camiseta', 'Camiseta de algodón', 2),
('Tostadora', 'Tostadora eléctrica 2 rebanadas', 3);

INSERT INTO cliente (nombre, rut, telefono, correo) VALUES
('Sebastián Olivares', '18345678-9', '987654321', 'seba369@gmail.com'),
('Miguel Lira', '19765432-1', '912345678', 'miguel.lira@gmail.com'),
('Rosario Herrera ', '11223344-5', '999888777', 'rosario.herrera@gmail.com');

INSERT INTO pedido (fecha_pedido, estado, direccion_envio, id_cliente) VALUES
('2026-02-01 10:00:00', 'Enviado', 'Calle Los Lagos secos 323', 1),
('2026-02-01 11:30:00', 'Pendiente', 'Av. Estrella norte 864', 2);

INSERT INTO detalle_pedido (cantidad, id_pedido, id_producto) VALUES
(1, 1, 1),
(2, 1, 3),
(3, 2, 2);

INSERT INTO pago (fecha_pago, monto, forma_pago, id_pedido) VALUES
('2026-02-01 10:05:00', 1200000.00, 'credito', 1),
('2026-02-01 11:35:00', 15000.00, 'debito', 2);

-------------------------------------------------------------------------
Consultas para comprobar funcionamiento
-------------------------------------------------------------------------

--incorpora un campo precio_unitario a la tabla dettalle_producto
ALTER TABLE detalle_pedido
ADD COLUMN precio_unitario NUMERIC(10,2) NOT NULL DEFAULT 0;

UPDATE detalle_pedido
SET precio_unitario = CASE
    WHEN id_producto = 1 THEN 800000
    WHEN id_producto = 2 THEN 15000
    WHEN id_producto = 3 THEN 25000
    ELSE precio_unitario -- deja el precio actual si no coincide
END;

--Listar los productos y sus valores
SELECT 
    dp.id_pedido,
    pr.nombre AS producto,
    dp.cantidad,
    dp.precio_unitario,
    dp.cantidad * dp.precio_unitario AS total_producto
FROM detalle_pedido dp
JOIN producto pr ON dp.id_producto = pr.id_producto;

--Listar pedidos y sus valores
SELECT 
    p.id_pedido,
    c.nombre AS cliente,
    SUM(dp.cantidad * dp.precio_unitario) AS total_pedido
FROM pedido p
JOIN cliente c ON p.id_cliente = c.id_cliente
JOIN detalle_pedido dp ON p.id_pedido = dp.id_pedido
GROUP BY p.id_pedido, c.nombre
ORDER BY p.id_pedido;
