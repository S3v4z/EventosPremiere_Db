# EventosPremiere_Db
Sistema digitalizado para la gestion de reservas de salones de Eventors Premiere S.A.S


# Eventos Premier S.A.S. — Sistema de Reservas de Salones

## Descripción del proyecto

Base de datos MySQL para digitalizar la gestión de reservas de salones de
Eventos Premier S.A.S. Permite registrar salones, clientes, reservas y
pagos, controlar la disponibilidad de cada salón, calcular automáticamente
el valor de las reservas (con IVA) y auditar los cambios de precio por hora.

**Motor:** MySQL 8.0
**Base de datos:** `eventos_premiere`

## Estructura del repositorio

```
eventos-premier-db/
├── README.md
├── scripts/
│   ├── eventos_premiere.sql         # CREATE DATABASE, CREATE TABLE, datos de prueba
│   ├── funciones.sql        # Funciones personalizadas
│   ├── Triggers.sql         # Triggers de control y auditoría
│   └── consultas.sql # Vista y consultas SQL
```

## Instrucciones de ejecución (consola)

1. Clona el repositorio y entra a la carpeta:
   ```bash
   git clone <url-del-repo>
   cd eventos-premier-db
   ```
### Ejecutar los scripts por separado 

```bash
mysql -u root -p < scripts/eventos_premiere.sql
mysql -u root -p < scripts/funciones.sql
mysql -u root -p < scripts/Triggers.sql
mysql -u root -p < scripts/consultas.sql
```
Deben ejecutarse en ese orden, ya que cada uno depende del anterior
(las funciones y triggers necesitan las tablas creadas; las consultas
necesitan datos).

## Ejemplos de uso

### Funciones

```sql
-- Calcula el total de una reserva con IVA (19%)
SELECT calcular_total_reserva(80000, 3);
-- → 285600.00

-- Verifica si un salón está disponible en un rango de fechas (1 = sí, 0 = no)
SELECT verificar_disponibilidad(1, '2026-08-17 13:00:00', '2026-08-17 15:00:00');
-- → 1 (disponible)
```

### Triggers

```sql
-- Al insertar una reserva, el salón pasa a 'Ocupado' automáticamente
INSERT INTO reserva (fecha_inicio, fecha_fin, total_horas, valor_total, estado, id_cliente, id_salon)
VALUES ('2026-08-22 09:00:00', '2026-08-22 12:00:00', 3, 285600.00, 'Confirmada', 5, 1);
-- actualizar_estado_salon_trigger cambia salon.estado a 'Ocupado'

-- Al eliminar esa reserva, el salón vuelve a 'Disponible'
DELETE FROM reserva WHERE id_reserva = 6;
-- liberar_salon_trigger cambia salon.estado a 'Disponible'

-- Al cambiar el precio de un salón, se registra en auditoria_precio
UPDATE salon SET precio_hora = 95000.00 WHERE id_salon = 1;
-- auditoria_precios_trigger inserta el usuario, fecha y valores anterior/nuevo
```

### Consultas y vista

```sql
-- Reservas en un rango de fechas
SELECT * FROM reserva WHERE fecha_inicio BETWEEN '2026-08-01' AND '2026-08-31';

-- Salones con capacidad mayor a 50 y disponibles
SELECT nombre, capacidad, precio_hora, estado
FROM salon WHERE capacidad > 50 AND estado = 'Disponible';

-- Clientes corporativos con más de 3 reservas
SELECT cl.nombre, COUNT(r.id_reserva) AS total_reservas
FROM cliente cl JOIN reserva r ON cl.id_cliente = r.id_cliente
WHERE cl.tipo_cliente = 'Corporativo'
GROUP BY cl.id_cliente, cl.nombre
HAVING COUNT(r.id_reserva) > 3;

-- Vista con el resumen de reservas
SELECT * FROM vista_resumen_reservas;
```

## Créditos

**Autor:** [Juan Sebastián Torres Benitez]
