-- 01_select_where_orderby.sql
-- Consultas básicas sobre la tabla silos: SELECT, WHERE, ORDER BY, LIMIT, LIKE, IN.


-- Nombre y grano de todos los silos.
SELECT nombre, grano
FROM silos;
-- Filas: 12


-- Silos de Soja.
SELECT nombre, grano
FROM silos
WHERE grano = 'Soja';
-- Filas: 3


-- Silos con temperatura mayor a 28 °C, de la más caliente a la más fría.
SELECT nombre, temp_c
FROM silos
WHERE temp_c > 28
ORDER BY temp_c DESC;
-- Filas: 3


-- Los 3 silos con más stock.
-- En PostgreSQL los NULL van primero en un orden DESC: NULLS LAST los manda al final.
SELECT nombre, stock_t
FROM silos
ORDER BY stock_t DESC NULLS LAST
LIMIT 3;
-- Filas: 3


-- Silos de Maíz o Trigo con más de 200 t de stock.
SELECT nombre, grano, stock_t
FROM silos
WHERE grano IN ('Maíz', 'Trigo')
  AND stock_t > 200;
-- Filas: 3


-- Silos cuyo nombre empieza con "Silo Sur", por capacidad de menor a mayor.
SELECT nombre, capacidad_t
FROM silos
WHERE nombre LIKE 'Silo Sur%'
ORDER BY capacidad_t ASC;
-- Filas: 3


-- Toneladas libres (capacidad - stock) de los silos con menos de 100 t libres.
SELECT nombre, capacidad_t, stock_t, capacidad_t - stock_t AS toneladas_libres
FROM silos
WHERE capacidad_t - stock_t < 100;
-- Filas: 5
