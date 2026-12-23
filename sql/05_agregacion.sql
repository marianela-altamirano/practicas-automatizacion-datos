-- 05_agregacion.sql · Funciones de agregado, GROUP BY y HAVING


-- 1. Capacidad total, stock total y % de ocupación de la planta.
-- SUM ignora los NULL: el Silo Oeste 2 (sin dato de stock) suma capacidad pero no stock,
-- así que el % queda subestimado y conviene informarlo como dato parcial.
SELECT SUM(capacidad_t) AS cap_tot,
       SUM(stock_t)     AS stock_tot,
       ROUND(SUM(stock_t) * 100.0 / SUM(capacidad_t), 1) AS porc_tot
FROM silos;
-- Filas: 1


-- 2. Temperatura máxima, mínima y media, y cantidad de silos con lectura.
SELECT MAX(temp_c)           AS temp_max,
       MIN(temp_c)           AS temp_min,
       ROUND(AVG(temp_c), 1) AS prom,
       COUNT(temp_c)         AS lect
FROM silos;
-- Filas: 1


-- 3. Por sector: cantidad de silos, capacidad total y stock total.
SELECT sector,
       COUNT(nombre)    AS cant_silos,
       SUM(capacidad_t) AS cap_tot,
       SUM(stock_t)     AS stock_tot
FROM silos
GROUP BY sector
ORDER BY sector;
-- Filas: 4


-- 4. Por grano: cantidad de silos y stock promedio, con 'Sin asignar' donde no hay grano.
SELECT COALESCE(grano, 'Sin asignar') AS grano,
       COUNT(nombre)                  AS cant_silos,
       ROUND(AVG(stock_t), 1)         AS prom
FROM silos
GROUP BY grano;
-- Filas: 6


-- 5. Cantidad de sensores de cada tipo, incluidos los no asignados.
SELECT tipo, COUNT(codigo) AS cant_sensores
FROM sensores
GROUP BY tipo;
-- Filas: 3


-- 6. Ocupación % por sector, de mayor a menor.
-- Se dividen los totales del sector: promediar el % de cada silo daría el mismo peso
-- a un silo chico que a uno grande.
SELECT sector,
       ROUND(SUM(stock_t) * 100.0 / SUM(capacidad_t), 1) AS ocupacion
FROM silos
GROUP BY sector
ORDER BY ocupacion DESC;
-- Filas: 4


-- 7. Sectores con más de 1500 t de stock.
SELECT sector, SUM(stock_t) AS stock
FROM silos
GROUP BY sector
HAVING SUM(stock_t) > 1500;
-- Filas: 1


-- 8. Granos que se guardan en más de un silo, con los nombres de esos silos en una sola columna.
SELECT grano, STRING_AGG(nombre, ', ') AS nombre
FROM silos
GROUP BY grano
HAVING COUNT(*) > 1;
-- Filas: 3


-- 9. Sectores cuya temperatura máxima supera los 30 °C: máxima y cantidad de lecturas.
SELECT sector, MAX(temp_c) AS temp_max, COUNT(temp_c) AS lect
FROM silos
GROUP BY sector
HAVING MAX(temp_c) > 30;
-- Filas: 2


-- 10. Cantidad de sensores por silo, incluidos los que tienen 0, de mayor a menor.
-- El LEFT JOIN conserva los silos sin sensores y COUNT(se.id) les da 0 porque ignora los NULL;
-- COUNT(*) contaría la fila vacía y daría 1.
SELECT si.nombre, COUNT(se.id) AS cant_sensores
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id
GROUP BY si.id, si.nombre
ORDER BY cant_sensores DESC;
-- Filas: 12


-- 11. Silos con 2 o más sensores: nombre y cantidad.
SELECT si.nombre, COUNT(se.silo_id) AS cant_sensores
FROM silos si
INNER JOIN sensores se ON se.silo_id = si.id
GROUP BY si.id, si.nombre
HAVING COUNT(se.silo_id) >= 2;
-- Filas: 5


-- 12. Por sector: cantidad de silos y cantidad de sensores instalados.
-- El JOIN repite cada silo una vez por sensor (fan-out): COUNT(DISTINCT si.id)
-- evita contar el mismo silo más de una vez.
SELECT si.sector,
       COUNT(DISTINCT si.id) AS cant_silos,
       COUNT(se.instalado)   AS sens_instalados
FROM silos si
LEFT JOIN sensores se ON se.silo_id = si.id
GROUP BY si.sector;
-- Filas: 4
