-----------------------------------------------------------------------------------------------
01 Sistema de envio de encomiendas
-----------------------------------------------------------------------------------------------

---Crea Tablas
CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    rut VARCHAR(12) NOT NULL,
    telefono VARCHAR(10),
    email VARCHAR(50)
);

CREATE TABLE sucursal (
    id_sucursal SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    direccion VARCHAR(30) NOT NULL,
    telefono VARCHAR(10)
);

CREATE TABLE encomienda (
    id_encomienda SERIAL PRIMARY KEY,
    tamaño NUMERIC(10,2),
    peso NUMERIC(10,2),
    direccion VARCHAR(30) NOT NULL,
    id_sucursal INT NOT NULL,
    id_remitente INT NOT NULL,
    id_receptor INT NOT NULL,
    FOREIGN KEY (id_sucursal) REFERENCES sucursal(id_sucursal),
    FOREIGN KEY (id_remitente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_receptor) REFERENCES cliente(id_cliente)
);

CREATE TABLE tarifa (
    id_tarifa SERIAL PRIMARY KEY,
    precio NUMERIC(10,2) NOT NULL,
    id_encomienda INT NOT NULL UNIQUE,
    FOREIGN KEY (id_encomienda) REFERENCES encomienda(id_encomienda)
);

CREATE TABLE estado (
    id_estado SERIAL PRIMARY KEY,
    fecha TIMESTAMP NOT NULL,
    descripcion VARCHAR(50) NOT NULL,
    id_encomienda INT NOT NULL,
    FOREIGN KEY (id_encomienda) REFERENCES encomienda(id_encomienda)
);

-------Poblando tablas----------------------------------------------------------------------------

INSERT INTO cliente (nombre, rut, telefono, email) VALUES
('Juaquin Pérez', '12.345.678-9', '987654321', 'juaquin.perez@mail.com'),
('Marta Godoy', '9.876.543-2', '912345678', 'marta.gadoy@mail.com'),
('Carlota Riveros', '15.234.567-8', '956789123', 'carlota.riveros@mail.com');


INSERT INTO sucursal (nombre, direccion, telefono) VALUES
('Casa matriz', 'Av. Principal 123', '25683333'),
('Sucursal San Antonio', 'Av. Las gaviotas 456', '22114444'),
('Sucursal Magallanes', 'Av. Austral 789', '221258855');


INSERT INTO encomienda (tamaño, peso, direccion, id_sucursal, id_remitente, id_receptor) VALUES
(10.5, 2.25, 'Alameda 123', 1, 1, 2),
(5.00, 1.10, 'Los Libertadores 456,', 2, 2, 3),
(7.75, 3.50, 'La Araucarias 789', 3, 3, 1);


INSERT INTO tarifa (precio, id_encomienda) VALUES
(10000, 1),
(7000, 2),
(25000, 3);


INSERT INTO estado (fecha, descripcion, id_encomienda) VALUES
('2026-02-01 09:00:00', 'En tránsito', 1),
('2026-02-01 10:30:00', 'En sucursal', 2),
('2026-02-01 12:00:00', 'Entregado', 3);


-----------------------------------------------------------------------------------------------
Consultas para ejemplificar el funcionamiento de las tablas
----------------------------------------------------------------------------------------------

-- Listar el precio que pago cada cliente por su encomienda

SELECT 
    c.nombre AS cliente,
    c.rut,
    t.precio AS precio_pagado
FROM cliente c
JOIN encomienda e ON c.id_cliente = e.id_remitente
JOIN tarifa t ON e.id_encomienda = t.id_encomienda ORDER BY c.nombre;

--listar las encomiendas y su destino

SELECT 
    e.id_encomienda,
    c_rem.nombre AS remitente,
    c_rec.nombre AS receptor,
    e.direccion AS destino
FROM encomienda e JOIN cliente c_rem
ON e.id_remitente = c_rem.id_cliente
JOIN cliente c_rec ON e.id_receptor = c_rec.id_cliente ORDER BY e.id_encomienda;

