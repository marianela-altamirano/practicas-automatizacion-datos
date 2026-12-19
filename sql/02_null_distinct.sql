-- 02_null_distinct.sql
-- Valores NULL, COALESCE, expresiones calculadas y DISTINCT sobre la tabla silos.


-- Silos sin lectura de temperatura.
SELECT nombre, temp_c
FROM silos
WHERE temp_c IS NULL;
-- Filas: 2


-- Nombre y temperatura de los silos con lectura, de la más fría a la más caliente.
SELECT nombre, temp_c
FROM silos
WHERE temp_c IS NOT NULL
ORDER BY temp_c ASC;
-- Filas: 10


-- Granos distintos, en orden alfabético.
-- DISTINCT trata a los NULL como un valor más: el silo sin grano aparece como una fila NULL.
SELECT DISTINCT grano
FROM silos
ORDER BY grano;
-- Filas: 6


-- Combinaciones distintas de sector y grano, ordenadas por sector.
SELECT DISTINCT sector, grano
FROM silos
ORDER BY sector, grano;
-- Filas: 10


-- Porcentaje de llenado (1 decimal), del más lleno al menos lleno.
-- Se multiplica por 100.0 para evitar la división entera entre columnas INTEGER.
SELECT nombre, stock_t, capacidad_t,
       ROUND(stock_t * 100.0 / capacidad_t, 1) AS pct_lleno
FROM silos
ORDER BY pct_lleno DESC NULLS LAST;
-- Filas: 12


-- Temperatura en °F (°C × 9 / 5 + 32) de los silos con más de 25 °C.
SELECT nombre, temp_c,
       ROUND(temp_c * 9 / 5 + 32, 1) AS temp_f
FROM silos
WHERE temp_c > 25;
-- Filas: 6


-- Silos vacíos o sin dato de stock, mostrando "Sin dato" cuando el stock es NULL.
-- COALESCE necesita valores del mismo tipo: stock_t::text convierte el número a texto.
SELECT nombre, COALESCE(stock_t::text, 'Sin dato') AS stock
FROM silos
WHERE stock_t = 0 OR stock_t IS NULL;
-- Filas: 3


-- Silos con 100 t libres o más, con "Sin asignar" donde no hay grano.
-- El Silo Oeste 2 no aparece: su stock es NULL, así que capacidad_t - stock_t da NULL,
-- y NULL >= 100 da UNKNOWN. El WHERE solo deja pasar las filas que dan TRUE.
SELECT nombre, COALESCE(grano, 'Sin asignar') AS grano
FROM silos
WHERE capacidad_t - stock_t >= 100;
-- Filas: 6
