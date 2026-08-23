USE eventos_premiere;

-- Reservas en rango de fechas
SELECT r.id_reserva, cl.nombre AS cliente, s.nombre AS salon,
    r.fecha_inicio, r.fecha_fin, r.valor_total
FROM reserva r
JOIN cliente cl ON r.id_cliente = cl.id_cliente
JOIN salon s ON r.id_salon = s.id_salon
WHERE r.fecha_inicio BETWEEN '2026-08-01' AND '2026-08-31';

-- Salones con capacidad > X y disponibles

SELECT nombre, capacidad, precio_hora, estado
FROM salon
WHERE capacidad > 50
AND estado = 'Disponible';

-- Clientes corporativos con más de 3 reservas

SELECT cl.id_cliente, cl.nombre, COUNT(r.id_reserva) AS total_reservas
FROM cliente cl
JOIN reserva r ON cl.id_cliente = r.id_cliente
WHERE cl.tipo_cliente = 'Corporativo'
GROUP BY cl.id_cliente, cl.nombre
HAVING COUNT(r.id_reserva) > 3;

-- Vista resumen

DROP VIEW IF EXISTS vista_resumen_reservas;
CREATE VIEW vista_resumen_reservas AS
SELECT cl.nombre AS cliente,
    s.nombre AS salon,
    r.fecha_inicio,
    r.fecha_fin,
    r.valor_total AS total,
    r.estado
FROM reserva r
JOIN cliente cl ON r.id_cliente = cl.id_cliente
JOIN salon s ON r.id_salon = s.id_salon;