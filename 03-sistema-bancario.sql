-----------------------------------------------------------------------------------
3 Sistema Administración Cuentas Bancarias
-----------------------------------------------------------------------------------


---CREANDO TABLAS

CREATE TABLE cliente (
	id_cliente SERIAL PRIMARY KEY,
	nombre VARCHAR(30),
	rut VARCHAR(12),
	telefono VARCHAR(15),
	email VARCHAR(30)
);


CREATE TABLE tipo_cuenta (
	id_tipo_cuenta SERIAL PRIMARY KEY,
	descripcion VARCHAR(20)
);


CREATE TABLE cuenta (
	id_cuenta SERIAL PRIMARY KEY,
	numero VARCHAR(20),
	saldo NUMERIC(12,2),
	id_cliente INTEGER,
	id_tipo_cuenta INTEGER,
	FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
	FOREIGN KEY (id_tipo_cuenta) REFERENCES tipo_cuenta(id_tipo_cuenta)
);


CREATE TABLE tipo_transaccion (
	id_tipo_transaccion SERIAL PRIMARY KEY,
	descripcion VARCHAR(30)
);


CREATE TABLE transaccion (
	id_transaccion SERIAL PRIMARY KEY,
	fecha TIMESTAMP,
	monto NUMERIC(12,2),
	id_cuenta INTEGER,
	id_tipo_transaccion INTEGER,
	FOREIGN KEY (id_cuenta) REFERENCES cuenta(id_cuenta),
	FOREIGN KEY (id_tipo_transaccion) REFERENCES tipo_transaccion(id_tipo_transaccion)
);


-------- POBLANDO TABLAS --------------------------------------------------------------

INSERT INTO cliente (nombre, rut, telefono, email) VALUES
('Ana Perez', '12.345.678-9', '912345678', 'ana@gmail.com'),
('Carlos Soto', '9.876.543-2', '923456789', 'carlos@gmail.com'),
('Maria Rios', '11.223.344-5', '934567890', 'maria@gmail.com');


INSERT INTO tipo_cuenta (descripcion) VALUES
('Vista'),
('Corriente'),
('Ahorro');


INSERT INTO cuenta (numero, saldo, id_cliente, id_tipo_cuenta) VALUES
('001-123', 150000.00, 1, 1),
('002-456', 350000.00, 2, 2),
('003-789', 50000.00, 3, 3);


--modifica cantidad de digitos en numero de cuenta-------------------------------------

UPDATE cuenta
 SET numero = CASE 
 	WHEN id_cuenta = 1 THEN '001-123-663-888'
	WHEN id_cuenta = 2 THEN '002-456-664-889'
	WHEN id_cuenta = 3 THEN '003-789-665-890'
END
WHERE id_cuenta IN (1,2,3);


INSERT INTO tipo_transaccion (descripcion) VALUES
('Deposito'),
('Transferencia'),
('Retiro');


INSERT INTO transaccion (fecha, monto, id_cuenta, id_tipo_transaccion) VALUES
(NOW(), 50000.00, 1, 1),
(NOW(), 20000.00, 2, 2),
(NOW(), 10000.00, 3, 3);


---------------------------------------------------------------------------------------------
Consultas  para mostrar el funcionamiento de las tablas
---------------------------------------------------------------------------------------------
--Listar clientes y sus cuentas
SELECT c.nombre,
       cu.numero AS numero_cuenta,
       cu.saldo,
       tc.descripcion AS tipo_cuenta
FROM cliente c
JOIN cuenta cu ON c.id_cliente = cu.id_cliente
JOIN tipo_cuenta tc ON cu.id_tipo_cuenta = tc.id_tipo_cuenta;


--Mostar saldo por cliente
SELECT c.nombre,
       SUM(cu.saldo) AS saldo_total
FROM cliente c
JOIN cuenta cu ON c.id_cliente = cu.id_cliente
GROUP BY c.nombre;


-- CLiente con saldo menor a 100000
SELECT c.nombre, cu.saldo
FROM cliente c
JOIN cuenta cu ON c.id_cliente = cu.id_cliente
WHERE cu.saldo < 100000;


-- crea nuevo cliente
INSERT INTO cliente(nombre, rut, telefono, email) VALUES
('Gerard Way','12.256.878-4','956848542','gerard@gmail.com'),
('Chester Bennington','10.269.954-5','912345694','chester@gmail.com');

INSERT INTO tipo_cuenta (descripcion) VALUES
('ahorro'),
('corriente');


INSERT INTO cuenta (numero, saldo, id_cliente, id_tipo_cuenta) VALUES
('004-314-258-666',12000000,4,4),
('005-548-571-112',25000000,5,5);


INSERT INTO tipo_transaccion (descripcion) VALUES
('Retiro'),
('Deposito');


INSERT INTO transaccion(fecha,monto,id_cuenta,id_tipo_transaccion) VALUES
(NOW(),200000.00,4,4),
(NOW(),1000000.00,5,5);