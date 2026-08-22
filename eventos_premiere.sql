Create database if not exists eventos_premiere;
USE eventos_premiere;
select database();

CREATE TABLE IF NOT EXISTS salon(
    id_salon INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    capacidad INT NOT NULL,
    precio_hora DECIMAL(10,2) NOT NULL,
    estado VARCHAR(30) NOT NULL,
    encargado VARCHAR(100) NOT NULL 
);

CREATE TABLE IF NOT EXISTS cliente(
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,  
    nombre VARCHAR(50) NOT NULL,
    Cedula VARCHAR(20) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(50) NOT NULL,
    Tipo_cliente VARCHAR(30) NOT NULL
);


CREATE TABLE IF NOT EXISTS reserva(
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    estado VARCHAR(15) NOT NULL,
    total_horas INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    id_salon INT NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_salon) REFERENCES salon(id_salon),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);


CREATE TABLE IF NOT EXISTS pago(
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    fecha_pago DATETIME NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    metodo_pago VARCHAR(15) NOT NULL,
    id_reserva INT NOT NULL,
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);


CREATE TABLE IF NOT EXISTS auditoria_precio(
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    fecha DATETIME NOT NULL,
    valor_anterior DECIMAL(10,2) NOT NULL,
    valor_nuevo DECIMAL(10,2) NOT NULL,
    id_salon INT NOT NULL,
    FOREIGN KEY (id_salon) REFERENCES salon(id_salon)

);


INSERT INTO salon (nombre, capacidad, precio_hora, estado, encargado)
VALUES
('Salón Imperial', 100, 80000.00, 'Disponible', 'Carlos Gómez'),
('Salón Ejecutivo', 50, 60000.00, 'Disponible', 'Laura Martínez'),
('Salón Gran Colombia', 250, 150000.00, 'En mantenimiento', 'Andrés Rodríguez'),
('Salón Empresarial', 80, 90000.00, 'Disponible', 'María López');

SELECT * FROM salon;

INSERT INTO cliente (nombre, cedula, telefono, correo, tipo_cliente)
VALUES
('Sebastián Torres', '1001234567', '3001234567', 'sebastian@email.com', 'Individual'),
('Laura Martínez', '1002345678', '3012345678', 'laura@email.com', 'Individual'),
('Eventos Corporativos SAS', '900123456', '3101234567', 'contacto@eventoscorp.com', 'Corporativo'),
('Conferencias Colombia SAS', '900234567', '3112345678', 'info@conferenciascol.com', 'Corporativo'),
('Carlos Rodríguez', '1003456789', '3123456789', 'carlos@email.com', 'Individual');

SELECT * FROM cliente;

INSERT INTO reserva
(fecha_inicio, fecha_fin, total_horas, valor_total, estado, id_cliente, id_salon)
VALUES
('2026-08-17 09:00:00', '2026-08-17 12:00:00', 3, 285600.00, 'Confirmada', 3, 1),
('2026-08-18 14:00:00', '2026-08-18 18:00:00', 4, 283200.00, 'Confirmada', 4, 2),
('2026-08-19 08:00:00', '2026-08-19 10:00:00', 2, 190400.00, 'Confirmada', 3, 4),
('2026-08-20 15:00:00', '2026-08-20 18:00:00', 3, 339300.00, 'Confirmada', 4, 1),
('2026-08-21 10:00:00', '2026-08-21 12:00:00', 2, 141600.00, 'Confirmada', 3, 2);

SELECT * FROM reserva;
INSERT INTO pago
(id_reserva, fecha_pago, monto, metodo_pago)
VALUES
(1, '2026-08-10', 285600.00, 'Transferencia'),
(2, '2026-08-11', 283200.00, 'Tarjeta'),
(3, '2026-08-12', 100000.00, 'Efectivo'),
(4, '2026-08-13', 339300.00, 'Transferencia'),
(5, '2026-08-14', 141600.00, 'Tarjeta');

SELECT * FROM pago;