-- ============================================================================
-- 🎓 SQL MASTERY CON SAKILA - DE PRINCIPIANTE A EXPERTO
-- ============================================================================
-- Archivo de práctica con todos los ejemplos y ejercicios
-- Base de datos: Sakila (MySQL)
-- ============================================================================

-- Para usar este archivo:
-- 1. Asegúrate de tener la base de datos Sakila instalada
-- 2. USE sakila;
-- 3. Ejecuta las consultas sección por sección

USE sakila;

-- ============================================================================
-- MÓDULO 1: FUNDAMENTOS Y SELECT BÁSICO
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1.2 SELECT Básico
-- ----------------------------------------------------------------------------

-- Ejemplo 1.1: Seleccionar todas las columnas
SELECT *
FROM actor;

-- Ejemplo 1.2: Seleccionar columnas específicas
SELECT first_name, last_name
FROM actor;

-- Ejemplo 1.3: Alias de columnas
SELECT
    first_name AS nombre,
    last_name AS apellido
FROM actor;

-- También válido sin AS
SELECT
    first_name nombre,
    last_name apellido
FROM actor;

-- Ejemplo 1.4: Expresiones calculadas
-- Concatenar nombre completo
SELECT
    CONCAT(first_name, ' ', last_name) AS nombre_completo
FROM actor;

-- Cálculos matemáticos
SELECT
    title,
    rental_rate,
    rental_rate * 1.21 AS precio_con_iva
FROM film;

-- Ejemplo 1.5: Valores literales
SELECT
    title,
    'DVD' AS formato,
    rental_rate
FROM film;

-- ----------------------------------------------------------------------------
-- 1.3 DISTINCT - Eliminando Duplicados
-- ----------------------------------------------------------------------------

-- ¿Cuántos años de lanzamiento diferentes hay?
SELECT DISTINCT release_year
FROM film;

-- Combinaciones únicas de rating y duración de alquiler
SELECT DISTINCT rating, rental_duration
FROM film;

-- ----------------------------------------------------------------------------
-- 1.4 Ejercicios Módulo 1
-- ----------------------------------------------------------------------------

-- E1.1: Lista todos los títulos de películas
SELECT title FROM film;

-- E1.2: Muestra nombre, apellido y email de todos los clientes
SELECT first_name, last_name, email FROM customer;

-- E1.3: Lista todas las categorías de películas (sin duplicados)
SELECT DISTINCT name FROM category;

-- E1.4: Muestra el título y el precio de alquiler con 10% de descuento
SELECT title, rental_rate, rental_rate * 0.9 AS precio_con_descuento FROM film;

-- E1.5: Lista todos los idiomas disponibles en la base de datos
SELECT name FROM language;


-- ============================================================================
-- MÓDULO 2: FILTRADO CON WHERE
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.2 Comparaciones Básicas
-- ----------------------------------------------------------------------------

-- Ejemplo 2.1: Igualdad
-- Películas con rating PG-13
SELECT title, rating
FROM film
WHERE rating = 'PG-13';

-- Actores con apellido 'DAVIS'
SELECT *
FROM actor
WHERE last_name = 'DAVIS';

-- Ejemplo 2.2: Comparaciones numéricas
-- Películas que cuestan más de 2.99 para alquilar
SELECT title, rental_rate
FROM film
WHERE rental_rate > 2.99;

-- Películas cortas (menos de 60 minutos)
SELECT title, length
FROM film
WHERE length < 60;

-- ----------------------------------------------------------------------------
-- 2.3 Operadores Lógicos: AND, OR, NOT
-- ----------------------------------------------------------------------------

-- Ejemplo 2.3: AND (todas las condiciones deben cumplirse)
SELECT title, rating, rental_rate
FROM film
WHERE rating = 'PG-13'
  AND rental_rate > 2.99;

-- Ejemplo 2.4: OR (al menos una condición debe cumplirse)
SELECT title, rating
FROM film
WHERE rating = 'G'
   OR rating = 'PG';

-- Ejemplo 2.5: NOT (negación)
SELECT title, rating
FROM film
WHERE NOT rating = 'NC-17';

-- Equivalente a:
SELECT title, rating
FROM film
WHERE rating <> 'NC-17';

-- Ejemplo 2.6: Combinando operadores (precedencia)
-- ⚠️ CUIDADO con la precedencia: AND se evalúa antes que OR

-- Esto NO es lo que parece (se interpreta como: G OR (PG AND rental_rate > 2.99)):
SELECT title, rating, rental_rate
FROM film
WHERE rating = 'G'
   OR rating = 'PG'
    AND rental_rate > 2.99;

-- Usa paréntesis para claridad:
SELECT title, rating, rental_rate
FROM film
WHERE (rating = 'G' OR rating = 'PG')
  AND rental_rate > 2.99;

-- ----------------------------------------------------------------------------
-- 2.4 BETWEEN - Rangos
-- ----------------------------------------------------------------------------

-- Películas entre 90 y 120 minutos
SELECT title, length
FROM film
WHERE length BETWEEN 90 AND 120;

-- Equivalente a:
SELECT title, length
FROM film
WHERE length >= 90 AND length <= 120;

-- Alquileres en un rango de fechas
SELECT rental_id, rental_date
FROM rental
WHERE rental_date BETWEEN '2005-05-25' AND '2005-05-31';

-- ----------------------------------------------------------------------------
-- 2.5 IN - Lista de Valores
-- ----------------------------------------------------------------------------

-- Películas con rating G, PG o PG-13
SELECT title, rating
FROM film
WHERE rating IN ('G', 'PG', 'PG-13');

-- Equivalente a:
SELECT title, rating
FROM film
WHERE rating = 'G'
   OR rating = 'PG'
   OR rating = 'PG-13';

-- NOT IN
SELECT title, rating
FROM film
WHERE rating NOT IN ('NC-17', 'R');

-- ----------------------------------------------------------------------------
-- 2.6 LIKE - Patrones de Texto
-- ----------------------------------------------------------------------------

-- Títulos que empiezan con 'A'
SELECT title
FROM film
WHERE title LIKE 'A%';

-- Títulos que terminan con 'MAN'
SELECT title
FROM film
WHERE title LIKE '%MAN';

-- Títulos que contienen 'LOVE'
SELECT title
FROM film
WHERE title LIKE '%LOVE%';

-- Títulos con exactamente 5 caracteres
SELECT title
FROM film
WHERE title LIKE '_____';

-- Títulos que empiezan con 'A' y tienen 'N' como tercera letra
SELECT title
FROM film
WHERE title LIKE 'A_N%';

-- ----------------------------------------------------------------------------
-- 2.7 NULL - El Valor Desconocido
-- ----------------------------------------------------------------------------

-- ❌ INCORRECTO: Esto nunca devuelve resultados
SELECT *
FROM rental
WHERE return_date = NULL;

-- ✅ CORRECTO: Usar IS NULL
SELECT *
FROM rental
WHERE return_date IS NULL;

-- Alquileres que SÍ han sido devueltos
SELECT *
FROM rental
WHERE return_date IS NOT NULL;

-- Ejemplo 2.7: NULL en expresiones
SELECT
    rental_id,
    return_date,
    return_date + INTERVAL 1 DAY AS dia_siguiente
FROM rental
WHERE return_date IS NULL;

-- ----------------------------------------------------------------------------
-- 2.8 Ejercicios Módulo 2
-- ----------------------------------------------------------------------------

-- E2.1: Películas con duración mayor a 180 minutos
SELECT title, length
FROM film
WHERE length > 180;

-- E2.2: Clientes cuyo apellido empieza con 'S'
SELECT first_name, last_name
FROM customer
WHERE last_name LIKE 'S%';

-- E2.3: Películas con rating R o NC-17 y rental_rate menor a 3
SELECT title, rating, rental_rate
FROM film
WHERE rating IN ('R', 'NC-17')
  AND rental_rate < 3;

-- E2.4: Pagos entre 5 y 10 dólares
SELECT payment_id, amount
FROM payment
WHERE amount BETWEEN 5 AND 10;

-- E2.5: Actores cuyo nombre contiene 'ER'
SELECT first_name, last_name
FROM actor
WHERE first_name LIKE '%ER%';

-- E2.6: Alquileres no devueltos (return_date es NULL)
SELECT rental_id, rental_date, return_date
FROM rental
WHERE return_date IS NULL;

-- E2.7: Películas con descripción que contenga 'Drama' pero NO sean rating 'R'
SELECT title, description, rating
FROM film
WHERE description LIKE '%Drama%'
  AND rating <> 'R';


-- ============================================================================
-- MÓDULO 3: ORDENACIÓN Y LIMITACIÓN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 3.1 ORDER BY - Ordenación
-- ----------------------------------------------------------------------------

-- Ejemplo 3.1: Ordenación simple
-- Actores ordenados por apellido (ascendente por defecto)
SELECT first_name, last_name
FROM actor
ORDER BY last_name;

-- Películas ordenadas por duración (descendente)
SELECT title, length
FROM film
ORDER BY length DESC;

-- Ejemplo 3.2: Ordenación múltiple
-- Primero por apellido, luego por nombre
SELECT first_name, last_name
FROM actor
ORDER BY last_name ASC, first_name ASC;

-- Películas por rating (ascendente) y luego por rental_rate (descendente)
SELECT title, rating, rental_rate
FROM film
ORDER BY rating ASC, rental_rate DESC;

-- Ejemplo 3.3: Ordenar por posición de columna
-- Ordenar por la segunda columna (no recomendado, pero válido)
SELECT title, length, rental_rate
FROM film
ORDER BY 2 DESC;

-- Ejemplo 3.4: Ordenar por expresiones
-- Ordenar por nombre completo
SELECT first_name, last_name
FROM actor
ORDER BY CONCAT(last_name, ', ', first_name);

-- Ordenar por valor calculado
SELECT title, rental_rate, replacement_cost,
       replacement_cost / rental_rate AS ratio
FROM film
ORDER BY replacement_cost / rental_rate DESC;

-- Ejemplo 3.5: NULL en ordenación
-- Los NULL aparecen al final en orden ASC (MySQL)
SELECT rental_id, return_date
FROM rental
ORDER BY return_date ASC
    LIMIT 20;

-- Los NULL aparecen primero en orden DESC
SELECT rental_id, return_date
FROM rental
ORDER BY return_date DESC
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 3.2 LIMIT y OFFSET - Paginación
-- ----------------------------------------------------------------------------

-- Ejemplo 3.6: Top N resultados
-- Las 10 películas más largas
SELECT title, length
FROM film
ORDER BY length DESC
    LIMIT 10;

-- Los 5 clientes más recientes
SELECT customer_id, first_name, last_name, create_date
FROM customer
ORDER BY create_date DESC
    LIMIT 5;

-- Ejemplo 3.7: Paginación
-- Primera página (registros 1-10)
SELECT title, rental_rate
FROM film
ORDER BY title
    LIMIT 10 OFFSET 0;

-- Segunda página (registros 11-20)
SELECT title, rental_rate
FROM film
ORDER BY title
    LIMIT 10 OFFSET 10;

-- Tercera página (registros 21-30)
SELECT title, rental_rate
FROM film
ORDER BY title
    LIMIT 10 OFFSET 20;

-- Sintaxis alternativa para segunda página
SELECT title, rental_rate
FROM film
ORDER BY title
    LIMIT 10, 10;  -- LIMIT offset, count

-- ----------------------------------------------------------------------------
-- 3.3 Ejercicios Módulo 3
-- ----------------------------------------------------------------------------

-- E3.1: Las 5 películas más caras de alquilar
SELECT title, rental_rate
FROM film
ORDER BY rental_rate DESC
    LIMIT 5;

-- E3.2: Actores ordenados por apellido descendente, luego nombre ascendente
SELECT first_name, last_name
FROM actor
ORDER BY last_name DESC, first_name ASC;

-- E3.3: Los 10 pagos más altos
SELECT payment_id, amount, payment_date
FROM payment
ORDER BY amount DESC
    LIMIT 10;

-- E3.4: Películas de la "tercera página" (21-30) ordenadas por título
SELECT title, rental_rate
FROM film
ORDER BY title
    LIMIT 10 OFFSET 20;

-- E3.5: Las 3 películas más cortas con rating 'G'
SELECT title, length, rating
FROM film
WHERE rating = 'G'
ORDER BY length ASC
    LIMIT 3;


-- ============================================================================
-- MÓDULO 4: FUNCIONES ESCALARES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 4.2 Funciones de Texto
-- ----------------------------------------------------------------------------

-- Ejemplo 4.1: Manipulación básica
SELECT
    first_name,
    last_name,
    CONCAT(first_name, ' ', last_name) AS nombre_completo,
    LENGTH(first_name) AS longitud_nombre,
    UPPER(first_name) AS mayusculas,
    LOWER(last_name) AS minusculas
FROM actor
         LIMIT 5;

-- Ejemplo 4.2: Extracción y búsqueda
SELECT
    title,
    SUBSTRING(title, 1, 10) AS primeros_10,
    POSITION(' ' IN title) AS pos_espacio,
    LEFT(title, 5) AS izquierda_5,
    RIGHT(title, 5) AS derecha_5
FROM film
    LIMIT 5;

-- Ejemplo 4.3: Limpieza y reemplazo
SELECT
    title,
    TRIM(title) AS sin_espacios,
    LTRIM(title) AS sin_espacios_izq,
    RTRIM(title) AS sin_espacios_der,
    REPLACE(title, ' ', '_') AS con_guiones
FROM film
         LIMIT 5;

-- ----------------------------------------------------------------------------
-- 4.3 Funciones Numéricas
-- ----------------------------------------------------------------------------

-- Ejemplo 4.4: Redondeo
SELECT
    title,
    rental_rate,
    ROUND(rental_rate, 1) AS redondeado_1dec,
    ROUND(rental_rate) AS redondeado_entero,
    TRUNCATE(rental_rate, 1) AS truncado,
    CEILING(rental_rate) AS techo,
    FLOOR(rental_rate) AS piso
FROM film
         LIMIT 5;

-- Ejemplo 4.5: Matemáticas
SELECT
    title,
    rental_rate,
    replacement_cost,
    ABS(rental_rate - 3) AS diferencia_abs,
    MOD(replacement_cost, 10) AS resto_div_10,
    POWER(rental_rate, 2) AS al_cuadrado,
    SQRT(replacement_cost) AS raiz
FROM film
         LIMIT 5;

-- ----------------------------------------------------------------------------
-- 4.4 Funciones de Fecha/Hora
-- ----------------------------------------------------------------------------

-- Ejemplo 4.6: Extracción de componentes
SELECT
    rental_id,
    rental_date,
    YEAR(rental_date) AS anio,
    MONTH(rental_date) AS mes,
    DAY(rental_date) AS dia,
    HOUR(rental_date) AS hora,
    MINUTE(rental_date) AS minuto,
    DAYOFWEEK(rental_date) AS dia_semana,
    DAYNAME(rental_date) AS nombre_dia,
    MONTHNAME(rental_date) AS nombre_mes
FROM rental
    LIMIT 5;

-- Ejemplo 4.7: Aritmética de fechas
SELECT
    rental_id,
    rental_date,
    return_date,
    DATEDIFF(return_date, rental_date) AS dias_alquiler,
    DATE_ADD(rental_date, INTERVAL 7 DAY) AS una_semana_despues,
    DATE_SUB(rental_date, INTERVAL 1 MONTH) AS un_mes_antes,
    DATE_FORMAT(rental_date, '%d/%m/%Y') AS fecha_esp,
    DATE_FORMAT(rental_date, '%W, %M %d, %Y') AS fecha_larga
FROM rental
WHERE return_date IS NOT NULL
    LIMIT 5;

-- Ejemplo 4.8: Fecha/hora actual
SELECT
    rental_id,
    rental_date,
    NOW() AS ahora,
    CURDATE() AS fecha_actual,
    CURTIME() AS hora_actual,
    DATEDIFF(CURDATE(), rental_date) AS dias_desde_alquiler
FROM rental
         LIMIT 5;

-- ----------------------------------------------------------------------------
-- 4.5 Funciones Condicionales
-- ----------------------------------------------------------------------------

-- Ejemplo 4.9: CASE WHEN
-- CASE simple
SELECT
    title,
    rating,
    CASE rating
        WHEN 'G' THEN 'Todos los públicos'
        WHEN 'PG' THEN 'Guía parental sugerida'
        WHEN 'PG-13' THEN 'Mayores de 13'
        WHEN 'R' THEN 'Restringido'
        WHEN 'NC-17' THEN 'Solo adultos'
        ELSE 'Desconocido'
        END AS rating_espanol
FROM film
         LIMIT 10;

-- CASE buscado (con condiciones)
SELECT
    title,
    length,
    CASE
        WHEN length < 60 THEN 'Corto'
        WHEN length BETWEEN 60 AND 120 THEN 'Normal'
        WHEN length > 120 THEN 'Largo'
        ELSE 'Desconocido'
        END AS duracion_categoria
FROM film
         LIMIT 10;

-- Ejemplo 4.10: IF y IFNULL
SELECT
    rental_id,
    return_date,
    IF(return_date IS NULL, 'No devuelto', 'Devuelto') AS estado,
    IFNULL(return_date, 'Pendiente') AS fecha_devolucion,
    COALESCE(return_date, rental_date, NOW()) AS alguna_fecha
FROM rental
         LIMIT 10;

-- Ejemplo 4.11: NULLIF
SELECT
    title,
    rental_rate,
    replacement_cost,
    replacement_cost / NULLIF(rental_rate, 0) AS ratio_seguro
FROM film
         LIMIT 5;

-- ----------------------------------------------------------------------------
-- 4.6 Ejercicios Módulo 4
-- ----------------------------------------------------------------------------

-- E4.1: Muestra el título en minúsculas y su longitud en caracteres
SELECT
    title,
    LOWER(title) AS titulo_minusculas,
    LENGTH(title) AS longitud
FROM film
         LIMIT 10;

-- E4.2: Calcula el precio de alquiler redondeado al euro más cercano
SELECT
    title,
    rental_rate,
    ROUND(rental_rate) AS precio_redondeado
FROM film
         LIMIT 10;

-- E4.3: Muestra el nombre del día y mes de cada alquiler
SELECT
    rental_id,
    rental_date,
    DAYNAME(rental_date) AS dia,
    MONTHNAME(rental_date) AS mes
FROM rental
         LIMIT 10;

-- E4.4: Clasifica las películas por precio: 'Barata' (<2), 'Normal' (2-4), 'Cara' (>4)
SELECT
    title,
    rental_rate,
    CASE
        WHEN rental_rate < 2 THEN 'Barata'
        WHEN rental_rate BETWEEN 2 AND 4 THEN 'Normal'
        WHEN rental_rate > 4 THEN 'Cara'
        END AS categoria_precio
FROM film
         LIMIT 15;

-- E4.5: Calcula cuántos días hace desde cada alquiler hasta hoy
SELECT
    rental_id,
    rental_date,
    DATEDIFF(CURDATE(), rental_date) AS dias_desde_alquiler
FROM rental
         LIMIT 10;

-- E4.6: Muestra las primeras 3 letras del título + '...' si tiene más de 20 caracteres
SELECT
    title,
    LENGTH(title) AS longitud,
    CASE
        WHEN LENGTH(title) > 20 THEN CONCAT(LEFT(title, 3), '...')
        ELSE title
        END AS titulo_corto
FROM film
         LIMIT 15;


-- ============================================================================
-- MÓDULO 5: TEORÍA DE CONJUNTOS (UNION, INTERSECT, EXCEPT)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 5.2 UNION y UNION ALL
-- ----------------------------------------------------------------------------

-- Ejemplo 5.1: UNION básico
-- Todos los nombres (actores y clientes) sin duplicados
SELECT first_name, last_name, 'Actor' AS tipo
FROM actor
UNION
SELECT first_name, last_name, 'Cliente' AS tipo
FROM customer;

-- Ejemplo 5.2: UNION ALL (mantener duplicados)
SELECT first_name, last_name
FROM actor
UNION ALL
SELECT first_name, last_name
FROM customer;

-- Ejemplo 5.3: Comparación UNION vs UNION ALL
-- UNION elimina duplicados
SELECT first_name FROM actor
UNION
SELECT first_name FROM customer;

-- UNION ALL mantiene todos
SELECT first_name FROM actor
UNION ALL
SELECT first_name FROM customer;

-- Ejemplo 5.4: UNION con diferentes tablas
SELECT title, rental_rate, 'Barata' AS categoria
FROM film
WHERE rental_rate < 1

UNION

SELECT title, rental_rate, 'Normal' AS categoria
FROM film
WHERE rental_rate BETWEEN 1 AND 3

UNION

SELECT title, rental_rate, 'Cara' AS categoria
FROM film
WHERE rental_rate > 3

ORDER BY rental_rate;

-- ----------------------------------------------------------------------------
-- 5.3 INTERSECT (MySQL 8.0.31+)
-- ----------------------------------------------------------------------------

-- Ejemplo 5.5: INTERSECT
-- Nombres que son tanto de actores como de clientes
SELECT first_name
FROM actor
INTERSECT
SELECT first_name
FROM customer;

-- Simulando INTERSECT en versiones anteriores usando INNER JOIN
SELECT DISTINCT a.first_name
FROM actor a
         INNER JOIN customer c ON a.first_name = c.first_name;

-- Simulando INTERSECT usando IN
SELECT DISTINCT first_name
FROM actor
WHERE first_name IN (SELECT first_name FROM customer);

-- ----------------------------------------------------------------------------
-- 5.4 EXCEPT (MySQL 8.0.31+)
-- ----------------------------------------------------------------------------

-- Ejemplo 5.6: EXCEPT
-- Nombres de actores que NO son nombres de clientes
SELECT first_name
FROM actor
EXCEPT
SELECT first_name
FROM customer;

-- Simulando EXCEPT usando LEFT JOIN + IS NULL
SELECT DISTINCT a.first_name
FROM actor a
         LEFT JOIN customer c ON a.first_name = c.first_name
WHERE c.first_name IS NULL;

-- Simulando EXCEPT usando NOT IN
SELECT DISTINCT first_name
FROM actor
WHERE first_name NOT IN (SELECT first_name FROM customer);

-- Simulando EXCEPT usando NOT EXISTS
SELECT DISTINCT first_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1 FROM customer c WHERE c.first_name = a.first_name
);

-- ----------------------------------------------------------------------------
-- 5.5 Ordenación con Operaciones de Conjuntos
-- ----------------------------------------------------------------------------

-- ORDER BY va AL FINAL de toda la operación
SELECT first_name, last_name, 'Actor' AS tipo
FROM actor

UNION

SELECT first_name, last_name, 'Cliente' AS tipo
FROM customer

ORDER BY last_name, first_name;

-- ----------------------------------------------------------------------------
-- 5.6 Ejercicios Módulo 5
-- ----------------------------------------------------------------------------

-- E5.1: Lista todos los emails únicos (clientes y staff combinados)
SELECT email, 'Cliente' AS tipo FROM customer
UNION
SELECT email, 'Staff' AS tipo FROM staff
ORDER BY email;

-- E5.2: Encuentra apellidos que existen tanto en actores como en clientes
SELECT DISTINCT a.last_name
FROM actor a
         INNER JOIN customer c ON a.last_name = c.last_name;

-- E5.3: Encuentra apellidos de clientes que NO son apellidos de ningún actor
SELECT DISTINCT c.last_name
FROM customer c
         LEFT JOIN actor a ON c.last_name = a.last_name
WHERE a.last_name IS NULL;

-- E5.4: Crea una lista combinada de IDs con su tipo limitada a IDs menores de 10
SELECT film_id AS id, 'Film' AS tipo FROM film WHERE film_id < 10
UNION
SELECT actor_id AS id, 'Actor' AS tipo FROM actor WHERE actor_id < 10
UNION
SELECT customer_id AS id, 'Customer' AS tipo FROM customer WHERE customer_id < 10
ORDER BY tipo, id;

-- E5.5: ¿Cuántos nombres únicos hay combinando actores y clientes?
SELECT COUNT(*) AS nombres_unicos FROM (
                                           SELECT first_name FROM actor
                                           UNION
                                           SELECT first_name FROM customer
                                       ) AS nombres_combinados;


-- ============================================================================
-- MÓDULO 6: INNER JOIN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 6.2 INNER JOIN Básico
-- ----------------------------------------------------------------------------

-- Ejemplo 6.1: JOIN de dos tablas
-- Películas con su idioma
SELECT
    f.title,
    f.release_year,
    l.name AS idioma
FROM film f
         INNER JOIN language l ON f.language_id = l.language_id;

-- ----------------------------------------------------------------------------
-- 6.3 JOIN de Múltiples Tablas
-- ----------------------------------------------------------------------------

-- Ejemplo 6.3: Tres tablas
-- Actor -> Film_Actor -> Film
-- ¿En qué películas actuó cada actor?
SELECT
    a.first_name,
    a.last_name,
    f.title
FROM actor a
         INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
         INNER JOIN film f ON fa.film_id = f.film_id
ORDER BY a.last_name, a.first_name, f.title
    LIMIT 20;

-- Ejemplo 6.4: Cuatro tablas
-- Customer -> Rental -> Inventory -> Film
-- ¿Qué películas alquiló cada cliente?
SELECT
    c.first_name,
    c.last_name,
    f.title,
    r.rental_date
FROM customer c
         INNER JOIN rental r ON c.customer_id = r.customer_id
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
         INNER JOIN film f ON i.film_id = f.film_id
ORDER BY c.last_name, r.rental_date DESC
    LIMIT 20;

-- Ejemplo 6.5: Cinco tablas con categoría
SELECT
    f.title,
    c.name AS categoria,
    a.first_name,
    a.last_name
FROM film f
         INNER JOIN film_category fc ON f.film_id = fc.film_id
         INNER JOIN category c ON fc.category_id = c.category_id
         INNER JOIN film_actor fa ON f.film_id = fa.film_id
         INNER JOIN actor a ON fa.actor_id = a.actor_id
WHERE c.name = 'Action'
ORDER BY f.title, a.last_name
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 6.4 Self JOIN (Unirse consigo mismo)
-- ----------------------------------------------------------------------------

-- Ejemplo 6.6: Encontrar duplicados
-- Actores con el mismo apellido
SELECT
    a1.first_name AS nombre1,
    a1.last_name AS apellido,
    a2.first_name AS nombre2
FROM actor a1
         INNER JOIN actor a2
                    ON a1.last_name = a2.last_name
                        AND a1.actor_id < a2.actor_id;

-- ----------------------------------------------------------------------------
-- 6.5 JOIN con Condiciones Adicionales
-- ----------------------------------------------------------------------------

-- Ejemplo 6.8: Filtros en el JOIN
-- Alquileres con pagos mayores a 5 dólares
SELECT
    c.first_name,
    c.last_name,
    r.rental_date,
    p.amount
FROM customer c
         INNER JOIN rental r ON c.customer_id = r.customer_id
         INNER JOIN payment p ON r.rental_id = p.rental_id
WHERE p.amount > 5
ORDER BY p.amount DESC
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 6.6 Sintaxis Alternativa (Implícita - NO recomendada)
-- ----------------------------------------------------------------------------

-- Sintaxis antigua (evitar)
SELECT
    f.title,
    l.name AS idioma
FROM film f, language l
WHERE f.language_id = l.language_id
    LIMIT 10;

-- Preferir sintaxis explícita
SELECT
    f.title,
    l.name AS idioma
FROM film f
         INNER JOIN language l ON f.language_id = l.language_id
    LIMIT 10;

-- ----------------------------------------------------------------------------
-- 6.7 Ejercicios Módulo 6
-- ----------------------------------------------------------------------------

-- E6.1: Lista todas las películas con el nombre de su categoría
SELECT
    f.title,
    c.name AS categoria
FROM film f
         INNER JOIN film_category fc ON f.film_id = fc.film_id
         INNER JOIN category c ON fc.category_id = c.category_id
ORDER BY f.title;

-- E6.2: Muestra cada cliente con el total de sus pagos
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_pagos
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_pagos DESC;

-- E6.3: Lista los actores que actuaron en películas de categoría 'Comedy'
SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
         INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
         INNER JOIN film_category fc ON fa.film_id = fc.film_id
         INNER JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Comedy'
ORDER BY a.last_name;

-- E6.4: Muestra cada alquiler con: cliente, película, fecha, y monto pagado
SELECT
    c.first_name,
    c.last_name,
    f.title,
    r.rental_date,
    p.amount
FROM rental r
         INNER JOIN customer c ON r.customer_id = c.customer_id
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
         INNER JOIN film f ON i.film_id = f.film_id
         INNER JOIN payment p ON r.rental_id = p.rental_id
ORDER BY r.rental_date DESC
    LIMIT 20;

-- E6.5: Encuentra pares de películas que tienen el mismo rental_rate
SELECT
    f1.title AS pelicula1,
    f2.title AS pelicula2,
    f1.rental_rate
FROM film f1
         INNER JOIN film f2
                    ON f1.rental_rate = f2.rental_rate
                        AND f1.film_id < f2.film_id
ORDER BY f1.rental_rate, f1.title
    LIMIT 20;

-- E6.6: Lista películas con sus actores, pero solo películas que duran más de 120 min
SELECT
    f.title,
    f.length,
    a.first_name,
    a.last_name
FROM film f
         INNER JOIN film_actor fa ON f.film_id = fa.film_id
         INNER JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.length > 120
ORDER BY f.title, a.last_name
    LIMIT 30;


-- ============================================================================
-- MÓDULO 7: OUTER JOINs
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 7.2 LEFT JOIN
-- ----------------------------------------------------------------------------

-- Ejemplo 7.1: LEFT JOIN básico
-- TODAS las películas, aunque no tengan actores asignados
SELECT
    f.film_id,
    f.title,
    COUNT(fa.actor_id) AS num_actores
FROM film f
         LEFT JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.film_id, f.title
ORDER BY num_actores ASC
    LIMIT 20;

-- Ejemplo 7.2: Encontrar registros SIN coincidencia
-- Películas que NO tienen ningún actor asignado
SELECT
    f.film_id,
    f.title
FROM film f
         LEFT JOIN film_actor fa ON f.film_id = fa.film_id
WHERE fa.actor_id IS NULL;

-- Ejemplo 7.3: Clientes sin alquileres
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
FROM customer c
         LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;

-- ----------------------------------------------------------------------------
-- 7.3 RIGHT JOIN
-- ----------------------------------------------------------------------------

-- Ejemplo 7.4: RIGHT JOIN básico
-- Todos los idiomas, aunque no tengan películas
SELECT
    l.name AS idioma,
    COUNT(f.film_id) AS num_peliculas
FROM film f
         RIGHT JOIN language l ON f.language_id = l.language_id
GROUP BY l.language_id, l.name;

-- Ejemplo 7.5: Equivalencia LEFT/RIGHT
-- LEFT JOIN
SELECT f.title, l.name
FROM film f
         LEFT JOIN language l ON f.language_id = l.language_id
    LIMIT 10;

-- RIGHT JOIN (tablas invertidas) - equivalente
SELECT f.title, l.name
FROM language l
         RIGHT JOIN film f ON f.language_id = l.language_id
    LIMIT 10;

-- ----------------------------------------------------------------------------
-- 7.4 FULL OUTER JOIN (No nativo en MySQL - Simulación)
-- ----------------------------------------------------------------------------

-- Simulación con UNION
SELECT
    a.first_name AS actor_nombre,
    c.first_name AS cliente_nombre
FROM actor a
         LEFT JOIN customer c ON a.first_name = c.first_name

UNION

SELECT
    a.first_name AS actor_nombre,
    c.first_name AS cliente_nombre
FROM actor a
         RIGHT JOIN customer c ON a.first_name = c.first_name
    LIMIT 30;

-- ----------------------------------------------------------------------------
-- 7.5 CROSS JOIN (Producto Cartesiano)
-- ----------------------------------------------------------------------------

-- Ejemplo 7.6: CROSS JOIN
-- Todas las combinaciones de categoría y rating
SELECT
    c.name AS categoria,
    r.rating
FROM category c
         CROSS JOIN (SELECT DISTINCT rating FROM film) r
ORDER BY c.name, r.rating;

-- ----------------------------------------------------------------------------
-- 7.7 Patrón Anti-Join
-- ----------------------------------------------------------------------------

-- Actores que no han actuado en ninguna película de categoría 'Horror'
SELECT DISTINCT
    a.actor_id,
    a.first_name,
    a.last_name
FROM actor a
         LEFT JOIN (
    SELECT DISTINCT fa.actor_id
    FROM film_actor fa
             INNER JOIN film_category fc ON fa.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE c.name = 'Horror'
) horror_actors ON a.actor_id = horror_actors.actor_id
WHERE horror_actors.actor_id IS NULL
ORDER BY a.last_name;

-- ----------------------------------------------------------------------------
-- 7.8 Ejercicios Módulo 7
-- ----------------------------------------------------------------------------

-- E7.1: Lista TODAS las categorías con el conteo de películas (incluir 0 si no tienen)
SELECT
    c.name AS categoria,
    COUNT(fc.film_id) AS num_peliculas
FROM category c
         LEFT JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
ORDER BY num_peliculas DESC;

-- E7.2: Encuentra películas que NO han sido alquiladas nunca
SELECT
    f.film_id,
    f.title
FROM film f
         LEFT JOIN inventory i ON f.film_id = i.film_id
         LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title;

-- E7.3: Lista todos los idiomas disponibles y cuántas películas hay en cada uno
SELECT
    l.name AS idioma,
    COUNT(f.film_id) AS num_peliculas
FROM language l
         LEFT JOIN film f ON l.language_id = f.language_id
GROUP BY l.language_id, l.name
ORDER BY num_peliculas DESC;

-- E7.4: Encuentra actores que NO han actuado en películas de categoría 'Documentary'
SELECT
    a.first_name,
    a.last_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor fa
             INNER JOIN film_category fc ON fa.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Documentary'
)
ORDER BY a.last_name;

-- E7.5: Muestra el inventario completo, indicando qué items están alquilados y cuáles no
SELECT
    i.inventory_id,
    f.title,
    CASE
        WHEN r.rental_id IS NOT NULL AND r.return_date IS NULL THEN 'Alquilado'
        ELSE 'Disponible'
        END AS estado
FROM inventory i
         INNER JOIN film f ON i.film_id = f.film_id
         LEFT JOIN rental r ON i.inventory_id = r.inventory_id
    AND r.return_date IS NULL
ORDER BY f.title, i.inventory_id
    LIMIT 30;

-- E7.6: Lista todas las combinaciones de store y categoría con el conteo de películas
SELECT
    s.store_id,
    c.name AS categoria,
    COUNT(DISTINCT i.film_id) AS num_peliculas
FROM store s
         CROSS JOIN category c
         LEFT JOIN inventory i ON s.store_id = i.store_id
         LEFT JOIN film_category fc ON i.film_id = fc.film_id AND fc.category_id = c.category_id
GROUP BY s.store_id, c.category_id, c.name
ORDER BY s.store_id, c.name;


-- ============================================================================
-- MÓDULO 8: SUBQUERIES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 8.2 Subqueries Escalares
-- ----------------------------------------------------------------------------

-- Ejemplo 8.1: En WHERE
-- Películas con precio superior al promedio
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate) FROM film
);

-- Ejemplo 8.2: En SELECT
-- Cada película con el promedio general para comparar
SELECT
    title,
    rental_rate,
    (SELECT AVG(rental_rate) FROM film) AS promedio_general,
    rental_rate - (SELECT AVG(rental_rate) FROM film) AS diferencia
FROM film
         LIMIT 10;

-- ----------------------------------------------------------------------------
-- 8.3 Subqueries con IN
-- ----------------------------------------------------------------------------

-- Ejemplo 8.3: IN con subquery
-- Actores que han actuado en películas de acción
SELECT first_name, last_name
FROM actor
WHERE actor_id IN (
    SELECT DISTINCT fa.actor_id
    FROM film_actor fa
             INNER JOIN film_category fc ON fa.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE c.name = 'Action'
);

-- Ejemplo 8.4: NOT IN
-- Clientes que NO han alquilado nada
SELECT first_name, last_name
FROM customer
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM rental
);

-- ----------------------------------------------------------------------------
-- 8.4 Subqueries Correlacionadas
-- ----------------------------------------------------------------------------

-- Ejemplo 8.5: EXISTS
-- Actores que han actuado en al menos una película de acción
SELECT a.first_name, a.last_name
FROM actor a
WHERE EXISTS (
    SELECT 1
    FROM film_actor fa
             INNER JOIN film_category fc ON fa.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Action'
);

-- Ejemplo 8.6: NOT EXISTS
-- Películas sin ningún alquiler
SELECT f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
             INNER JOIN rental r ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);

-- Ejemplo 8.7: Subquery correlacionada en SELECT
-- Cada película con cuántos actores tiene
SELECT
    f.title,
    (SELECT COUNT(*)
     FROM film_actor fa
     WHERE fa.film_id = f.film_id) AS num_actores
FROM film f
ORDER BY num_actores DESC
    LIMIT 10;

-- ----------------------------------------------------------------------------
-- 8.5 Subqueries en FROM (Tablas Derivadas)
-- ----------------------------------------------------------------------------

-- Ejemplo 8.8: Tabla derivada básica
-- Estadísticas por categoría
SELECT
    cat_stats.categoria,
    cat_stats.num_peliculas,
    cat_stats.duracion_promedio
FROM (
         SELECT
             c.name AS categoria,
             COUNT(*) AS num_peliculas,
             AVG(f.length) AS duracion_promedio
         FROM category c
                  INNER JOIN film_category fc ON c.category_id = fc.category_id
                  INNER JOIN film f ON fc.film_id = f.film_id
         GROUP BY c.category_id, c.name
     ) AS cat_stats
WHERE cat_stats.num_peliculas > 60
ORDER BY cat_stats.duracion_promedio DESC;

-- Ejemplo 8.9: Ranking con tabla derivada
-- Top 3 actores por número de películas
SELECT
    ranking.nombre_completo,
    ranking.num_peliculas
FROM (
         SELECT
             CONCAT(a.first_name, ' ', a.last_name) AS nombre_completo,
             COUNT(*) AS num_peliculas
         FROM actor a
                  INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
         GROUP BY a.actor_id
         ORDER BY num_peliculas DESC
             LIMIT 3
     ) AS ranking;

-- ----------------------------------------------------------------------------
-- 8.6 Subqueries con Operadores de Comparación
-- ----------------------------------------------------------------------------

-- Ejemplo 8.10: ALL y ANY
-- Películas más caras que TODAS las de categoría 'Documentary'
SELECT title, rental_rate
FROM film
WHERE rental_rate > ALL (
    SELECT f.rental_rate
    FROM film f
             INNER JOIN film_category fc ON f.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE c.name = 'Documentary'
);

-- Películas más caras que ALGUNA de categoría 'Documentary'
SELECT title, rental_rate
FROM film
WHERE rental_rate > ANY (
    SELECT f.rental_rate
    FROM film f
             INNER JOIN film_category fc ON f.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE c.name = 'Documentary'
)
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 8.7 Ejercicios Módulo 8
-- ----------------------------------------------------------------------------

-- E8.1: Películas con duración superior al promedio
SELECT title, length
FROM film
WHERE length > (SELECT AVG(length) FROM film)
ORDER BY length DESC;

-- E8.2: Clientes que han gastado más que el promedio
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_gastado
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.amount) > (
    SELECT AVG(total) FROM (
                               SELECT SUM(amount) AS total
                               FROM payment
                               GROUP BY customer_id
                           ) AS promedios
)
ORDER BY total_gastado DESC;

-- E8.3: Actores que NO han actuado en comedias (usando NOT EXISTS)
SELECT a.first_name, a.last_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor fa
             INNER JOIN film_category fc ON fa.film_id = fc.film_id
             INNER JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Comedy'
)
ORDER BY a.last_name;

-- E8.4: Cada categoría con la película más larga de esa categoría
SELECT
    c.name AS categoria,
    f.title,
    f.length
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
         INNER JOIN film f ON fc.film_id = f.film_id
WHERE f.length = (
    SELECT MAX(f2.length)
    FROM film f2
             INNER JOIN film_category fc2 ON f2.film_id = fc2.film_id
    WHERE fc2.category_id = c.category_id
)
ORDER BY c.name;

-- E8.5: Clientes cuyo gasto total es mayor que el de cualquier cliente de la tienda 1
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_gastado
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.amount) > ALL (
    SELECT SUM(p2.amount)
    FROM payment p2
             INNER JOIN customer c2 ON p2.customer_id = c2.customer_id
    WHERE c2.store_id = 1
    GROUP BY c2.customer_id
)
ORDER BY total_gastado DESC;


-- ============================================================================
-- MÓDULO 9: FUNCIONES DE AGREGACIÓN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 9.2 COUNT
-- ----------------------------------------------------------------------------

-- Ejemplo 9.1: Variantes de COUNT
-- COUNT(*): Cuenta TODAS las filas
SELECT COUNT(*) AS total_peliculas FROM film;

-- COUNT(columna): Cuenta valores NO NULOS
SELECT COUNT(return_date) AS devueltos FROM rental;

-- COUNT(DISTINCT columna): Cuenta valores únicos
SELECT COUNT(DISTINCT rating) AS ratings_diferentes FROM film;

-- Comparación
SELECT
    COUNT(*) AS total_alquileres,
    COUNT(return_date) AS devueltos,
    COUNT(*) - COUNT(return_date) AS no_devueltos
FROM rental;

-- ----------------------------------------------------------------------------
-- 9.3 SUM y AVG
-- ----------------------------------------------------------------------------

-- Ejemplo 9.2: Sumas y promedios
-- Total y promedio de pagos
SELECT
    SUM(amount) AS total_recaudado,
    AVG(amount) AS pago_promedio,
    COUNT(*) AS num_pagos
FROM payment;

-- Duración total y promedio
SELECT
    SUM(length) AS minutos_totales,
    AVG(length) AS minutos_promedio,
    SUM(length) / 60 AS horas_totales
FROM film;

-- ----------------------------------------------------------------------------
-- 9.4 MIN y MAX
-- ----------------------------------------------------------------------------

-- Ejemplo 9.3: Valores extremos
SELECT
    MIN(length) AS mas_corta,
    MAX(length) AS mas_larga,
    MIN(rental_rate) AS mas_barata,
    MAX(rental_rate) AS mas_cara,
    MIN(release_year) AS primera,
    MAX(release_year) AS ultima
FROM film;

-- Ejemplo 9.4: MIN/MAX con fechas
SELECT
    MIN(rental_date) AS primer_alquiler,
    MAX(rental_date) AS ultimo_alquiler,
    DATEDIFF(MAX(rental_date), MIN(rental_date)) AS dias_operacion
FROM rental;

-- ----------------------------------------------------------------------------
-- 9.5 GROUP_CONCAT (MySQL específico)
-- ----------------------------------------------------------------------------

-- Ejemplo 9.5: Concatenar valores
-- Lista de actores por película
SELECT
    f.title,
    GROUP_CONCAT(
            CONCAT(a.first_name, ' ', a.last_name)
                ORDER BY a.last_name
        SEPARATOR ', '
    ) AS actores
FROM film f
         INNER JOIN film_actor fa ON f.film_id = fa.film_id
         INNER JOIN actor a ON fa.actor_id = a.actor_id
GROUP BY f.film_id, f.title
    LIMIT 5;

-- ----------------------------------------------------------------------------
-- 9.6 Agregación sin GROUP BY
-- ----------------------------------------------------------------------------

-- Ejemplo 9.6: Agregación de toda la tabla
SELECT
    COUNT(*) AS total,
    COUNT(DISTINCT rating) AS ratings,
    AVG(rental_rate) AS precio_promedio,
    SUM(replacement_cost) AS valor_inventario,
    MIN(length) AS duracion_minima,
    MAX(length) AS duracion_maxima
FROM film;

-- ----------------------------------------------------------------------------
-- 9.7 Ejercicios Módulo 9
-- ----------------------------------------------------------------------------

-- E9.1: ¿Cuántos clientes hay en total?
SELECT COUNT(*) AS total_clientes FROM customer;

-- E9.2: ¿Cuál es el pago más alto registrado?
SELECT MAX(amount) AS pago_maximo FROM payment;

-- E9.3: ¿Cuántos idiomas diferentes tienen películas?
SELECT COUNT(DISTINCT language_id) AS idiomas_con_peliculas FROM film;

-- E9.4: ¿Cuál es el valor total del inventario?
SELECT SUM(replacement_cost) AS valor_total_inventario FROM film;

-- E9.5: ¿Cuántos alquileres están pendientes de devolución?
SELECT COUNT(*) AS pendientes_devolucion
FROM rental
WHERE return_date IS NULL;

-- E9.6: Lista los primeros 5 títulos con todos sus actores en una línea
SELECT
    f.title,
    GROUP_CONCAT(CONCAT(a.first_name, ' ', a.last_name) ORDER BY a.last_name SEPARATOR ', ') AS actores
FROM film f
         INNER JOIN film_actor fa ON f.film_id = fa.film_id
         INNER JOIN actor a ON fa.actor_id = a.actor_id
GROUP BY f.film_id, f.title
ORDER BY f.title
    LIMIT 5;


-- ============================================================================
-- MÓDULO 10: GROUP BY
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 10.2 GROUP BY Básico
-- ----------------------------------------------------------------------------

-- Ejemplo 10.1: Agrupación simple
-- Número de películas por rating
SELECT
    rating,
    COUNT(*) AS num_peliculas
FROM film
GROUP BY rating
ORDER BY num_peliculas DESC;

-- Ejemplo 10.2: Múltiples columnas en GROUP BY
SELECT
    rating,
    rental_duration,
    COUNT(*) AS num_peliculas,
    AVG(rental_rate) AS precio_promedio
FROM film
GROUP BY rating, rental_duration
ORDER BY rating, rental_duration;

-- ----------------------------------------------------------------------------
-- 10.3 GROUP BY con JOINs
-- ----------------------------------------------------------------------------

-- Ejemplo 10.3: Agregación con JOIN
-- Total gastado por cada cliente
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(p.payment_id) AS num_pagos,
    SUM(p.amount) AS total_gastado,
    AVG(p.amount) AS promedio_pago
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_gastado DESC
    LIMIT 10;

-- Ejemplo 10.4: Películas por categoría con estadísticas
SELECT
    c.name AS categoria,
    COUNT(f.film_id) AS num_peliculas,
    AVG(f.length) AS duracion_promedio,
    AVG(f.rental_rate) AS precio_promedio,
    SUM(f.replacement_cost) AS valor_total
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
         INNER JOIN film f ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
ORDER BY num_peliculas DESC;

-- ----------------------------------------------------------------------------
-- 10.4 GROUP BY con Expresiones
-- ----------------------------------------------------------------------------

-- Ejemplo 10.5: Agrupar por año/mes
-- Alquileres por mes
SELECT
    YEAR(rental_date) AS anio,
    MONTH(rental_date) AS mes,
    COUNT(*) AS num_alquileres
FROM rental
GROUP BY YEAR(rental_date), MONTH(rental_date)
ORDER BY anio, mes;

-- Forma alternativa
SELECT
    DATE_FORMAT(rental_date, '%Y-%m') AS periodo,
    COUNT(*) AS num_alquileres
FROM rental
GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
ORDER BY periodo;

-- Ejemplo 10.6: Agrupar por rangos
SELECT
    CASE
        WHEN length < 60 THEN 'Corto (<60 min)'
        WHEN length BETWEEN 60 AND 90 THEN 'Normal (60-90 min)'
        WHEN length BETWEEN 91 AND 120 THEN 'Largo (91-120 min)'
        ELSE 'Muy largo (>120 min)'
        END AS categoria_duracion,
    COUNT(*) AS num_peliculas,
    AVG(length) AS duracion_promedio
FROM film
GROUP BY
    CASE
        WHEN length < 60 THEN 'Corto (<60 min)'
        WHEN length BETWEEN 60 AND 90 THEN 'Normal (60-90 min)'
        WHEN length BETWEEN 91 AND 120 THEN 'Largo (91-120 min)'
        ELSE 'Muy largo (>120 min)'
        END
ORDER BY MIN(length);

-- ----------------------------------------------------------------------------
-- 10.5 GROUP BY con ROLLUP
-- ----------------------------------------------------------------------------

-- Ejemplo 10.7: Subtotales y total general
SELECT
    IFNULL(s.store_id, 'TOTAL') AS tienda,
    IFNULL(DATE_FORMAT(p.payment_date, '%Y-%m'), 'SUBTOTAL') AS mes,
    COUNT(*) AS num_pagos,
    SUM(p.amount) AS total
FROM payment p
         INNER JOIN staff st ON p.staff_id = st.staff_id
         INNER JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id, DATE_FORMAT(p.payment_date, '%Y-%m') WITH ROLLUP;

-- ----------------------------------------------------------------------------
-- 10.7 Ejercicios Módulo 10
-- ----------------------------------------------------------------------------

-- E10.1: Número de actores por cada primera letra del apellido
SELECT
    LEFT(last_name, 1) AS inicial,
    COUNT(*) AS num_actores
FROM actor
GROUP BY LEFT(last_name, 1)
ORDER BY inicial;

-- E10.2: Ingresos totales por mes
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS mes,
    SUM(amount) AS ingresos_totales
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY mes;

-- E10.3: Promedio de duración de alquiler por tienda
SELECT
    i.store_id,
    AVG(DATEDIFF(r.return_date, r.rental_date)) AS dias_promedio_alquiler
FROM rental r
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
WHERE r.return_date IS NOT NULL
GROUP BY i.store_id;

-- E10.4: Número de películas por idioma
SELECT
    l.name AS idioma,
    COUNT(f.film_id) AS num_peliculas
FROM language l
         LEFT JOIN film f ON l.language_id = f.language_id
GROUP BY l.language_id, l.name
ORDER BY num_peliculas DESC;

-- E10.5: Total recaudado por empleado
SELECT
    s.staff_id,
    s.first_name,
    s.last_name,
    SUM(p.amount) AS total_recaudado
FROM staff s
         INNER JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY total_recaudado DESC;

-- E10.6: Películas agrupadas por rango de precio
SELECT
    CASE
        WHEN rental_rate < 1 THEN 'Muy Barata (<1)'
        WHEN rental_rate BETWEEN 1 AND 2.99 THEN 'Barata (1-2.99)'
        WHEN rental_rate BETWEEN 3 AND 3.99 THEN 'Normal (3-3.99)'
        ELSE 'Cara (4+)'
        END AS rango_precio,
    COUNT(*) AS num_peliculas,
    AVG(rental_rate) AS precio_promedio
FROM film
GROUP BY
    CASE
        WHEN rental_rate < 1 THEN 'Muy Barata (<1)'
        WHEN rental_rate BETWEEN 1 AND 2.99 THEN 'Barata (1-2.99)'
        WHEN rental_rate BETWEEN 3 AND 3.99 THEN 'Normal (3-3.99)'
        ELSE 'Cara (4+)'
        END;


-- ============================================================================
-- MÓDULO 11: HAVING - FILTRADO SOBRE GRUPOS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 11.2 HAVING Básico
-- ----------------------------------------------------------------------------

-- Ejemplo 11.1: Filtrar grupos por conteo
-- Categorías con más de 60 películas
SELECT
    c.name AS categoria,
    COUNT(*) AS num_peliculas
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 60
ORDER BY num_peliculas DESC;

-- Ejemplo 11.2: Filtrar por suma
-- Clientes que han gastado más de 100 dólares
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_gastado
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.amount) > 100
ORDER BY total_gastado DESC;

-- ----------------------------------------------------------------------------
-- 11.3 WHERE + HAVING Combinados
-- ----------------------------------------------------------------------------

-- Ejemplo 11.3: Filtrado en dos niveles
-- De las películas con rating PG-13, mostrar categorías con más de 10 películas
SELECT
    c.name AS categoria,
    COUNT(*) AS num_peliculas
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
         INNER JOIN film f ON fc.film_id = f.film_id
WHERE f.rating = 'PG-13'
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 10
ORDER BY num_peliculas DESC;

-- Ejemplo 11.4: Filtros complejos
-- Meses donde se recaudó más de 4000 dólares solo considerando pagos > 2
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS mes,
    COUNT(*) AS num_pagos,
    SUM(amount) AS total_recaudado
FROM payment
WHERE amount > 2
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
HAVING SUM(amount) > 4000
ORDER BY total_recaudado DESC;

-- ----------------------------------------------------------------------------
-- 11.4 HAVING con Múltiples Condiciones
-- ----------------------------------------------------------------------------

-- Ejemplo 11.5: AND y OR en HAVING
-- Actores con entre 20 y 30 películas
SELECT
    a.first_name,
    a.last_name,
    COUNT(*) AS num_peliculas
FROM actor a
         INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) >= 20 AND COUNT(*) <= 30
ORDER BY num_peliculas DESC;

-- Ejemplo 11.6: HAVING con múltiples agregaciones
-- Clientes con más de 30 alquileres Y gasto promedio > 3
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(*) AS num_alquileres,
    AVG(p.amount) AS promedio_pago,
    SUM(p.amount) AS total_gastado
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(*) > 30
   AND AVG(p.amount) > 3
ORDER BY total_gastado DESC;

-- ----------------------------------------------------------------------------
-- 11.6 Ejercicios Módulo 11
-- ----------------------------------------------------------------------------

-- E11.1: Ratings con más de 200 películas
SELECT
    rating,
    COUNT(*) AS num_peliculas
FROM film
GROUP BY rating
HAVING COUNT(*) > 200;

-- E11.2: Actores que han actuado en más de 25 películas de acción
SELECT
    a.first_name,
    a.last_name,
    COUNT(*) AS peliculas_accion
FROM actor a
         INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
         INNER JOIN film_category fc ON fa.film_id = fc.film_id
         INNER JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action'
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) > 5  -- Nota: 25 puede no tener resultados, uso 5 para demo
ORDER BY peliculas_accion DESC;

-- E11.3: Tiendas con más de 4000 dólares de ingresos totales
SELECT
    s.store_id,
    SUM(p.amount) AS ingresos_totales
FROM store s
         INNER JOIN staff st ON s.store_id = st.store_id
         INNER JOIN payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id
HAVING SUM(p.amount) > 4000;

-- E11.4: Meses donde se devolvieron más de 1000 películas
SELECT
    DATE_FORMAT(return_date, '%Y-%m') AS mes,
    COUNT(*) AS devoluciones
FROM rental
WHERE return_date IS NOT NULL
GROUP BY DATE_FORMAT(return_date, '%Y-%m')
HAVING COUNT(*) > 1000
ORDER BY mes;

-- E11.5: Películas alquiladas más de 20 veces con duración > 120 min
SELECT
    f.title,
    f.length,
    COUNT(*) AS veces_alquilada
FROM film f
         INNER JOIN inventory i ON f.film_id = i.film_id
         INNER JOIN rental r ON i.inventory_id = r.inventory_id
WHERE f.length > 120
GROUP BY f.film_id, f.title, f.length
HAVING COUNT(*) > 20
ORDER BY veces_alquilada DESC;

-- E11.6: Categorías donde el precio promedio de alquiler es > 3 y tienen al menos 50 películas
SELECT
    c.name AS categoria,
    COUNT(*) AS num_peliculas,
    AVG(f.rental_rate) AS precio_promedio
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
         INNER JOIN film f ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
HAVING AVG(f.rental_rate) > 3 AND COUNT(*) >= 50
ORDER BY precio_promedio DESC;


-- ============================================================================
-- MÓDULO 12: CONSULTAS AVANZADAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 12.1 Subqueries en SELECT (Scalar Subqueries)
-- ----------------------------------------------------------------------------

-- Ejemplo 12.1: Comparar con el promedio
SELECT
    f.title,
    f.rental_rate,
    (SELECT AVG(rental_rate) FROM film) AS promedio,
    f.rental_rate - (SELECT AVG(rental_rate) FROM film) AS diferencia,
    CASE
        WHEN f.rental_rate > (SELECT AVG(rental_rate) FROM film) THEN 'Por encima'
        WHEN f.rental_rate < (SELECT AVG(rental_rate) FROM film) THEN 'Por debajo'
        ELSE 'En el promedio'
        END AS comparacion
FROM film f
ORDER BY diferencia DESC
    LIMIT 10;

-- Ejemplo 12.2: Conteo correlacionado
-- Cada película con su número de alquileres
SELECT
    f.title,
    f.rental_rate,
    (SELECT COUNT(*)
     FROM rental r
              INNER JOIN inventory i ON r.inventory_id = i.inventory_id
     WHERE i.film_id = f.film_id) AS veces_alquilada
FROM film f
ORDER BY veces_alquilada DESC
    LIMIT 10;

-- ----------------------------------------------------------------------------
-- 12.2 Subqueries Anidadas
-- ----------------------------------------------------------------------------

-- Ejemplo 12.3: Múltiples niveles
-- Actores de las 5 películas más alquiladas
SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
         INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
WHERE fa.film_id IN (
    SELECT film_id FROM (
                            SELECT
                                i.film_id,
                                COUNT(*) AS alquileres
                            FROM rental r
                                     INNER JOIN inventory i ON r.inventory_id = i.inventory_id
                            GROUP BY i.film_id
                            ORDER BY alquileres DESC
                                LIMIT 5
                        ) AS top_5
)
ORDER BY a.last_name;

-- ----------------------------------------------------------------------------
-- 12.3 Joins Avanzados
-- ----------------------------------------------------------------------------

-- Ejemplo 12.5: Join no equitativo
-- Alquileres devueltos tarde (más de 7 días)
SELECT
    c.first_name,
    c.last_name,
    f.title,
    r.rental_date,
    r.return_date,
    DATEDIFF(r.return_date, r.rental_date) AS dias_alquiler
FROM rental r
         INNER JOIN customer c ON r.customer_id = c.customer_id
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
         INNER JOIN film f ON i.film_id = f.film_id
WHERE r.return_date IS NOT NULL
  AND DATEDIFF(r.return_date, r.rental_date) > 7
ORDER BY dias_alquiler DESC
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 12.5 Pivoting Manual
-- ----------------------------------------------------------------------------

-- Ejemplo 12.7: Tabla cruzada
-- Películas por rating y por rango de precio
SELECT
    rating,
    SUM(CASE WHEN rental_rate < 1 THEN 1 ELSE 0 END) AS 'Muy Barata',
    SUM(CASE WHEN rental_rate BETWEEN 1 AND 2 THEN 1 ELSE 0 END) AS 'Barata',
    SUM(CASE WHEN rental_rate BETWEEN 2 AND 3 THEN 1 ELSE 0 END) AS 'Normal',
    SUM(CASE WHEN rental_rate > 3 THEN 1 ELSE 0 END) AS 'Cara',
    COUNT(*) AS Total
FROM film
GROUP BY rating
ORDER BY rating;

-- Ejemplo 12.8: Ingresos mensuales por tienda
SELECT
    s.store_id,
    SUM(CASE WHEN MONTH(p.payment_date) = 5 THEN p.amount ELSE 0 END) AS Mayo,
    SUM(CASE WHEN MONTH(p.payment_date) = 6 THEN p.amount ELSE 0 END) AS Junio,
    SUM(CASE WHEN MONTH(p.payment_date) = 7 THEN p.amount ELSE 0 END) AS Julio,
    SUM(CASE WHEN MONTH(p.payment_date) = 8 THEN p.amount ELSE 0 END) AS Agosto,
    SUM(p.amount) AS Total
FROM payment p
         INNER JOIN staff st ON p.staff_id = st.staff_id
         INNER JOIN store s ON st.store_id = s.store_id
WHERE YEAR(p.payment_date) = 2005
GROUP BY s.store_id;

-- ----------------------------------------------------------------------------
-- 12.6 Ejercicios Módulo 12
-- ----------------------------------------------------------------------------

-- E12.1: Para cada película, muestra cuántas veces se alquiló vs el promedio
SELECT
    f.title,
    COUNT(r.rental_id) AS alquileres,
    (SELECT AVG(cnt) FROM (
                              SELECT COUNT(*) AS cnt
                              FROM rental r2
                                       INNER JOIN inventory i2 ON r2.inventory_id = i2.inventory_id
                              GROUP BY i2.film_id
                          ) AS avg_table) AS promedio_alquileres
FROM film f
         LEFT JOIN inventory i ON f.film_id = i.film_id
         LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY alquileres DESC
    LIMIT 20;

-- E12.3: Crea una tabla cruzada de categorías vs ratings (conteo de películas)
SELECT
    c.name AS categoria,
    SUM(CASE WHEN f.rating = 'G' THEN 1 ELSE 0 END) AS 'G',
    SUM(CASE WHEN f.rating = 'PG' THEN 1 ELSE 0 END) AS 'PG',
    SUM(CASE WHEN f.rating = 'PG-13' THEN 1 ELSE 0 END) AS 'PG-13',
    SUM(CASE WHEN f.rating = 'R' THEN 1 ELSE 0 END) AS 'R',
    SUM(CASE WHEN f.rating = 'NC-17' THEN 1 ELSE 0 END) AS 'NC-17',
    COUNT(*) AS Total
FROM category c
         INNER JOIN film_category fc ON c.category_id = fc.category_id
         INNER JOIN film f ON fc.film_id = f.film_id
GROUP BY c.category_id, c.name
ORDER BY c.name;

-- E12.5: Para cada mes, muestra el cliente que más gastó
SELECT
    mes,
    first_name,
    last_name,
    total_gastado
FROM (
         SELECT
             DATE_FORMAT(p.payment_date, '%Y-%m') AS mes,
             c.first_name,
             c.last_name,
             SUM(p.amount) AS total_gastado,
             RANK() OVER (PARTITION BY DATE_FORMAT(p.payment_date, '%Y-%m') ORDER BY SUM(p.amount) DESC) AS ranking
         FROM payment p
                  INNER JOIN customer c ON p.customer_id = c.customer_id
         GROUP BY DATE_FORMAT(p.payment_date, '%Y-%m'), c.customer_id, c.first_name, c.last_name
     ) AS ranked
WHERE ranking = 1
ORDER BY mes;


-- ============================================================================
-- MÓDULO 13: WINDOW FUNCTIONS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 13.2 Funciones de Ranking
-- ----------------------------------------------------------------------------

-- Ejemplo 13.1: ROW_NUMBER, RANK, DENSE_RANK
SELECT
    title,
    rating,
    rental_rate,
    ROW_NUMBER() OVER (ORDER BY rental_rate DESC) AS fila,
    RANK() OVER (ORDER BY rental_rate DESC) AS ranking,
    DENSE_RANK() OVER (ORDER BY rental_rate DESC) AS ranking_denso
FROM film
         LIMIT 20;

-- Ejemplo 13.2: Ranking por grupo (PARTITION BY)
-- Top 3 películas más largas por categoría
SELECT * FROM (
                  SELECT
                      c.name AS categoria,
                      f.title,
                      f.length,
                      ROW_NUMBER() OVER (
            PARTITION BY c.category_id
            ORDER BY f.length DESC
        ) AS ranking_categoria
                  FROM film f
                           INNER JOIN film_category fc ON f.film_id = fc.film_id
                           INNER JOIN category c ON fc.category_id = c.category_id
              ) AS ranked
WHERE ranking_categoria <= 3
ORDER BY categoria, ranking_categoria;

-- ----------------------------------------------------------------------------
-- 13.3 Funciones de Agregación como Window
-- ----------------------------------------------------------------------------

-- Ejemplo 13.3: Agregaciones con OVER
-- Cada pago con el promedio y total del cliente
SELECT
    c.first_name,
    c.last_name,
    p.amount,
    p.payment_date,
    AVG(p.amount) OVER (PARTITION BY c.customer_id) AS promedio_cliente,
    SUM(p.amount) OVER (PARTITION BY c.customer_id) AS total_cliente,
    COUNT(*) OVER (PARTITION BY c.customer_id) AS num_pagos
FROM payment p
         INNER JOIN customer c ON p.customer_id = c.customer_id
    LIMIT 20;

-- Ejemplo 13.4: Running Total (Acumulado)
-- Ingresos acumulados por día
SELECT
    DATE(payment_date) AS fecha,
    SUM(amount) AS ingresos_dia,
    SUM(SUM(amount)) OVER (ORDER BY DATE(payment_date)) AS acumulado
FROM payment
GROUP BY DATE(payment_date)
ORDER BY fecha;

-- ----------------------------------------------------------------------------
-- 13.4 Funciones LAG y LEAD
-- ----------------------------------------------------------------------------

-- Ejemplo 13.5: Comparar con fila anterior/siguiente
-- Comparar pago con el anterior del mismo cliente
SELECT
    c.first_name,
    c.last_name,
    p.payment_date,
    p.amount AS pago_actual,
    LAG(p.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY p.payment_date
    ) AS pago_anterior,
    p.amount - LAG(p.amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY p.payment_date
    ) AS diferencia
FROM payment p
         INNER JOIN customer c ON p.customer_id = c.customer_id
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- 13.5 FIRST_VALUE y LAST_VALUE
-- ----------------------------------------------------------------------------

-- Ejemplo 13.6: Primer y último valor
-- Cada película comparada con la más cara de su rating
SELECT
    title,
    rating,
    rental_rate,
    FIRST_VALUE(title) OVER (
        PARTITION BY rating
        ORDER BY rental_rate DESC
    ) AS mas_cara,
    FIRST_VALUE(rental_rate) OVER (
        PARTITION BY rating
        ORDER BY rental_rate DESC
    ) AS precio_mas_caro
FROM film
ORDER BY rating, rental_rate DESC
    LIMIT 30;

-- ----------------------------------------------------------------------------
-- 13.6 NTILE
-- ----------------------------------------------------------------------------

-- Ejemplo 13.7: Dividir en grupos
-- Dividir películas en 4 cuartiles por duración
SELECT
    title,
    length,
    NTILE(4) OVER (ORDER BY length) AS cuartil,
    CASE NTILE(4) OVER (ORDER BY length)
    WHEN 1 THEN 'Cortas'
        WHEN 2 THEN 'Medio-cortas'
        WHEN 3 THEN 'Medio-largas'
        WHEN 4 THEN 'Largas'
END AS categoria
FROM film
ORDER BY length
LIMIT 30;

-- ----------------------------------------------------------------------------
-- 13.7 Frame Clause
-- ----------------------------------------------------------------------------

-- Ejemplo 13.8: Media móvil
-- Media móvil de 3 días de ingresos
SELECT
    DATE(payment_date) AS fecha,
    SUM(amount) AS ingresos_dia,
    AVG(SUM(amount)) OVER (
    ORDER BY DATE(payment_date)
    ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
    ) AS media_movil_3dias
FROM payment
GROUP BY DATE(payment_date)
ORDER BY fecha;

-- ----------------------------------------------------------------------------
-- 13.8 Ejercicios Módulo 13
-- ----------------------------------------------------------------------------

-- E13.1: Ranking de clientes por gasto total
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_gastado,
    RANK() OVER (ORDER BY SUM(p.amount) DESC) AS ranking
FROM customer c
         INNER JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY ranking
    LIMIT 20;

-- E13.2: Para cada alquiler, mostrar el tiempo desde el alquiler anterior del cliente
SELECT
    c.first_name,
    c.last_name,
    r.rental_date,
    LAG(r.rental_date) OVER (
        PARTITION BY c.customer_id
        ORDER BY r.rental_date
    ) AS alquiler_anterior,
    DATEDIFF(r.rental_date, LAG(r.rental_date) OVER (
        PARTITION BY c.customer_id
        ORDER BY r.rental_date
    )) AS dias_entre_alquileres
FROM rental r
         INNER JOIN customer c ON r.customer_id = c.customer_id
ORDER BY c.customer_id, r.rental_date
    LIMIT 30;

-- E13.3: Ingresos acumulados por mes
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS mes,
    SUM(amount) AS ingresos_mes,
    SUM(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')) AS acumulado
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY mes;

-- E13.4: Top 2 películas más alquiladas por categoría
SELECT * FROM (
                  SELECT
                      c.name AS categoria,
                      f.title,
                      COUNT(r.rental_id) AS veces_alquilada,
                      ROW_NUMBER() OVER (
            PARTITION BY c.category_id
            ORDER BY COUNT(r.rental_id) DESC
        ) AS ranking
                  FROM film f
                           INNER JOIN film_category fc ON f.film_id = fc.film_id
                           INNER JOIN category c ON fc.category_id = c.category_id
                           INNER JOIN inventory i ON f.film_id = i.film_id
                           INNER JOIN rental r ON i.inventory_id = r.inventory_id
                  GROUP BY c.category_id, c.name, f.film_id, f.title
              ) AS ranked
WHERE ranking <= 2
ORDER BY categoria, ranking;

-- E13.5: Porcentaje que representa cada pago del total del cliente
SELECT
    c.first_name,
    c.last_name,
    p.amount,
    SUM(p.amount) OVER (PARTITION BY c.customer_id) AS total_cliente,
    ROUND(p.amount * 100.0 / SUM(p.amount) OVER (PARTITION BY c.customer_id), 2) AS porcentaje
FROM payment p
         INNER JOIN customer c ON p.customer_id = c.customer_id
ORDER BY c.customer_id, p.amount DESC
    LIMIT 30;

-- E13.6: Media móvil de 7 días de alquileres
SELECT
    DATE(rental_date) AS fecha,
    COUNT(*) AS alquileres_dia,
    ROUND(AVG(COUNT(*)) OVER (
    ORDER BY DATE(rental_date)
    ROWS BETWEEN 3 PRECEDING AND 3 FOLLOWING
    ), 2) AS media_movil_7dias
FROM rental
GROUP BY DATE(rental_date)
ORDER BY fecha;


-- ============================================================================
-- MÓDULO 14: CTEs Y CONSULTAS RECURSIVAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 14.1 Common Table Expressions (CTEs)
-- ----------------------------------------------------------------------------

-- Ejemplo 14.1: CTE básica
-- Top clientes por gasto
WITH cliente_gastos AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(p.amount) AS total_gastado
    FROM customer c
             INNER JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT
    first_name,
    last_name,
    total_gastado,
    RANK() OVER (ORDER BY total_gastado DESC) AS ranking
FROM cliente_gastos
ORDER BY total_gastado DESC
    LIMIT 10;

-- Ejemplo 14.2: Múltiples CTEs
WITH
-- CTE 1: Estadísticas por categoría
categoria_stats AS (
    SELECT
        c.category_id,
        c.name AS categoria,
        COUNT(*) AS num_peliculas,
        AVG(f.rental_rate) AS precio_promedio
    FROM category c
             INNER JOIN film_category fc ON c.category_id = fc.category_id
             INNER JOIN film f ON fc.film_id = f.film_id
    GROUP BY c.category_id, c.name
),
-- CTE 2: Promedio general
promedio_general AS (
    SELECT AVG(rental_rate) AS promedio FROM film
)
SELECT
    cs.categoria,
    cs.num_peliculas,
    ROUND(cs.precio_promedio, 2) AS precio_promedio,
    ROUND(pg.promedio, 2) AS promedio_general,
    CASE
        WHEN cs.precio_promedio > pg.promedio THEN 'Por encima'
        ELSE 'Por debajo'
        END AS comparacion
FROM categoria_stats cs
         CROSS JOIN promedio_general pg
ORDER BY cs.precio_promedio DESC;

-- ----------------------------------------------------------------------------
-- 14.2 CTEs Recursivas
-- ----------------------------------------------------------------------------

-- Ejemplo 14.3: Generar serie de números
WITH RECURSIVE numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 10
)
SELECT * FROM numeros;

-- Ejemplo 14.4: Serie de fechas
-- Todos los días de mayo 2005 con conteo de alquileres
WITH RECURSIVE fechas AS (
    SELECT DATE('2005-05-01') AS fecha
UNION ALL
SELECT DATE_ADD(fecha, INTERVAL 1 DAY)
FROM fechas
WHERE fecha < '2005-05-31'
    )
SELECT
    f.fecha,
    DAYNAME(f.fecha) AS dia,
    COALESCE(COUNT(r.rental_id), 0) AS alquileres
FROM fechas f
         LEFT JOIN rental r ON DATE(r.rental_date) = f.fecha
GROUP BY f.fecha
ORDER BY f.fecha;

-- ----------------------------------------------------------------------------
-- 14.3 Ejercicios Módulo 14
-- ----------------------------------------------------------------------------

-- E14.1: Usa una CTE para encontrar películas con alquileres por encima del promedio
WITH alquileres_por_pelicula AS (
    SELECT
        f.film_id,
        f.title,
        COUNT(r.rental_id) AS num_alquileres
    FROM film f
             LEFT JOIN inventory i ON f.film_id = i.film_id
             LEFT JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, f.title
),
     promedio_alquileres AS (
         SELECT AVG(num_alquileres) AS promedio
         FROM alquileres_por_pelicula
     )
SELECT
    ap.title,
    ap.num_alquileres,
    ROUND(pa.promedio, 2) AS promedio
FROM alquileres_por_pelicula ap
         CROSS JOIN promedio_alquileres pa
WHERE ap.num_alquileres > pa.promedio
ORDER BY ap.num_alquileres DESC;

-- E14.2: Crea una CTE con el resumen de ventas por tienda
WITH ventas_tienda AS (
    SELECT
        s.store_id,
        COUNT(DISTINCT p.customer_id) AS num_clientes,
        COUNT(p.payment_id) AS num_transacciones,
        SUM(p.amount) AS total_ventas,
        AVG(p.amount) AS ticket_promedio
    FROM store s
             INNER JOIN staff st ON s.store_id = st.store_id
             INNER JOIN payment p ON st.staff_id = p.staff_id
    GROUP BY s.store_id
)
SELECT
    store_id,
    num_clientes,
    num_transacciones,
    ROUND(total_ventas, 2) AS total_ventas,
    ROUND(ticket_promedio, 2) AS ticket_promedio
FROM ventas_tienda;

-- E14.4: Usando CTEs, encuentra el cliente #1 de cada tienda
WITH cliente_ventas_tienda AS (
    SELECT
        c.store_id,
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(p.amount) AS total_gastado,
        ROW_NUMBER() OVER (PARTITION BY c.store_id ORDER BY SUM(p.amount) DESC) AS ranking
    FROM customer c
             INNER JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.store_id, c.customer_id, c.first_name, c.last_name
)
SELECT
    store_id,
    customer_id,
    first_name,
    last_name,
    total_gastado
FROM cliente_ventas_tienda
WHERE ranking = 1;


-- ============================================================================
-- MÓDULO 15: OPTIMIZACIÓN Y EXPLAIN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 15.1 EXPLAIN Básico
-- ----------------------------------------------------------------------------

-- Ver plan de ejecución
EXPLAIN SELECT * FROM film WHERE rating = 'PG-13';

-- Comparar con columna indexada
EXPLAIN SELECT * FROM film WHERE film_id = 100;

-- ----------------------------------------------------------------------------
-- 15.2 EXPLAIN ANALYZE (MySQL 8.0.18+)
-- ----------------------------------------------------------------------------

EXPLAIN ANALYZE
SELECT c.first_name, c.last_name, COUNT(*)
FROM customer c
         INNER JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id;

-- ----------------------------------------------------------------------------
-- 15.3 Identificar Problemas
-- ----------------------------------------------------------------------------

-- Ejemplo 15.1: Consulta sin índice (full scan)
EXPLAIN SELECT * FROM film WHERE description LIKE '%Drama%';

-- Ejemplo 15.2: JOINs y sus costos
EXPLAIN
SELECT
    c.first_name,
    c.last_name,
    COUNT(*) AS alquileres
FROM customer c
         INNER JOIN rental r ON c.customer_id = r.customer_id
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
         INNER JOIN film f ON i.film_id = f.film_id
WHERE f.rating = 'PG-13'
GROUP BY c.customer_id;

-- ----------------------------------------------------------------------------
-- 15.4 Técnicas de Optimización
-- ----------------------------------------------------------------------------

-- 1. Evitar SELECT *
-- ❌ Malo
SELECT * FROM film WHERE rating = 'PG-13';

-- ✅ Mejor
SELECT film_id, title, rental_rate FROM film WHERE rating = 'PG-13';

-- 2. Usar índices efectivamente
-- ❌ El índice no se usa con función
EXPLAIN SELECT * FROM film WHERE YEAR(last_update) = 2006;

-- ✅ Mejor
EXPLAIN SELECT * FROM film
        WHERE last_update >= '2006-01-01'
          AND last_update < '2007-01-01';

-- 3. Limitar resultados
SELECT * FROM rental ORDER BY rental_date DESC LIMIT 10;

-- 4. EXISTS vs IN
-- IN:
SELECT * FROM film
WHERE film_id IN (SELECT film_id FROM inventory);

-- EXISTS:
SELECT * FROM film f
WHERE EXISTS (SELECT 1 FROM inventory i WHERE i.film_id = f.film_id);

-- 5. Evitar OR, usar IN
-- ❌ OR puede prevenir uso de índices
SELECT * FROM film WHERE rating = 'G' OR rating = 'PG';

-- ✅ IN usa índices mejor
SELECT * FROM film WHERE rating IN ('G', 'PG');

-- ----------------------------------------------------------------------------
-- 15.5 Ver índices existentes
-- ----------------------------------------------------------------------------

SHOW INDEX FROM film;
SHOW INDEX FROM rental;
SHOW INDEX FROM customer;

-- ----------------------------------------------------------------------------
-- 15.6 Ejercicios Módulo 15
-- ----------------------------------------------------------------------------

-- E15.1: Compara estas dos consultas con EXPLAIN
EXPLAIN SELECT * FROM film WHERE title LIKE 'A%';
EXPLAIN SELECT * FROM film WHERE film_id < 100;

-- E15.2: Reescribir para mejor rendimiento
-- ❌ Versión con función en columna
SELECT * FROM rental WHERE MONTH(rental_date) = 5;

-- ✅ Versión optimizada
SELECT * FROM rental
WHERE rental_date >= '2005-05-01'
  AND rental_date < '2005-06-01';

-- E15.4: Identificar problema y optimizar
-- ❌ LOWER() impide uso de índice
EXPLAIN SELECT * FROM film f
                          INNER JOIN inventory i ON f.film_id = i.film_id
                          INNER JOIN rental r ON i.inventory_id = r.inventory_id
        WHERE LOWER(f.title) = 'academy dinosaur';

-- ✅ Comparación directa (MySQL es case-insensitive por defecto)
EXPLAIN SELECT * FROM film f
                          INNER JOIN inventory i ON f.film_id = i.film_id
                          INNER JOIN rental r ON i.inventory_id = r.inventory_id
        WHERE f.title = 'ACADEMY DINOSAUR';

-- E15.5: Versión optimizada con JOINs explícitos
-- ❌ Sintaxis implícita (vieja)
SELECT DISTINCT c.first_name, c.last_name
FROM customer c, rental r, inventory i, film f
WHERE c.customer_id = r.customer_id
  AND r.inventory_id = i.inventory_id
  AND i.film_id = f.film_id
  AND f.rating = 'R';

-- ✅ Sintaxis explícita (moderna)
SELECT DISTINCT c.first_name, c.last_name
FROM customer c
         INNER JOIN rental r ON c.customer_id = r.customer_id
         INNER JOIN inventory i ON r.inventory_id = i.inventory_id
         INNER JOIN film f ON i.film_id = f.film_id
WHERE f.rating = 'R';


-- ============================================================================
-- BONUS: CONSULTAS DE EJEMPLO COMPLEJAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Análisis completo de rendimiento de tienda
-- ----------------------------------------------------------------------------
WITH
    metricas_tienda AS (
        SELECT
            s.store_id,
            COUNT(DISTINCT c.customer_id) AS total_clientes,
            COUNT(DISTINCT r.rental_id) AS total_alquileres,
            SUM(p.amount) AS ingresos_totales
        FROM store s
                 LEFT JOIN customer c ON s.store_id = c.store_id
                 LEFT JOIN rental r ON c.customer_id = r.customer_id
                 LEFT JOIN payment p ON r.rental_id = p.rental_id
        GROUP BY s.store_id
    ),
    metricas_mensuales AS (
        SELECT
            c.store_id,
            DATE_FORMAT(p.payment_date, '%Y-%m') AS mes,
            SUM(p.amount) AS ingresos_mes
        FROM payment p
                 INNER JOIN customer c ON p.customer_id = c.customer_id
        GROUP BY c.store_id, DATE_FORMAT(p.payment_date, '%Y-%m')
    )
SELECT
    mt.store_id,
    mt.total_clientes,
    mt.total_alquileres,
    ROUND(mt.ingresos_totales, 2) AS ingresos_totales,
    ROUND(mt.ingresos_totales / mt.total_clientes, 2) AS ingreso_por_cliente,
    ROUND(mt.ingresos_totales / mt.total_alquileres, 2) AS ingreso_por_alquiler
FROM metricas_tienda mt
ORDER BY mt.store_id;

-- ----------------------------------------------------------------------------
-- Dashboard de películas más populares
-- ----------------------------------------------------------------------------
SELECT
    f.title,
    c.name AS categoria,
    f.rating,
    f.rental_rate,
    COUNT(r.rental_id) AS veces_alquilada,
    SUM(p.amount) AS ingresos_generados,
    ROUND(SUM(p.amount) / COUNT(r.rental_id), 2) AS ingreso_por_alquiler,
    RANK() OVER (ORDER BY COUNT(r.rental_id) DESC) AS ranking_popularidad,
    RANK() OVER (ORDER BY SUM(p.amount) DESC) AS ranking_ingresos
FROM film f
         INNER JOIN film_category fc ON f.film_id = fc.film_id
         INNER JOIN category c ON fc.category_id = c.category_id
         INNER JOIN inventory i ON f.film_id = i.film_id
         INNER JOIN rental r ON i.inventory_id = r.inventory_id
         INNER JOIN payment p ON r.rental_id = p.rental_id
GROUP BY f.film_id, f.title, c.name, f.rating, f.rental_rate
ORDER BY veces_alquilada DESC
    LIMIT 20;

-- ----------------------------------------------------------------------------
-- Análisis de comportamiento de clientes
-- ----------------------------------------------------------------------------
WITH cliente_metricas AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        c.store_id,
        COUNT(r.rental_id) AS total_alquileres,
        SUM(p.amount) AS total_gastado,
        AVG(p.amount) AS ticket_promedio,
        MIN(r.rental_date) AS primer_alquiler,
        MAX(r.rental_date) AS ultimo_alquiler,
        DATEDIFF(MAX(r.rental_date), MIN(r.rental_date)) AS dias_como_cliente
    FROM customer c
             LEFT JOIN rental r ON c.customer_id = r.customer_id
             LEFT JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.store_id
)
SELECT
    *,
    CASE
        WHEN total_gastado > 150 THEN 'Premium'
        WHEN total_gastado > 100 THEN 'Regular'
        WHEN total_gastado > 50 THEN 'Ocasional'
        ELSE 'Nuevo'
        END AS segmento_cliente,
    NTILE(4) OVER (ORDER BY total_gastado DESC) AS cuartil_gasto
FROM cliente_metricas
ORDER BY total_gastado DESC
    LIMIT 30;


-- ============================================================================
-- FIN DEL CURSO
-- ============================================================================
-- ¡Felicidades por completar SQL Mastery con Sakila!
-- Practica estas consultas regularmente para dominar SQL.
-- ============================================================================