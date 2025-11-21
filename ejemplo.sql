ALTER TABLE clientes
DROP PRIMARY KEY;

ALTER TABLE pedidos
DROP FOREIGN KEY fk_cliente;

ALTER TABLE clientes
DROP INDEX uq_email;

TRUNCATE TABLE nombre_tabla;

CREATE TABLE ejemplo (
  id INT PRIMARY KEY,
  nombre VARCHAR(50)
);


CREATE TABLE ordenes (
  id INT PRIMARY KEY,
  cliente_id INT,
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE usuarios (
  id INT PRIMARY KEY,
  correo VARCHAR(100),
  nombre VARCHAR(50) DEFAULT jose
);



CREATE TABLE empleados (
  id INT PRIMARY KEY,
  edad INT CHECK (edad >= 18)
);


CREATE VIEW clientes_activos AS
SELECT id, nombre, correo
FROM clientes
WHERE estado = 'activo';


CREATE INDEX idx_nombre
ON clientes (nombre);


SELECT clientes.nombre, pedidos.fecha
FROM clientes, pedidos
WHERE clientes.id_cliente = pedidos.id_cliente;


