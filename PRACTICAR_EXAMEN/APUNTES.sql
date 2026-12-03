CREATE DATABASE tienda_informatica

USE tienda_informatica

CREATE TABLE fabricantes (
	id_fabri INT PRIMARY KEY,
	nombre_fabri VARCHAR(50) UNIQUE NOT NULL,
	pais VARCHAR(50)
);

CREATE TABLE articulos (
	id_art INT PRIMARY KEY,
	nombre_art VARCHAR(50) UNIQUE NOT NULL,
	precio DECIMAL(6, 2),
	id_fabri INT NOT NULL,
	CONSTRAINT fk_id_fabri
		FOREIGN KEY (id_fabri) REFERENCES fabricantes(id_fabri)
);

CREATE TABLE tecnicos (
	id_tec INT PRIMARY KEY,
	nombre_tec VARCHAR(50),
	especialidad VARCHAR(50),
	salario DECIMAL(6, 2)
);

CREATE TABLE reparaciones (
	id_repar INT PRIMARY KEY,
	descripcion_averia VARCHAR(100),
	coste_reparacion DECIMAL(6, 2),
	id_tec INT NOT NULL,
	CONSTRAINT fk_id_tec
		FOREIGN KEY (id_tec) REFERENCES tecnicos(id_tec)
);

INSERT INTO fabricantes (id_fabri, nombre_fabri, pais) VALUES
(1, 'Kingston', 'Estados Unidos')
(2, 'Asus', 'Taiwan')
(3, 'Samsung', 'Corea del sur')
(4, 'Logithec', 'Suiza')
(5, 'Intel', 'Estados Unidos')

INSERT INTO articulos (id, nombre, precio, fabricante_id) VALUES
(1, 'Memoria RAM 16GB DDR4', 45.50, 1),
(2, 'SSD NVMe 1TB', 79.99, 1),
(3, 'Placa Base ROG Strix', 185.00, 2),
(4, 'Monitor 27" IPS 144Hz', 249.00, 2),
(5, 'Monitor 32" Curved', 320.00, 3),
(6, 'Ratón Óptico Inalámbrico', 29.99, 4),
(7, 'Teclado Mecánico RGB', 89.90, 4),
(8, 'Procesador Core i7', 310.00, 5);

-- Inserción en tecnicos
INSERT INTO tecnicos (id, nombre, especialidad, salario) VALUES
(1, 'Carlos Pérez', 'Hardware', 1800.00),
(2, 'Ana Gómez', 'Redes y Servidores', 2100.00),
(3, 'Luis Martínez', 'Portátiles', 1650.00),
(4, 'Marta Ruiz', 'Movilidad y Tablets', 1750.00);

-- Inserción en reparaciones
INSERT INTO reparaciones (id, descripcion_averia, coste_reparacion, tecnico_id) VALUES
(1, 'Sustitución de pantalla rota', 120.50, 3),
(2, 'Cambio de fuente de alimentación', 65.00, 1),
(3, 'Recuperación de datos en disco dañado', 150.00, 2),
(4, 'Limpieza interna y cambio de pasta térmica', 45.00, 1),
(5, 'Sustitución de conector de carga', 50.00, 3),
(6, 'Ampliación de RAM y formateo', 80.00, 4);

-- CONSULTAS

--1

SELECT nombre_art, precio
FROM articulos
ORDER BY precio DESC

--2

SELECT nombre_fabri, pais
FROM fabricantes
WHERE UPPER(pais) = 'estados unidos'

--3

SELECT *
FROM articulos
WHERE precio >= 100 AND precio <=300

--4

SELECT AVG(precio)
FROM articulos

--5

SELECT id_fabri, COUNT(*) AS Numero_de_articulos
FROM articulos
GROUP BY id_fabri

--6

SELECT id_tec
FROM reparaciones
GROUP BY id_tec
HAVING COUNT(*) > 1

--7

SELECT nombre_art, precio
FROM articulos
WHERE id_fabri = (
    SELECT id_fabri
    FROM fabricantes
    WHERE UPPER(pais) = 'Taiwan'
    )
	
--8

SELECT descripcion_averia, coste_reparacion
FROM reparaciones
WHERE coste_reparacion = (
    SELECT MAX(coste_reparacion)
    FROM reparaciones
    )
	
--9

-- Consultas con JOIN

--1

SELECT a.nombre_art, f.nombre_fabri
FROM articulos a
JOIN fabricantes f ON f.id_fabri = a.id_fabri
WHERE a.precio > 100.00

--2

SELECT f.nombre_fabri, a.nombre_art
FROM fabricantes f
LEFT JOIN articulos a ON a.id_fabri = f.id_fabri

-- 3

SELECT f.nombre_fabri, AVG(a.precio)
FROM fabricantes f
JOIN articulos a ON a.id_fabri = f.id_fabri
GROUP BY f.id_fabri
HAVING AVG(a.precio) > 150.00

--4




-- Creacion de usuarios

--Creacion usuario gestor_tienda

CREATE USER 'gestor_tienda'@'localhost' IDENTIFIED BY 'Gestor_2026';

--Creacion usuario auditor_externo

CREATE USER 'auditor_externo'@'%' IDENTIFIED BY 'Auditor_2026';

-- Cambios obligatorios de contraseña cada 30 dias

ALTER USER 'auditor_externo'@'%' PASSWORD EXPIRE INTERVAL 30 DAY;

-- Directiva de control de sesión

SET global wait_timeout = 3600;

-- Asignacion de roles

CREATE ROLE 'rol_consultor';

-- Permisos a roles

GRANT SELECT ON tienda_informatica.* TO 'rol_consultor';

-- Añadir rol a usuario y configurarlo como rol por defecto

GRANT 'rol_consultor' TO 'auditor_externo'@'%'
SET DEFAULT ROLE 'rol_consultor' TO 'auditor_externo'@'%';

-- Crear vista

CREATE VIEW v_tecnicos_activo AS
SELECT id_tec, nombre_tec, especialidad FROM tecnicos;

-- Permisos exclusivos sobre una vista

GRANT SELECT ON tienda_informatica.v_tecnicos_activo TO 'gestor_tienda'@'localhost';

-- Vista con WITH CHECK OPTION

CREATE VIEW v_articulos_gama_baja AS
SELECT *
FROM articulos
WHERE precio <= 50
WITH CHECK OPTION;

-- WITH CHECK OPTION es para cuando se quiera insertar o acutalizar un dato, no viole las restricciones de la consulta. En este caso no se podria poner un dato con un precio mayor a 50.