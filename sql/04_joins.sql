-- 04_joins.sql · JOINs entre silos y sensores


-- 1. Nombre del silo y código de cada sensor instalado.
SELECT si.nombre, se.codigo
FROM silos si
INNER JOIN sensores se ON se.silo_id = si.id;
-- Filas: 14


-- 2. Sensores de temperatura instalados, ordenados por nombre del silo.
SELECT si.nombre, se.codigo
FROM silos si
INNER JOIN sensores se ON se.silo_id = si.id
WHERE se.tipo = 'Temperatura'
ORDER BY si.nombre;
-- Filas: 8


-- 3. Código, tipo y nombre del silo de los sensores instalados en el sector C.
SELECT se.codigo, se.tipo, si.nombre
FROM silos si
INNER JOIN sensores se ON se.silo_id = si.id
WHERE si.sector = 'C';
-- Filas: 4


-- 4. Todos los silos con el código de sus sensores, incluidos los que no tienen ninguno.
-- LEFT JOIN conserva todos los silos: los que no tienen sensor aparecen con codigo NULL.
-- Hay más filas que silos porque un silo con varios sensores se repite, una vez por sensor.
SELECT si.nombre, se.codigo
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id;
-- Filas: 18


-- 5. Silos que no tienen ningún sensor.
-- Anti-join: el LEFT JOIN deja en NULL las columnas de sensores cuando no hay coincidencia,
-- y el WHERE se queda solo con esas filas. Se filtra por se.id porque, al ser clave primaria,
-- solo puede ser NULL si no hubo coincidencia.
SELECT si.nombre
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id
WHERE se.id IS NULL;
-- Filas: 4


-- 6. Sensores que no están asignados a ningún silo.
SELECT se.codigo, se.tipo
FROM sensores se
LEFT JOIN silos si ON si.id = se.silo_id
WHERE si.id IS NULL;
-- Filas: 2


-- 7. Todos los silos con su sensor de nivel, si lo tienen.
-- El filtro va en el ON: en el WHERE descartaría los silos sin sensor de nivel.
SELECT si.nombre, se.codigo
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id AND se.tipo = 'Nivel';
-- Filas: 12


-- 8. Silos con sensor de nivel y más de 500 t de stock: nombre, stock y código del sensor.
SELECT si.nombre, si.stock_t, se.codigo
FROM silos si
INNER JOIN sensores se ON se.silo_id = si.id
WHERE se.tipo = 'Nivel'
  AND si.stock_t > 500;
-- Filas: 4


-- 9. Sensores instalados en silos durante 2025: código, tipo, nombre y grano del silo.
SELECT se.codigo, se.tipo, si.nombre, si.grano
FROM sensores se
INNER JOIN silos si ON se.silo_id = si.id
WHERE EXTRACT(YEAR FROM se.instalado) = 2025;
-- Filas: 3


-- 10. Auditoría de asignaciones: silos sin sensor y sensores sin silo en una sola lista.
-- FULL JOIN conserva las filas sin coincidencia de los dos lados,
-- y COALESCE reemplaza los NULL resultantes por un texto que indica qué falta.
SELECT COALESCE(si.nombre, 'Sin asignar') AS nombre_silo,
       COALESCE(se.codigo, 'Sin sensor')  AS codigo_sensor
FROM silos si
FULL JOIN sensores se ON se.silo_id = si.id;
-- Filas: 20


-- 11. Pares de silos que están en el mismo sector, sin repetir pares.
SELECT s1.nombre AS silo_1, s2.nombre AS silo_2
FROM silos s1
INNER JOIN silos s2 ON s1.sector = s2.sector AND s1.id < s2.id;
-- Filas: 12


-- 12. Silos de Soja o Maíz que no tienen sensor de temperatura.
-- El tipo se filtra en el ON para buscar solo sensores de temperatura sin perder silos;
-- el IS NULL del WHERE deja los que no tienen ninguno, aunque tengan sensores de otro tipo.
SELECT si.nombre
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id AND se.tipo = 'Temperatura'
WHERE si.grano IN ('Soja', 'Maíz')
  AND se.id IS NULL;
-- Filas: 2


-- 13. Silos que no tienen sensor de nivel: nombre y sector, ordenados por sector.
SELECT si.nombre, si.sector
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id AND se.tipo = 'Nivel'
WHERE se.id IS NULL
ORDER BY si.sector;
-- Filas: 7
