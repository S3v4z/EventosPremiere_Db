
--FUNCIONES--

--calcular_total_reserva--
DELIMITER //

CREATE FUNCTION calcular_total_reserva(
    precio_hora DECIMAL(10,2),
    horas DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio_hora * horas * 1.19;
END //

DELIMITER ;

SELECT calcular_total_reserva(80000, 3);

--verificar_disponibilidad--
DELIMITER //

CREATE FUNCTION verificar_disponibilidad(
    p_salon_id INT,
    p_fecha_inicio DATETIME,
    p_fecha_fin DATETIME
)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE cantidad_reservas INT;

    SELECT COUNT(*)
    INTO cantidad_reservas
    FROM reserva
    WHERE id_salon = p_salon_id
    AND fecha_inicio < p_fecha_fin
    AND fecha_fin > p_fecha_inicio;

    IF cantidad_reservas = 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END //

DELIMITER ;

SELECT verificar_disponibilidad(
    1,
    '2026-08-17 13:00:00',
    '2026-08-17 15:00:00'
);