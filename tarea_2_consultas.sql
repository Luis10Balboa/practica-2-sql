-- Caso 1: Análisis de Productos
---------------------------------------------
-- Funbciones a usar:
-- UPPER() → convierte texto a mayúsculas
-- ROUND(numero, 2) → redondea a 2 decimales
-- ORDER BY ... DESC → orden descendente
-- LIMIT → limitar resultados

SELECT 
    UPPER(nombre) AS nombre_producto,
    ROUND(precio, 2) AS precio_redondeado,
    stock,
    ROUND(precio * stock, 2) AS valor_total_inventario
FROM productos
ORDER BY valor_total_inventario DESC
LIMIT 10;


-- Caso 2: Base de Datos de Clientes
---------------------------------------------
-- Funciones a usar:
-- LOWER() → minúsculas
-- CURRENT_DATE → fecha actual
-- EXTRACT(YEAR FROM fecha) → obtener año

SELECT
    apellido || ', ' || nombre AS nombre_completo,
    LOWER(email) AS email,
    ciudad,
    EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM fecha_registro) 
        AS anios_desde_registro
FROM clientes
ORDER BY anios_desde_registro DESC;


-- CASO 3: SISTEMA DE RECOMENDACIONES
-----------------------------------------------
-- Funciones a usar:
-- LENGTH() → cuenta caracteres
-- Operaciones matemáticas
-- WHERE con múltiples condiciones

SELECT
    nombre,
    ROUND(precio, 2) AS precio,
    LENGTH(descripcion) AS longitud_descripcion,
    ROUND(precio / LENGTH(descripcion), 2) AS relacion_precio_longitud
FROM productos
WHERE precio < 100
  AND LENGTH(descripcion) >= 30
ORDER BY relacion_precio_longitud ASC
LIMIT 5;