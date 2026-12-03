--Hector Moreno Tejero

-- EJERCICIO 1

CREATE DATABASE gestion_bancaria;
USE gestion_bancaria;

CREATE TABLE cliente (
	ID_CLIENTE INT PRIMARY KEY,
	DNI VARCHAR(9) UNIQUE NOT NULL,
	APELLIDO1 VARCHAR(30) NOT NULL,
	APELLIDO2 VARCHAR(30),
	NOMBRE VARCHAR(30) NOT NULL,
	DOMICILIO VARCHAR(100),
	TELEFONO VARCHAR(20) NOT NULL
	);


CREATE TABLE cuenta (
	ID_CUENTA VARCHAR(5) PRIMARY KEY NOT NULL,
	SALDO DECIMAL(15, 2),
	MONEDA VARCHAR(20),
	ID_CLIENTE INT,
    FOREIGN KEY (ID_CLIENTE) REFERENCES cliente(ID_CLIENTE)
	);
	
-- EJERCICIO 2
	
INSERT INTO cliente VALUES (ID_CLIENTE, DNI, APELLIDO1, APELLIDO2, NOMBRE, DOMICILIO, TELEFONO),
(1001, '78456321L', 'Martín', 'Sancho', 'Vera', 'Calle Ramón y Cajal 23, Mérida', 659784520),
(1002, '23458796P', 'Pérez', 'Gutierrez', 'Jorge', 'Calle Santa Eulalia 25, Mérida', 659826321),
(1003, '56721348K', 'Pérez', 'García', 'Fernando', 'Calle Severo Ochoa 12, Mérida', 698425175),
(1004, '98632154J', 'García', 'Prieto', 'Alicia', 'Calle Coloón 50, Mérida', 632514845),
(1005, '28546312F', 'Montero', 'Torres', 'Silvia', 'Calle Trajano 47, Mérida', 686975412),
(1006, '78412562P', 'Fernández', 'Silva', 'Rosa', 'Calle Mayor 12, Calamonte', 600500100),
(1007, '12347852T', 'Martín', 'Silva', 'Borja', 'Avenida Reina Sofia 23, Mérida', 656989747)

-- EJERCICIO 3

INSERT INTO cuenta  VALUES (ID_CUENTA, SALDO, MONEDA, ID_CLIENTE), 
('C1001', 1500.00, 'EUR', 1001),
('C1002', 2300.50, 'USD', 1002),
('C1003', 1800.00, 'EUR', 1003),
('C1004', 3500.75, 'EUR', 1004),
('C1005', 125.00, 'EUR', 1005),
('C1006', 1900.00, 'USD', 1006),
('C1007', 2600.50, 'EUR', 1007)



-- EJERCICIO 4

UPDATE cuenta, cliente
SET SALDO = saldo + 500
where nombre = "Borja"

-- EJERCICIO 5

UPDATE cuenta, cliente
SET MONEDA = 'EUR'
WHERE ID_CLIENTE = 1002

UPDATE cuenta
SET MONEDA = 'EUR'
WHERE ID_CLIENTE = 1006

UPDATE cuenta
SET SALDO = 2162.47
WHERE ID_CLIENTE = 1002

UPDATE cuenta
SET SALDO = 1786.47
WHERE ID_CLIENTE = 1006

-- EJERCICIO 6



--EJERCICIO 7

CREATE VIEW informacion_cliente AS
SELECT cl.DNI, CONCAT(cl.NOMBRE, "-", cl.APELLIDO1, "-", cl.APELLIDO2) as nombre_completo, cu.SALDO, cu.MONEDA
FROM cliente cl
JOIN cuenta cu ON cu.ID_CLIENTE = cl.ID_CLIENTE

-- EJERCICIO 8

CREATE USER 'cajero_suscursal'@'localhost' IDENTIFIED BY 'Cajero2026*';

GRANT SELECT ON gestion_bancaria.informacion_cliente TO 'cajero_sucursal'@'localhost';

--EJERCICIO 9

GRANT REVOKE UPDATE ON gestion_bancaria.cuenta TO 'cajero_sucursal'@'localhost';

-- Por que la tener todos los privilegios puede eliminar cuentas, cabiar saldos, cambiar nombres o eliminarlos, 
-- hasta eliminar tablas y e incluso la base de datos. 
-- Y eso es ilegal