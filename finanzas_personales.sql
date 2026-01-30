-- ============================================
-- Evaluación SQL - Finanzas Personales
-- Autor/a: Sofía Fajardo Rodríguez
-- Descripción: Consultas SQL sobre deudas personales
-- Motor: PostgreSQL
-- ============================================


-- 1. Eliminar tabla si existe
DROP TABLE IF EXISTS finanzas_personales;


-- 2. Crear tabla
CREATE TABLE finanzas_personales
(
    nombre VARCHAR(20) PRIMARY KEY,
    me_debe INTEGER,
    cuotas_cobrar INTEGER,
    le_debo INTEGER,
    cuotas_pagar INTEGER
);


-- 3. Insertar datos iniciales
INSERT INTO finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar) VALUES
('tía carmen', 0, 0, 5000, 1),
('papá', 0, 0, 15000, 3),
('nacho', 10000, 2, 7000, 1),
('almacén esquina', 0, 0, 13000, 2),
('vicios varios', 0, 0, 35000, 35),
('compañero trabajo', 50000, 5, 0, 0);


-- =================================================
-- CONSULTAS
-- =================================================

-- R1: ¿A quién(es) le debo más dinero y cuánto?
SELECT nombre, le_debo
FROM finanzas_personales
WHERE le_debo = (SELECT MAX(le_debo) FROM finanzas_personales);


-- R2: ¿Quién(es) me debe(n) más dinero y cuánto?
SELECT nombre, me_debe
FROM finanzas_personales
WHERE me_debe = (SELECT MAX(me_debe) FROM finanzas_personales);


-- R3: ¿Cuánto dinero debo en total?
SELECT SUM(le_debo) AS total_deuda
FROM finanzas_personales;


-- R4: ¿Cuánto dinero debo en promedio?
SELECT AVG(le_debo) AS promedio_deuda
FROM finanzas_personales;


-- R5: ¿Cuántos meses demoraría en pagar si solo pago 1 cuota por mes?
SELECT SUM(cuotas_pagar) AS meses
FROM finanzas_personales;


-- R6.1: Nueva deuda si cobro todo lo que me deben y lo uso para pagar
SELECT
    SUM(le_debo) - SUM(me_debe) AS nueva_deuda
FROM finanzas_personales;


-- R6.2: Valor mensual a pagar con cuotas ya acordadas
SELECT
    SUM(le_debo / NULLIF(cuotas_pagar, 0)) AS valor_cuota
FROM finanzas_personales
WHERE cuotas_pagar > 0;


-- R7: Insertar nuevo registro (pareja)
INSERT INTO finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
VALUES ('pareja', 0, 0, 50000, 1);


-- R8: ¿Cuánto será la cuota a pagar este mes?
SELECT
    SUM(le_debo / NULLIF(cuotas_pagar, 0)) AS cuota_mes
FROM finanzas_personales
WHERE cuotas_pagar > 0;


-- R9: Actualizar cuotas del almacén a 13
UPDATE finanzas_personales
SET cuotas_pagar = 13
WHERE nombre = 'almacén esquina';


-- R10: Cuota a pagar este mes después del ajuste
SELECT
    SUM(le_debo / NULLIF(cuotas_pagar, 0)) AS cuota_mes_actualizada
FROM finanzas_personales
WHERE cuotas_pagar > 0;


-- Ver tabla final
SELECT * FROM finanzas_personales;