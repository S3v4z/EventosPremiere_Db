USE eventos_premiere;

-- actualizar_estado_salon_trigger
DROP TRIGGER IF EXISTS actualizar_estado_salon_trigger;
DELIMITER //

CREATE TRIGGER actualizar_estado_salon_trigger
AFTER INSERT ON reserva
FOR EACH ROW
BEGIN
    UPDATE salon
    SET estado = 'Ocupado'
    WHERE id_salon = NEW.id_salon;
END //

DELIMITER ;


-- liberar_salon_trigger
DROP TRIGGER IF EXISTS liberar_salon_trigger;
DELIMITER //

CREATE TRIGGER liberar_salon_trigger
AFTER DELETE ON reserva
FOR EACH ROW
BEGIN
    UPDATE salon
    SET estado = 'Disponible'
    WHERE id_salon = OLD.id_salon;
END //

DELIMITER ;


-- auditoria_precios_trigger
DROP TRIGGER IF EXISTS auditoria_precios_trigger;
DELIMITER //

CREATE TRIGGER auditoria_precios_trigger
AFTER UPDATE ON salon
FOR EACH ROW
BEGIN
    IF OLD.precio_hora <> NEW.precio_hora THEN
        INSERT INTO auditoria_precio
        (id_salon, usuario, fecha, valor_anterior, valor_nuevo)
        VALUES
        (NEW.id_salon, USER(), NOW(), OLD.precio_hora, NEW.precio_hora);
    END IF;
END //

DELIMITER ;