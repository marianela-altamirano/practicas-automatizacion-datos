-- 03_logica_null_y_expresiones.sql
-- Ejercicios de integración: lógica de tres valores con NULL, BETWEEN, LIKE,
-- concatenación de texto y porcentajes sobre la tabla silos.


-- ------------------------------------------------------------
-- Por qué NULL necesita un trato especial
-- ------------------------------------------------------------
-- Comparar cualquier valor con NULL (=, <>, >, <) da UNKNOWN, ni TRUE ni FALSE,
-- y el WHERE solo deja pasar las filas cuya condición da TRUE.
--   * WHERE temp_c = NULL nunca devuelve filas: para NULL se usa IS NULL.
--   * WHERE grano <> 'Soja' no trae al Silo Oeste 3 (grano NULL): la base no sabe
--     qué grano tiene, así que no puede afirmar que "no es Soja".
--
-- Ejemplo con el Silo Oeste 2 (temp_c NULL, sector 'D'):
--   temp_c > 25                   → UNKNOWN  → no aparece
--   temp_c > 25 OR sector = 'D'   → TRUE     → aparece   (UNKNOWN OR TRUE = TRUE)
--   temp_c > 25 AND sector = 'D'  → UNKNOWN  → no aparece (UNKNOWN AND TRUE = UNKNOWN)
--   NOT (temp_c > 25)             → UNKNOWN  → no aparece (NOT UNKNOWN = UNKNOWN)
--   temp_c IS NULL                → TRUE     → aparece


-- ------------------------------------------------------------
-- Filtros y orden
-- ------------------------------------------------------------

-- Nombre y capacidad de los silos del sector B, de mayor a menor capacidad.
SELECT nombre, capacidad_t
FROM silos
WHERE sector = 'B'
ORDER BY capacidad_t DESC;
-- Filas: 3


-- Silos con capacidad entre 500 y 800 t (inclusive) en el sector A o C.
SELECT nombre, sector, capacidad_t
FROM silos
WHERE sector IN ('A', 'C')
  AND capacidad_t BETWEEN 500 AND 800;
-- Filas: 4


-- Silos cuyo nombre termina en "1".
SELECT nombre
FROM silos
WHERE nombre LIKE '%1';
-- Filas: 4


-- Sectores distintos que tienen al menos un silo de Maíz.
SELECT DISTINCT sector
FROM silos
WHERE grano = 'Maíz'
ORDER BY sector;
-- Filas: 3


-- ------------------------------------------------------------
-- Condiciones con NULL
-- ------------------------------------------------------------

-- Silos que no son de Soja, incluyendo los que no tienen grano asignado.
-- NULL <> 'Soja' da UNKNOWN, por eso los NULL se incluyen explícitamente.
SELECT nombre, COALESCE(grano, 'Sin grano') AS grano
FROM silos
WHERE grano <> 'Soja' OR grano IS NULL;
-- Filas: 9


-- Silos que no son de Maíz, incluyendo los que no tienen grano.
SELECT nombre, COALESCE(grano, 'Sin grano') AS grano
FROM silos
WHERE grano <> 'Maíz' OR grano IS NULL;
-- Filas: 8


-- Silos con temperatura menor o igual a 25 °C o sin lectura.
SELECT nombre, temp_c
FROM silos
WHERE temp_c <= 25 OR temp_c IS NULL;
-- Filas: 6


-- Los 2 silos más calientes, sin contar los que no tienen lectura.
SELECT nombre, temp_c
FROM silos
WHERE temp_c IS NOT NULL
ORDER BY temp_c DESC
LIMIT 2;
-- Filas: 2


-- ------------------------------------------------------------
-- Expresiones: porcentajes, diferencias y texto
-- ------------------------------------------------------------

-- Porcentaje de llenado (1 decimal) de los silos llenos en más del 90 %.
SELECT nombre, ROUND(stock_t * 100.0 / capacidad_t, 1) AS pct_lleno
FROM silos
WHERE stock_t * 100.0 / capacidad_t > 90
ORDER BY pct_lleno DESC;
-- Filas: 4


-- Porcentaje de llenado (1 decimal) de los silos de Soja.
SELECT nombre, ROUND(stock_t * 100.0 / capacidad_t, 1) AS pct_lleno
FROM silos
WHERE grano = 'Soja';
-- Filas: 3


-- Toneladas libres de cada silo, de más libre a menos libre, con los NULL al final.
SELECT nombre, capacidad_t - stock_t AS libres_t
FROM silos
ORDER BY libres_t DESC NULLS LAST;
-- Filas: 12


-- Etiqueta en una sola columna con el formato "Silo Norte 1 – Soja (A)",
-- con "Sin grano" cuando el grano es NULL.
-- Sin el COALESCE, la concatenación con un NULL daría NULL en toda la etiqueta.
SELECT nombre || ' – ' || COALESCE(grano, 'Sin grano') || ' (' || sector || ')' AS etiqueta
FROM silos;
-- Filas: 12
