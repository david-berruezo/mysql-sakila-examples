# 🎓 SQL Mastery con Sakila - De Principiante a Experto

## Índice del Curso

1. [Módulo 1: Fundamentos y SELECT Básico](#módulo-1-fundamentos-y-select-básico)
2. [Módulo 2: Filtrado con WHERE](#módulo-2-filtrado-con-where)
3. [Módulo 3: Ordenación y Limitación](#módulo-3-ordenación-y-limitación)
4. [Módulo 4: Funciones Escalares](#módulo-4-funciones-escalares)
5. [Módulo 5: Teoría de Conjuntos (UNION, INTERSECT, EXCEPT)](#módulo-5-teoría-de-conjuntos)
6. [Módulo 6: INNER JOIN](#módulo-6-inner-join)
7. [Módulo 7: OUTER JOINs](#módulo-7-outer-joins)
8. [Módulo 8: Subqueries](#módulo-8-subqueries)
9. [Módulo 9: Funciones de Agregación](#módulo-9-funciones-de-agregación)
10. [Módulo 10: GROUP BY](#módulo-10-group-by)
11. [Módulo 11: HAVING - Filtrado sobre Grupos](#módulo-11-having)
12. [Módulo 12: Consultas Avanzadas](#módulo-12-consultas-avanzadas)
13. [Módulo 13: Window Functions](#módulo-13-window-functions)
14. [Módulo 14: CTEs y Consultas Recursivas](#módulo-14-ctes)
15. [Módulo 15: Optimización y EXPLAIN](#módulo-15-optimización)

---

## 📊 Estructura de Sakila

Antes de empezar, conoce las tablas principales:

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   actor     │     │    film     │     │  category   │
│─────────────│     │─────────────│     │─────────────│
│ actor_id    │◄───┐│ film_id     │◄───┐│ category_id │
│ first_name  │    ││ title       │    ││ name        │
│ last_name   │    ││ description │    │└─────────────┘
└─────────────┘    ││ release_year│    │       ▲
       ▲           ││ rental_rate │    │       │
       │           │└─────────────┘    │       │
       │           │       ▲           │       │
┌──────┴──────┐    │       │     ┌─────┴───────┴─┐
│ film_actor  │────┘       │     │ film_category │
│─────────────│            │     │───────────────│
│ actor_id    │            │     │ film_id       │
│ film_id     │────────────┘     │ category_id   │
└─────────────┘                  └───────────────┘

┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  customer   │     │   rental    │     │  inventory  │
│─────────────│     │─────────────│     │─────────────│
│ customer_id │◄────│ customer_id │     │inventory_id │◄┐
│ store_id    │     │ inventory_id│────►│ film_id     │ │
│ first_name  │     │ rental_date │     │ store_id    │ │
│ last_name   │     │ return_date │     └─────────────┘ │
│ email       │     │ staff_id    │                     │
│ address_id  │     └─────────────┘                     │
└─────────────┘            │                            │
                           ▼                            │
                    ┌─────────────┐                     │
                    │   payment   │                     │
                    │─────────────│                     │
                    │ payment_id  │                     │
                    │ customer_id │                     │
                    │ staff_id    │                     │
                    │ rental_id   │─────────────────────┘
                    │ amount      │
                    │ payment_date│
                    └─────────────┘
```

---

# Módulo 1: Fundamentos y SELECT Básico

## 1.1 Conceptos Teóricos

### ¿Qué es una Relación (Tabla)?
Una **relación** es una estructura bidimensional compuesta por:
- **Tuplas (filas)**: Cada fila representa una entidad única
- **Atributos (columnas)**: Propiedades de cada entidad
- **Dominio**: Conjunto de valores válidos para cada atributo

### Propiedades de una Relación
1. Cada celda contiene un único valor (atomicidad)
2. Cada columna tiene un nombre único
3. Los valores de una columna son del mismo dominio
4. El orden de las filas no importa
5. El orden de las columnas no importa
6. No hay filas duplicadas

### Claves
- **Clave Primaria (PK)**: Identificador único de cada fila
- **Clave Foránea (FK)**: Referencia a la PK de otra tabla
- **Clave Candidata**: Cualquier columna que podría ser PK
- **Clave Compuesta**: PK formada por múltiples columnas

## 1.2 SELECT Básico

### Sintaxis Fundamental
```sql
SELECT columna1, columna2, ...
FROM tabla;
```

### Ejemplo 1.1: Seleccionar todas las columnas
```sql
-- El asterisco (*) selecciona TODAS las columnas
SELECT * 
FROM actor;
```

### Ejemplo 1.2: Seleccionar columnas específicas
```sql
-- Solo nombre y apellido de actores
SELECT first_name, last_name 
FROM actor;
```

### Ejemplo 1.3: Alias de columnas
```sql
-- Renombrar columnas en el resultado
SELECT 
    first_name AS nombre,
    last_name AS apellido
FROM actor;

-- También válido sin AS
SELECT 
    first_name nombre,
    last_name apellido
FROM actor;
```

### Ejemplo 1.4: Expresiones calculadas
```sql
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
```

### Ejemplo 1.5: Valores literales
```sql
-- Añadir columnas con valores fijos
SELECT 
    title,
    'DVD' AS formato,
    rental_rate
FROM film;
```

## 1.3 DISTINCT - Eliminando Duplicados

### Concepto
DISTINCT elimina filas duplicadas del resultado.

```sql
-- ¿Cuántos años de lanzamiento diferentes hay?
SELECT DISTINCT release_year 
FROM film;

-- Combinaciones únicas de rating y duración de alquiler
SELECT DISTINCT rating, rental_duration 
FROM film;
```

### ⚠️ Cuidado con DISTINCT
- Aplica a TODA la fila, no a una columna individual
- Puede ser costoso en rendimiento con muchos datos

## 1.4 Ejercicios Módulo 1

```sql
-- E1.1: Lista todos los títulos de películas
-- Tu solución:


-- E1.2: Muestra nombre, apellido y email de todos los clientes
-- Tu solución:


-- E1.3: Lista todas las categorías de películas (sin duplicados)
-- Tu solución:


-- E1.4: Muestra el título y el precio de alquiler con 10% de descuento
-- Tu solución:


-- E1.5: Lista todos los idiomas disponibles en la base de datos
-- Tu solución:

```

---

# Módulo 2: Filtrado con WHERE

## 2.1 Conceptos Teóricos

### Predicados
Un **predicado** es una expresión que evalúa a TRUE, FALSE o UNKNOWN (NULL).
Solo las filas donde el predicado es TRUE se incluyen en el resultado.

### Operadores de Comparación
| Operador | Significado |
|----------|-------------|
| =        | Igual a |
| <> o !=  | Diferente de |
| <        | Menor que |
| >        | Mayor que |
| <=       | Menor o igual |
| >=       | Mayor o igual |

## 2.2 Comparaciones Básicas

### Ejemplo 2.1: Igualdad
```sql
-- Películas con rating PG-13
SELECT title, rating 
FROM film 
WHERE rating = 'PG-13';

-- Actores con apellido 'DAVIS'
SELECT * 
FROM actor 
WHERE last_name = 'DAVIS';
```

### Ejemplo 2.2: Comparaciones numéricas
```sql
-- Películas que cuestan más de 2.99 para alquilar
SELECT title, rental_rate 
FROM film 
WHERE rental_rate > 2.99;

-- Películas cortas (menos de 60 minutos)
SELECT title, length 
FROM film 
WHERE length < 60;
```

## 2.3 Operadores Lógicos: AND, OR, NOT

### Ejemplo 2.3: AND (todas las condiciones deben cumplirse)
```sql
-- Películas PG-13 que cuestan más de 2.99
SELECT title, rating, rental_rate 
FROM film 
WHERE rating = 'PG-13' 
  AND rental_rate > 2.99;
```

### Ejemplo 2.4: OR (al menos una condición debe cumplirse)
```sql
-- Películas con rating G o PG
SELECT title, rating 
FROM film 
WHERE rating = 'G' 
   OR rating = 'PG';
```

### Ejemplo 2.5: NOT (negación)
```sql
-- Películas que NO son NC-17
SELECT title, rating 
FROM film 
WHERE NOT rating = 'NC-17';

-- Equivalente a:
SELECT title, rating 
FROM film 
WHERE rating <> 'NC-17';
```

### Ejemplo 2.6: Combinando operadores (precedencia)
```sql
-- ⚠️ CUIDADO con la precedencia: AND se evalúa antes que OR

-- Esto NO es lo que parece:
SELECT title, rating, rental_rate 
FROM film 
WHERE rating = 'G' 
   OR rating = 'PG' 
  AND rental_rate > 2.99;
-- Se interpreta como: G OR (PG AND rental_rate > 2.99)

-- Usa paréntesis para claridad:
SELECT title, rating, rental_rate 
FROM film 
WHERE (rating = 'G' OR rating = 'PG') 
  AND rental_rate > 2.99;
```

## 2.4 BETWEEN - Rangos

### Concepto
BETWEEN incluye los valores límite (es inclusivo).

```sql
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
```

## 2.5 IN - Lista de Valores

### Concepto
IN verifica si un valor está en una lista.

```sql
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
```

## 2.6 LIKE - Patrones de Texto

### Caracteres Comodín
| Comodín | Significado |
|---------|-------------|
| %       | Cualquier secuencia de caracteres (0 o más) |
| _       | Exactamente un carácter |

```sql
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
```

## 2.7 NULL - El Valor Desconocido

### Concepto Crítico
NULL no es un valor, es la **ausencia de valor**. No se puede comparar con = o <>.

```sql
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
```

### Ejemplo 2.7: NULL en expresiones
```sql
-- ⚠️ Cualquier operación con NULL devuelve NULL
SELECT 
    rental_id,
    return_date,
    return_date + INTERVAL 1 DAY AS dia_siguiente
FROM rental
WHERE return_date IS NULL;
-- dia_siguiente será NULL
```

## 2.8 Ejercicios Módulo 2

```sql
-- E2.1: Películas con duración mayor a 180 minutos
-- Tu solución:


-- E2.2: Clientes cuyo apellido empieza con 'S'
-- Tu solución:


-- E2.3: Películas con rating R o NC-17 y rental_rate menor a 3
-- Tu solución:


-- E2.4: Pagos entre 5 y 10 dólares
-- Tu solución:


-- E2.5: Actores cuyo nombre contiene 'ER'
-- Tu solución:


-- E2.6: Alquileres no devueltos (return_date es NULL)
-- Tu solución:


-- E2.7: Películas con descripción que contenga 'Drama' pero NO sean rating 'R'
-- Tu solución:

```

---

# Módulo 3: Ordenación y Limitación

## 3.1 ORDER BY - Ordenación

### Sintaxis
```sql
SELECT columnas
FROM tabla
WHERE condiciones
ORDER BY columna1 [ASC|DESC], columna2 [ASC|DESC], ...;
```

### Ejemplo 3.1: Ordenación simple
```sql
-- Actores ordenados por apellido (ascendente por defecto)
SELECT first_name, last_name 
FROM actor 
ORDER BY last_name;

-- Películas ordenadas por duración (descendente)
SELECT title, length 
FROM film 
ORDER BY length DESC;
```

### Ejemplo 3.2: Ordenación múltiple
```sql
-- Primero por apellido, luego por nombre
SELECT first_name, last_name 
FROM actor 
ORDER BY last_name ASC, first_name ASC;

-- Películas por rating (ascendente) y luego por rental_rate (descendente)
SELECT title, rating, rental_rate 
FROM film 
ORDER BY rating ASC, rental_rate DESC;
```

### Ejemplo 3.3: Ordenar por posición de columna
```sql
-- Ordenar por la segunda columna (no recomendado, pero válido)
SELECT title, length, rental_rate 
FROM film 
ORDER BY 2 DESC;
```

### Ejemplo 3.4: Ordenar por expresiones
```sql
-- Ordenar por nombre completo
SELECT first_name, last_name 
FROM actor 
ORDER BY CONCAT(last_name, ', ', first_name);

-- Ordenar por valor calculado
SELECT title, rental_rate, replacement_cost,
       replacement_cost / rental_rate AS ratio
FROM film 
ORDER BY replacement_cost / rental_rate DESC;
```

### Ejemplo 3.5: NULL en ordenación
```sql
-- Los NULL aparecen al final en orden ASC (MySQL)
SELECT rental_id, return_date 
FROM rental 
ORDER BY return_date ASC;

-- Los NULL aparecen primero en orden DESC
SELECT rental_id, return_date 
FROM rental 
ORDER BY return_date DESC;
```

## 3.2 LIMIT y OFFSET - Paginación

### Sintaxis MySQL
```sql
SELECT columnas
FROM tabla
ORDER BY columna
LIMIT cantidad OFFSET inicio;

-- O la sintaxis alternativa:
LIMIT inicio, cantidad;
```

### Ejemplo 3.6: Top N resultados
```sql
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
```

### Ejemplo 3.7: Paginación
```sql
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
```

## 3.3 Ejercicios Módulo 3

```sql
-- E3.1: Las 5 películas más caras de alquilar
-- Tu solución:


-- E3.2: Actores ordenados por apellido descendente, luego nombre ascendente
-- Tu solución:


-- E3.3: Los 10 pagos más altos
-- Tu solución:


-- E3.4: Películas de la "tercera página" (21-30) ordenadas por título
-- Tu solución:


-- E3.5: Las 3 películas más cortas con rating 'G'
-- Tu solución:

```

---

# Módulo 4: Funciones Escalares

## 4.1 Concepto
Las funciones escalares operan sobre valores individuales y devuelven un único valor.

## 4.2 Funciones de Texto

### Ejemplo 4.1: Manipulación básica
```sql
SELECT 
    first_name,
    last_name,
    -- Concatenar
    CONCAT(first_name, ' ', last_name) AS nombre_completo,
    -- Longitud
    LENGTH(first_name) AS longitud_nombre,
    -- Mayúsculas/Minúsculas
    UPPER(first_name) AS mayusculas,
    LOWER(last_name) AS minusculas
FROM actor
LIMIT 5;
```

### Ejemplo 4.2: Extracción y búsqueda
```sql
SELECT 
    title,
    -- Subcadena (posición empieza en 1)
    SUBSTRING(title, 1, 10) AS primeros_10,
    -- Posición de un carácter
    POSITION(' ' IN title) AS pos_espacio,
    -- Desde la izquierda/derecha
    LEFT(title, 5) AS izquierda_5,
    RIGHT(title, 5) AS derecha_5
FROM film
LIMIT 5;
```

### Ejemplo 4.3: Limpieza y reemplazo
```sql
SELECT 
    title,
    -- Eliminar espacios
    TRIM(title) AS sin_espacios,
    LTRIM(title) AS sin_espacios_izq,
    RTRIM(title) AS sin_espacios_der,
    -- Reemplazar
    REPLACE(title, ' ', '_') AS con_guiones
FROM film
LIMIT 5;
```

## 4.3 Funciones Numéricas

### Ejemplo 4.4: Redondeo
```sql
SELECT 
    title,
    rental_rate,
    -- Redondeo
    ROUND(rental_rate, 1) AS redondeado_1dec,
    ROUND(rental_rate) AS redondeado_entero,
    -- Truncar (sin redondear)
    TRUNCATE(rental_rate, 1) AS truncado,
    -- Techo y piso
    CEILING(rental_rate) AS techo,
    FLOOR(rental_rate) AS piso
FROM film
LIMIT 5;
```

### Ejemplo 4.5: Matemáticas
```sql
SELECT 
    title,
    rental_rate,
    replacement_cost,
    -- Valor absoluto
    ABS(rental_rate - 3) AS diferencia_abs,
    -- Módulo
    MOD(replacement_cost, 10) AS resto_div_10,
    -- Potencia
    POWER(rental_rate, 2) AS al_cuadrado,
    -- Raíz cuadrada
    SQRT(replacement_cost) AS raiz
FROM film
LIMIT 5;
```

## 4.4 Funciones de Fecha/Hora

### Ejemplo 4.6: Extracción de componentes
```sql
SELECT 
    rental_id,
    rental_date,
    -- Extraer partes
    YEAR(rental_date) AS anio,
    MONTH(rental_date) AS mes,
    DAY(rental_date) AS dia,
    HOUR(rental_date) AS hora,
    MINUTE(rental_date) AS minuto,
    -- Día de la semana (1=Domingo en MySQL)
    DAYOFWEEK(rental_date) AS dia_semana,
    DAYNAME(rental_date) AS nombre_dia,
    MONTHNAME(rental_date) AS nombre_mes
FROM rental
LIMIT 5;
```

### Ejemplo 4.7: Aritmética de fechas
```sql
SELECT 
    rental_id,
    rental_date,
    return_date,
    -- Diferencia en días
    DATEDIFF(return_date, rental_date) AS dias_alquiler,
    -- Añadir/restar intervalos
    DATE_ADD(rental_date, INTERVAL 7 DAY) AS una_semana_despues,
    DATE_SUB(rental_date, INTERVAL 1 MONTH) AS un_mes_antes,
    -- Formato personalizado
    DATE_FORMAT(rental_date, '%d/%m/%Y') AS fecha_esp,
    DATE_FORMAT(rental_date, '%W, %M %d, %Y') AS fecha_larga
FROM rental
WHERE return_date IS NOT NULL
LIMIT 5;
```

### Ejemplo 4.8: Fecha/hora actual
```sql
SELECT 
    NOW() AS ahora,
    CURDATE() AS fecha_actual,
    CURTIME() AS hora_actual,
    -- Días hasta hoy
    DATEDIFF(CURDATE(), rental_date) AS dias_desde_alquiler
FROM rental
LIMIT 5;
```

## 4.5 Funciones Condicionales

### Ejemplo 4.9: CASE WHEN
```sql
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
```

### Ejemplo 4.10: IF y IFNULL
```sql
SELECT 
    rental_id,
    return_date,
    -- IF(condición, valor_si_true, valor_si_false)
    IF(return_date IS NULL, 'No devuelto', 'Devuelto') AS estado,
    -- IFNULL(valor, valor_si_null)
    IFNULL(return_date, 'Pendiente') AS fecha_devolucion,
    -- COALESCE (devuelve el primer no-null)
    COALESCE(return_date, rental_date, NOW()) AS alguna_fecha
FROM rental
LIMIT 10;
```

### Ejemplo 4.11: NULLIF
```sql
-- NULLIF(a, b) devuelve NULL si a = b, sino devuelve a
-- Útil para evitar división por cero
SELECT 
    title,
    rental_rate,
    replacement_cost,
    replacement_cost / NULLIF(rental_rate, 0) AS ratio_seguro
FROM film
LIMIT 5;
```

## 4.6 Ejercicios Módulo 4

```sql
-- E4.1: Muestra el título en minúsculas y su longitud en caracteres
-- Tu solución:


-- E4.2: Calcula el precio de alquiler redondeado al euro más cercano
-- Tu solución:


-- E4.3: Muestra el nombre del día y mes de cada alquiler
-- Tu solución:


-- E4.4: Clasifica las películas por precio: 'Barata' (<2), 'Normal' (2-4), 'Cara' (>4)
-- Tu solución:


-- E4.5: Calcula cuántos días hace desde cada alquiler hasta hoy
-- Tu solución:


-- E4.6: Muestra las primeras 3 letras del título + '...' si tiene más de 20 caracteres
-- Tu solución:

```

---

# Módulo 5: Teoría de Conjuntos

## 5.1 Conceptos Teóricos

### Operaciones de Conjuntos en SQL
| Operación | Descripción |
|-----------|-------------|
| UNION | Combina resultados eliminando duplicados |
| UNION ALL | Combina resultados manteniendo duplicados |
| INTERSECT | Solo filas que están en ambos conjuntos |
| EXCEPT | Filas del primero que no están en el segundo |

### Reglas Importantes
1. Ambas consultas deben tener el **mismo número de columnas**
2. Las columnas deben tener **tipos de datos compatibles**
3. Los nombres de columna provienen de la **primera consulta**

## 5.2 UNION y UNION ALL

### Ejemplo 5.1: UNION básico
```sql
-- Todos los nombres (actores y clientes) sin duplicados
SELECT first_name, last_name, 'Actor' AS tipo
FROM actor
UNION
SELECT first_name, last_name, 'Cliente' AS tipo
FROM customer;
```

### Ejemplo 5.2: UNION ALL (mantener duplicados)
```sql
-- Todos los nombres incluyendo duplicados
SELECT first_name, last_name
FROM actor
UNION ALL
SELECT first_name, last_name
FROM customer;
```

### Ejemplo 5.3: Comparación UNION vs UNION ALL
```sql
-- ¿Cuántos registros devuelve cada uno?

-- UNION elimina duplicados
SELECT first_name FROM actor
UNION
SELECT first_name FROM customer;

-- UNION ALL mantiene todos
SELECT first_name FROM actor
UNION ALL
SELECT first_name FROM customer;
```

### Ejemplo 5.4: UNION con diferentes tablas
```sql
-- Lista combinada de películas por precio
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
```

## 5.3 INTERSECT (MySQL 8.0.31+)

### Concepto
Devuelve solo las filas que existen en AMBAS consultas.

### Ejemplo 5.5: INTERSECT
```sql
-- Nombres que son tanto de actores como de clientes
SELECT first_name
FROM actor
INTERSECT
SELECT first_name
FROM customer;
```

### Simulando INTERSECT en versiones anteriores
```sql
-- Usando INNER JOIN
SELECT DISTINCT a.first_name
FROM actor a
INNER JOIN customer c ON a.first_name = c.first_name;

-- Usando IN
SELECT DISTINCT first_name
FROM actor
WHERE first_name IN (SELECT first_name FROM customer);
```

## 5.4 EXCEPT (MySQL 8.0.31+)

### Concepto
Devuelve filas de la primera consulta que NO están en la segunda.

### Ejemplo 5.6: EXCEPT
```sql
-- Nombres de actores que NO son nombres de clientes
SELECT first_name
FROM actor
EXCEPT
SELECT first_name
FROM customer;
```

### Simulando EXCEPT en versiones anteriores
```sql
-- Usando LEFT JOIN + IS NULL
SELECT DISTINCT a.first_name
FROM actor a
LEFT JOIN customer c ON a.first_name = c.first_name
WHERE c.first_name IS NULL;

-- Usando NOT IN
SELECT DISTINCT first_name
FROM actor
WHERE first_name NOT IN (SELECT first_name FROM customer);

-- Usando NOT EXISTS
SELECT DISTINCT first_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1 FROM customer c WHERE c.first_name = a.first_name
);
```

## 5.5 Ordenación con Operaciones de Conjuntos

```sql
-- ORDER BY va AL FINAL de toda la operación
SELECT first_name, last_name, 'Actor' AS tipo
FROM actor

UNION

SELECT first_name, last_name, 'Cliente' AS tipo
FROM customer

ORDER BY last_name, first_name;  -- Aplica a todo el resultado combinado
```

## 5.6 Ejercicios Módulo 5

```sql
-- E5.1: Lista todos los emails únicos (clientes y staff combinados)
-- Tu solución:


-- E5.2: Encuentra apellidos que existen tanto en actores como en clientes
-- Tu solución:


-- E5.3: Encuentra apellidos de clientes que NO son apellidos de ningún actor
-- Tu solución:


-- E5.4: Crea una lista combinada de IDs con su tipo ('Film', 'Actor', 'Customer')
--       limitada a IDs menores de 10
-- Tu solución:


-- E5.5: ¿Cuántos nombres únicos hay combinando actores y clientes?
-- Tu solución:

```

---

# Módulo 6: INNER JOIN

## 6.1 Conceptos Teóricos

### ¿Qué es un JOIN?
Un JOIN combina filas de dos o más tablas basándose en una condición relacionada.

### Tipos de JOIN (resumen)
```
INNER JOIN: Solo filas que coinciden en ambas tablas
LEFT JOIN:  Todas las filas de la izquierda + coincidencias
RIGHT JOIN: Todas las filas de la derecha + coincidencias
FULL JOIN:  Todas las filas de ambas tablas
CROSS JOIN: Producto cartesiano (todas con todas)
```

## 6.2 INNER JOIN Básico

### Sintaxis
```sql
SELECT columnas
FROM tabla1
INNER JOIN tabla2 ON tabla1.columna = tabla2.columna;
```

### Ejemplo 6.1: JOIN de dos tablas
```sql
-- Películas con su idioma
SELECT 
    f.title,
    f.release_year,
    l.name AS idioma
FROM film f
INNER JOIN language l ON f.language_id = l.language_id;
```

### Ejemplo 6.2: Múltiples columnas en la condición
```sql
-- Expediciones con su estado más reciente
-- (ejemplo conceptual con Nacex que conoces bien)
SELECT 
    nwo.id_order,
    nwo.cod_exp,
    es.estado_desc
FROM nacex_expedition_wordpress_order nwo
INNER JOIN nacex_expedition_status es 
    ON nwo.cod_exp = es.cod_exp 
   AND nwo.expedicion = es.expedicion;
```

## 6.3 JOIN de Múltiples Tablas

### Ejemplo 6.3: Tres tablas
```sql
-- Actor -> Film_Actor -> Film
-- ¿En qué películas actuó cada actor?
SELECT 
    a.first_name,
    a.last_name,
    f.title
FROM actor a
INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
INNER JOIN film f ON fa.film_id = f.film_id
ORDER BY a.last_name, a.first_name, f.title;
```

### Ejemplo 6.4: Cuatro tablas
```sql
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
```

### Ejemplo 6.5: Cinco tablas con categoría
```sql
-- Película con su categoría, actor, y cuántas veces se alquiló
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
```

## 6.4 Self JOIN (Unirse consigo mismo)

### Ejemplo 6.6: Encontrar duplicados
```sql
-- Actores con el mismo apellido
SELECT 
    a1.first_name AS nombre1,
    a1.last_name AS apellido,
    a2.first_name AS nombre2
FROM actor a1
INNER JOIN actor a2 
    ON a1.last_name = a2.last_name 
   AND a1.actor_id < a2.actor_id;  -- Evita duplicados y auto-match
```

### Ejemplo 6.7: Jerarquías
```sql
-- Staff y su manager (si hubiera jerarquía)
-- Ejemplo conceptual:
SELECT 
    e.first_name AS empleado,
    m.first_name AS manager
FROM staff e
INNER JOIN staff m ON e.reports_to = m.staff_id;
```

## 6.5 JOIN con Condiciones Adicionales

### Ejemplo 6.8: Filtros en el JOIN
```sql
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
```

## 6.6 Sintaxis Alternativa (Implícita - NO recomendada)

```sql
-- Sintaxis antigua (evitar)
SELECT 
    f.title,
    l.name AS idioma
FROM film f, language l
WHERE f.language_id = l.language_id;

-- Preferir sintaxis explícita
SELECT 
    f.title,
    l.name AS idioma
FROM film f
INNER JOIN language l ON f.language_id = l.language_id;
```

## 6.7 Ejercicios Módulo 6

```sql
-- E6.1: Lista todas las películas con el nombre de su categoría
-- Tu solución:


-- E6.2: Muestra cada cliente con el total de sus pagos
-- Tu solución:


-- E6.3: Lista los actores que actuaron en películas de categoría 'Comedy'
-- Tu solución:


-- E6.4: Muestra cada alquiler con: cliente, película, fecha, y monto pagado
-- Tu solución:


-- E6.5: Encuentra pares de películas que tienen el mismo rental_rate
-- Tu solución:


-- E6.6: Lista películas con sus actores, pero solo películas que duran más de 120 min
-- Tu solución:

```

---

# Módulo 7: OUTER JOINs

## 7.1 Conceptos Teóricos

### Diferencia con INNER JOIN
- **INNER JOIN**: Solo filas que coinciden en AMBAS tablas
- **LEFT JOIN**: TODAS las filas de la izquierda + coincidencias
- **RIGHT JOIN**: TODAS las filas de la derecha + coincidencias
- **FULL OUTER JOIN**: TODAS las filas de ambas tablas

### Visualización
```
INNER JOIN:         LEFT JOIN:          RIGHT JOIN:
    ┌───┐               ┌───┐               ┌───┐
  ┌─┤ ∩ ├─┐           ┌─┤ ● ├─┐           ┌─┤ ● ├─┐
  │ └───┘ │           │ └───┘ │           │ └───┘ │
  │   A   │           │   A   │           │   A   │
  └───────┘           └───────┘           └───────┘
    Solo              Todo A +            B + 
  coincidencias     coincidencias B    coincidencias A
```

## 7.2 LEFT JOIN

### Ejemplo 7.1: LEFT JOIN básico
```sql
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
```

### Ejemplo 7.2: Encontrar registros SIN coincidencia
```sql
-- Películas que NO tienen ningún actor asignado
SELECT 
    f.film_id,
    f.title
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
WHERE fa.actor_id IS NULL;
```

### Ejemplo 7.3: Clientes sin alquileres
```sql
-- Clientes que nunca han alquilado nada
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;
```

## 7.3 RIGHT JOIN

### Ejemplo 7.4: RIGHT JOIN básico
```sql
-- Todos los idiomas, aunque no tengan películas
SELECT 
    l.name AS idioma,
    COUNT(f.film_id) AS num_peliculas
FROM film f
RIGHT JOIN language l ON f.language_id = l.language_id
GROUP BY l.language_id, l.name;
```

### Ejemplo 7.5: Equivalencia LEFT/RIGHT
```sql
-- Estas dos consultas son EQUIVALENTES:

-- LEFT JOIN
SELECT f.title, l.name
FROM film f
LEFT JOIN language l ON f.language_id = l.language_id;

-- RIGHT JOIN (tablas invertidas)
SELECT f.title, l.name
FROM language l
RIGHT JOIN film f ON f.language_id = l.language_id;
```

## 7.4 FULL OUTER JOIN (No nativo en MySQL)

### Simulación con UNION
```sql
-- MySQL no soporta FULL OUTER JOIN directamente
-- Simulación:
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
RIGHT JOIN customer c ON a.first_name = c.first_name;
```

## 7.5 CROSS JOIN (Producto Cartesiano)

### Concepto
Combina CADA fila de una tabla con CADA fila de otra tabla.
Si tabla A tiene 10 filas y tabla B tiene 5, el resultado tiene 50 filas.

### Ejemplo 7.6: CROSS JOIN
```sql
-- Todas las combinaciones posibles de categoría y rating
SELECT 
    c.name AS categoria,
    'G' AS rating
FROM category c

UNION ALL

SELECT 
    c.name AS categoria,
    'PG' AS rating
FROM category c;

-- O con CROSS JOIN real:
SELECT 
    c.name AS categoria,
    r.rating
FROM category c
CROSS JOIN (SELECT DISTINCT rating FROM film) r
ORDER BY c.name, r.rating;
```

## 7.6 JOIN Múltiples con LEFT

### Ejemplo 7.7: Cadena de LEFT JOINs
```sql
-- Todas las películas con su actor principal (si tiene) y categoría
SELECT 
    f.title,
    f.rating,
    c.name AS categoria,
    CONCAT(a.first_name, ' ', a.last_name) AS primer_actor
FROM film f
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
LEFT JOIN film_actor fa ON f.film_id = fa.film_id 
    AND fa.actor_id = (
        SELECT MIN(actor_id) 
        FROM film_actor 
        WHERE film_id = f.film_id
    )
LEFT JOIN actor a ON fa.actor_id = a.actor_id
LIMIT 20;
```

## 7.7 Patrón Anti-Join

### Concepto
Encontrar registros que NO existen en otra tabla usando LEFT JOIN + IS NULL.

```sql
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
```

## 7.8 Ejercicios Módulo 7

```sql
-- E7.1: Lista TODAS las categorías con el conteo de películas (incluir 0 si no tienen)
-- Tu solución:


-- E7.2: Encuentra películas que NO han sido alquiladas nunca
-- Tu solución:


-- E7.3: Lista todos los idiomas disponibles y cuántas películas hay en cada uno
-- Tu solución:


-- E7.4: Encuentra actores que NO han actuado en películas de categoría 'Documentary'
-- Tu solución:


-- E7.5: Muestra el inventario completo, indicando qué items están alquilados y cuáles no
-- Tu solución:


-- E7.6: Lista todas las combinaciones de store y categoría con el conteo de películas
-- Tu solución:

```

---

# Módulo 8: Subqueries

## 8.1 Conceptos Teóricos

### ¿Qué es una Subquery?
Una consulta anidada dentro de otra consulta. Puede aparecer en:
- SELECT (subconsulta escalar)
- FROM (tabla derivada)
- WHERE (filtrado)
- HAVING (filtrado de grupos)

### Tipos de Subqueries
| Tipo | Devuelve | Uso típico |
|------|----------|------------|
| Escalar | Un único valor | SELECT, WHERE con =, <, > |
| Fila | Una fila | WHERE con operadores de fila |
| Tabla | Múltiples filas/columnas | FROM, IN, EXISTS |
| Correlacionada | Depende de la consulta externa | Evaluación fila por fila |

## 8.2 Subqueries Escalares

### Ejemplo 8.1: En WHERE
```sql
-- Películas con precio superior al promedio
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate) FROM film
);
```

### Ejemplo 8.2: En SELECT
```sql
-- Cada película con el promedio general para comparar
SELECT 
    title,
    rental_rate,
    (SELECT AVG(rental_rate) FROM film) AS promedio_general,
    rental_rate - (SELECT AVG(rental_rate) FROM film) AS diferencia
FROM film
LIMIT 10;
```

## 8.3 Subqueries con IN

### Ejemplo 8.3: IN con subquery
```sql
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
```

### Ejemplo 8.4: NOT IN
```sql
-- Clientes que NO han alquilado nada
SELECT first_name, last_name
FROM customer
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM rental
);
```

## 8.4 Subqueries Correlacionadas

### Concepto
La subquery hace referencia a columnas de la consulta externa.
Se ejecuta una vez POR CADA fila de la consulta externa.

### Ejemplo 8.5: EXISTS
```sql
-- Actores que han actuado en al menos una película de acción
SELECT a.first_name, a.last_name
FROM actor a
WHERE EXISTS (
    SELECT 1
    FROM film_actor fa
    INNER JOIN film_category fc ON fa.film_id = fc.film_id
    INNER JOIN category c ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id  -- Correlación
      AND c.name = 'Action'
);
```

### Ejemplo 8.6: NOT EXISTS
```sql
-- Películas sin ningún alquiler
SELECT f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
    INNER JOIN rental r ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);
```

### Ejemplo 8.7: Subquery correlacionada en SELECT
```sql
-- Cada película con cuántos actores tiene
SELECT 
    f.title,
    (SELECT COUNT(*) 
     FROM film_actor fa 
     WHERE fa.film_id = f.film_id) AS num_actores
FROM film f
ORDER BY num_actores DESC
LIMIT 10;
```

## 8.5 Subqueries en FROM (Tablas Derivadas)

### Ejemplo 8.8: Tabla derivada básica
```sql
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
```

### Ejemplo 8.9: Ranking con tabla derivada
```sql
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
```

## 8.6 Subqueries con Operadores de Comparación

### Ejemplo 8.10: ALL y ANY
```sql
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
);
```

## 8.7 Ejercicios Módulo 8

```sql
-- E8.1: Películas con duración superior al promedio
-- Tu solución:


-- E8.2: Clientes que han gastado más que el promedio
-- Tu solución:


-- E8.3: Actores que NO han actuado en comedias (usando NOT EXISTS)
-- Tu solución:


-- E8.4: Cada categoría con la película más larga de esa categoría
-- Tu solución:


-- E8.5: Clientes cuyo gasto total es mayor que el gasto total de cualquier 
--       cliente de la tienda 1
-- Tu solución:


-- E8.6: Encuentra el actor que ha actuado en más películas (sin usar LIMIT)
-- Tu solución:

```

---

# Módulo 9: Funciones de Agregación

## 9.1 Conceptos Teóricos

### ¿Qué son?
Funciones que operan sobre un conjunto de filas y devuelven UN único valor.

### Funciones Principales
| Función | Descripción |
|---------|-------------|
| COUNT() | Cuenta filas |
| SUM() | Suma valores |
| AVG() | Promedio |
| MIN() | Valor mínimo |
| MAX() | Valor máximo |
| GROUP_CONCAT() | Concatena valores (MySQL) |

## 9.2 COUNT

### Ejemplo 9.1: Variantes de COUNT
```sql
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
```

## 9.3 SUM y AVG

### Ejemplo 9.2: Sumas y promedios
```sql
-- Total y promedio de pagos
SELECT 
    SUM(amount) AS total_recaudado,
    AVG(amount) AS pago_promedio,
    COUNT(*) AS num_pagos
FROM payment;

-- Duración total y promedio por categoría
SELECT 
    SUM(f.length) AS minutos_totales,
    AVG(f.length) AS minutos_promedio,
    SUM(f.length) / 60 AS horas_totales
FROM film f;
```

### ⚠️ AVG y NULL
```sql
-- AVG ignora los NULL
SELECT 
    AVG(return_date - rental_date) AS dias_promedio_alquiler
FROM rental;
-- Solo calcula el promedio de los que tienen return_date
```

## 9.4 MIN y MAX

### Ejemplo 9.3: Valores extremos
```sql
-- Extremos de películas
SELECT 
    MIN(length) AS mas_corta,
    MAX(length) AS mas_larga,
    MIN(rental_rate) AS mas_barata,
    MAX(rental_rate) AS mas_cara,
    MIN(release_year) AS primera,
    MAX(release_year) AS ultima
FROM film;
```

### Ejemplo 9.4: MIN/MAX con fechas
```sql
-- Rango de alquileres
SELECT 
    MIN(rental_date) AS primer_alquiler,
    MAX(rental_date) AS ultimo_alquiler,
    DATEDIFF(MAX(rental_date), MIN(rental_date)) AS dias_operacion
FROM rental;
```

## 9.5 GROUP_CONCAT (MySQL específico)

### Ejemplo 9.5: Concatenar valores
```sql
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
```

## 9.6 Agregación sin GROUP BY

### Ejemplo 9.6: Agregación de toda la tabla
```sql
-- Resumen completo de películas
SELECT 
    COUNT(*) AS total,
    COUNT(DISTINCT rating) AS ratings,
    AVG(rental_rate) AS precio_promedio,
    SUM(replacement_cost) AS valor_inventario,
    MIN(length) AS duracion_minima,
    MAX(length) AS duracion_maxima
FROM film;
```

## 9.7 Ejercicios Módulo 9

```sql
-- E9.1: ¿Cuántos clientes hay en total?
-- Tu solución:


-- E9.2: ¿Cuál es el pago más alto registrado?
-- Tu solución:


-- E9.3: ¿Cuántos idiomas diferentes tienen películas?
-- Tu solución:


-- E9.4: ¿Cuál es el valor total del inventario (sum de replacement_cost)?
-- Tu solución:


-- E9.5: ¿Cuántos alquileres están pendientes de devolución?
-- Tu solución:


-- E9.6: Lista los primeros 5 títulos con todos sus actores en una línea
-- Tu solución:

```

---

# Módulo 10: GROUP BY

## 10.1 Conceptos Teóricos

### ¿Qué hace GROUP BY?
Agrupa filas que tienen los mismos valores en las columnas especificadas,
permitiendo aplicar funciones de agregación a cada grupo.

### Regla Fundamental
Cada columna en SELECT debe ser:
1. Una columna del GROUP BY, o
2. Una función de agregación

## 10.2 GROUP BY Básico

### Ejemplo 10.1: Agrupación simple
```sql
-- Número de películas por rating
SELECT 
    rating,
    COUNT(*) AS num_peliculas
FROM film
GROUP BY rating
ORDER BY num_peliculas DESC;
```

### Ejemplo 10.2: Múltiples columnas en GROUP BY
```sql
-- Películas por rating y duración de alquiler
SELECT 
    rating,
    rental_duration,
    COUNT(*) AS num_peliculas,
    AVG(rental_rate) AS precio_promedio
FROM film
GROUP BY rating, rental_duration
ORDER BY rating, rental_duration;
```

## 10.3 GROUP BY con JOINs

### Ejemplo 10.3: Agregación con JOIN
```sql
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
```

### Ejemplo 10.4: Películas por categoría con estadísticas
```sql
-- Estadísticas por categoría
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
```

## 10.4 GROUP BY con Expresiones

### Ejemplo 10.5: Agrupar por año/mes
```sql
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
```

### Ejemplo 10.6: Agrupar por rangos
```sql
-- Películas por rango de duración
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
```

## 10.5 GROUP BY con ROLLUP

### Ejemplo 10.7: Subtotales y total general
```sql
-- Ingresos por tienda y mes con subtotales
SELECT 
    IFNULL(s.store_id, 'TOTAL') AS tienda,
    IFNULL(DATE_FORMAT(p.payment_date, '%Y-%m'), 'SUBTOTAL') AS mes,
    COUNT(*) AS num_pagos,
    SUM(p.amount) AS total
FROM payment p
INNER JOIN staff st ON p.staff_id = st.staff_id
INNER JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id, DATE_FORMAT(p.payment_date, '%Y-%m') WITH ROLLUP;
```

## 10.6 Errores Comunes

### Error: Columna no agregada ni en GROUP BY
```sql
-- ❌ INCORRECTO: title no está en GROUP BY ni es agregación
SELECT 
    rating,
    title,  -- Error!
    COUNT(*)
FROM film
GROUP BY rating;

-- ✅ CORRECTO: Usar agregación
SELECT 
    rating,
    GROUP_CONCAT(title SEPARATOR ', ') AS titulos,
    COUNT(*)
FROM film
GROUP BY rating;
```

## 10.7 Ejercicios Módulo 10

```sql
-- E10.1: Número de actores por cada primera letra del apellido
-- Tu solución:


-- E10.2: Ingresos totales por mes
-- Tu solución:


-- E10.3: Promedio de duración de alquiler por tienda
-- Tu solución:


-- E10.4: Número de películas por idioma
-- Tu solución:


-- E10.5: Total recaudado por empleado
-- Tu solución:


-- E10.6: Películas agrupadas por rango de precio (barata/normal/cara)
-- Tu solución:

```

---

# Módulo 11: HAVING - Filtrado sobre Grupos

## 11.1 Conceptos Teóricos

### WHERE vs HAVING
| Cláusula | Cuándo se aplica | Qué filtra |
|----------|------------------|------------|
| WHERE | Antes de agrupar | Filas individuales |
| HAVING | Después de agrupar | Grupos completos |

### Regla
HAVING solo puede usar:
- Columnas del GROUP BY
- Funciones de agregación

## 11.2 HAVING Básico

### Ejemplo 11.1: Filtrar grupos por conteo
```sql
-- Categorías con más de 60 películas
SELECT 
    c.name AS categoria,
    COUNT(*) AS num_peliculas
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 60
ORDER BY num_peliculas DESC;
```

### Ejemplo 11.2: Filtrar por suma
```sql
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
```

## 11.3 WHERE + HAVING Combinados

### Ejemplo 11.3: Filtrado en dos niveles
```sql
-- De las películas con rating PG-13,
-- mostrar categorías con más de 10 películas
SELECT 
    c.name AS categoria,
    COUNT(*) AS num_peliculas
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
INNER JOIN film f ON fc.film_id = f.film_id
WHERE f.rating = 'PG-13'  -- Filtra ANTES de agrupar
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 10     -- Filtra DESPUÉS de agrupar
ORDER BY num_peliculas DESC;
```

### Ejemplo 11.4: Filtros complejos
```sql
-- Meses donde se recaudó más de 4000 dólares
-- solo considerando pagos mayores a 2 dólares
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS mes,
    COUNT(*) AS num_pagos,
    SUM(amount) AS total_recaudado
FROM payment
WHERE amount > 2                    -- Solo pagos > 2
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
HAVING SUM(amount) > 4000           -- Meses con > 4000 total
ORDER BY total_recaudado DESC;
```

## 11.4 HAVING con Múltiples Condiciones

### Ejemplo 11.5: AND y OR en HAVING
```sql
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
```

### Ejemplo 11.6: HAVING con múltiples agregaciones
```sql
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
```

## 11.5 Orden de Ejecución SQL

```
1. FROM      - Determina las tablas
2. JOIN      - Une las tablas
3. WHERE     - Filtra filas individuales
4. GROUP BY  - Agrupa las filas
5. HAVING    - Filtra grupos
6. SELECT    - Selecciona columnas
7. DISTINCT  - Elimina duplicados
8. ORDER BY  - Ordena resultados
9. LIMIT     - Limita cantidad
```

### Ejemplo 11.7: Aprovechando el orden
```sql
-- No puedes usar alias en HAVING (se ejecuta antes que SELECT)
-- ❌ INCORRECTO:
SELECT 
    c.name AS categoria,
    COUNT(*) AS total
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING total > 60;  -- Error: 'total' no existe aún

-- ✅ CORRECTO:
SELECT 
    c.name AS categoria,
    COUNT(*) AS total
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(*) > 60;  -- Repetir la función
```

## 11.6 Ejercicios Módulo 11

```sql
-- E11.1: Ratings con más de 200 películas
-- Tu solución:


-- E11.2: Actores que han actuado en más de 25 películas de acción
-- Tu solución:


-- E11.3: Tiendas con más de 4000 dólares de ingresos totales
-- Tu solución:


-- E11.4: Meses donde se devolvieron más de 1000 películas
-- Tu solución:


-- E11.5: Películas alquiladas más de 20 veces con duración > 120 min
-- Tu solución:


-- E11.6: Categorías donde el precio promedio de alquiler es > 3 
--        y tienen al menos 50 películas
-- Tu solución:

```

---

# Módulo 12: Consultas Avanzadas

## 12.1 Subqueries en SELECT (Scalar Subqueries)

### Ejemplo 12.1: Comparar con el promedio
```sql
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
```

### Ejemplo 12.2: Conteo correlacionado
```sql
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
```

## 12.2 Subqueries Anidadas

### Ejemplo 12.3: Múltiples niveles
```sql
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
```

## 12.3 Joins Avanzados

### Ejemplo 12.4: Self-join para comparaciones
```sql
-- Películas del mismo rating más caras que otras
SELECT 
    f1.title AS pelicula,
    f1.rating,
    f1.rental_rate,
    COUNT(DISTINCT f2.film_id) AS peliculas_mas_baratas
FROM film f1
LEFT JOIN film f2 
    ON f1.rating = f2.rating 
   AND f1.rental_rate > f2.rental_rate
GROUP BY f1.film_id, f1.title, f1.rating, f1.rental_rate
ORDER BY f1.rating, peliculas_mas_baratas DESC;
```

### Ejemplo 12.5: Join no equitativo
```sql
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
```

## 12.4 Consultas de Ranking Manual

### Ejemplo 12.6: Ranking sin window functions
```sql
-- Ranking de actores por número de películas
SELECT 
    a.first_name,
    a.last_name,
    COUNT(*) AS num_peliculas,
    (SELECT COUNT(DISTINCT num_peliculas) 
     FROM (
         SELECT COUNT(*) AS num_peliculas
         FROM film_actor
         GROUP BY actor_id
         HAVING COUNT(*) > (
             SELECT COUNT(*) 
             FROM film_actor fa2 
             WHERE fa2.actor_id = a.actor_id
         )
     ) AS ranking) + 1 AS posicion
FROM actor a
INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY num_peliculas DESC
LIMIT 10;
```

## 12.5 Pivoting Manual

### Ejemplo 12.7: Tabla cruzada
```sql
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
```

### Ejemplo 12.8: Ingresos mensuales por tienda
```sql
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
```

## 12.6 Ejercicios Módulo 12

```sql
-- E12.1: Para cada película, muestra cuántas veces se alquiló vs el promedio
-- Tu solución:


-- E12.2: Encuentra actores que han trabajado con MÁS de 10 directores diferentes
--        (asumiendo que cada película tiene un director único)
-- Tu solución:


-- E12.3: Crea una tabla cruzada de categorías vs ratings (conteo de películas)
-- Tu solución:


-- E12.4: Encuentra pares de clientes que han alquilado exactamente las mismas películas
-- Tu solución:


-- E12.5: Para cada mes, muestra el cliente que más gastó
-- Tu solución:

```

---

# Módulo 13: Window Functions

## 13.1 Conceptos Teóricos

### ¿Qué son?
Funciones que realizan cálculos a través de un conjunto de filas relacionadas
con la fila actual, SIN colapsar las filas como GROUP BY.

### Sintaxis
```sql
funcion() OVER (
    [PARTITION BY columna]
    [ORDER BY columna]
    [frame_clause]
)
```

## 13.2 Funciones de Ranking

### Ejemplo 13.1: ROW_NUMBER, RANK, DENSE_RANK
```sql
SELECT 
    title,
    rating,
    rental_rate,
    ROW_NUMBER() OVER (ORDER BY rental_rate DESC) AS fila,
    RANK() OVER (ORDER BY rental_rate DESC) AS ranking,
    DENSE_RANK() OVER (ORDER BY rental_rate DESC) AS ranking_denso
FROM film
LIMIT 20;
```

### Diferencias
- **ROW_NUMBER**: Números consecutivos únicos
- **RANK**: Mismo ranking para empates, salta números
- **DENSE_RANK**: Mismo ranking para empates, NO salta números

### Ejemplo 13.2: Ranking por grupo (PARTITION BY)
```sql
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
```

## 13.3 Funciones de Agregación como Window

### Ejemplo 13.3: Agregaciones con OVER
```sql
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
```

### Ejemplo 13.4: Running Total (Acumulado)
```sql
-- Ingresos acumulados por día
SELECT 
    DATE(payment_date) AS fecha,
    SUM(amount) AS ingresos_dia,
    SUM(SUM(amount)) OVER (ORDER BY DATE(payment_date)) AS acumulado
FROM payment
GROUP BY DATE(payment_date)
ORDER BY fecha;
```

## 13.4 Funciones LAG y LEAD

### Ejemplo 13.5: Comparar con fila anterior/siguiente
```sql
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
```

## 13.5 FIRST_VALUE y LAST_VALUE

### Ejemplo 13.6: Primer y último valor
```sql
-- Cada película comparada con la más cara y barata de su rating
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
    ) AS precio_mas_caro,
    LAST_VALUE(title) OVER (
        PARTITION BY rating 
        ORDER BY rental_rate DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS mas_barata
FROM film
ORDER BY rating, rental_rate DESC;
```

## 13.6 NTILE

### Ejemplo 13.7: Dividir en grupos
```sql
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
ORDER BY length;
```

## 13.7 Frame Clause

### Sintaxis
```sql
{ROWS | RANGE} BETWEEN inicio AND fin

Donde inicio/fin puede ser:
- UNBOUNDED PRECEDING (desde el inicio)
- n PRECEDING (n filas antes)
- CURRENT ROW (fila actual)
- n FOLLOWING (n filas después)
- UNBOUNDED FOLLOWING (hasta el final)
```

### Ejemplo 13.8: Media móvil
```sql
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
```

## 13.8 Ejercicios Módulo 13

```sql
-- E13.1: Ranking de clientes por gasto total
-- Tu solución:


-- E13.2: Para cada alquiler, mostrar el tiempo desde el alquiler anterior del cliente
-- Tu solución:


-- E13.3: Ingresos acumulados por mes
-- Tu solución:


-- E13.4: Top 2 películas más alquiladas por categoría
-- Tu solución:


-- E13.5: Porcentaje que representa cada pago del total del cliente
-- Tu solución:


-- E13.6: Media móvil de 7 días de alquileres
-- Tu solución:

```

---

# Módulo 14: CTEs y Consultas Recursivas

## 14.1 Common Table Expressions (CTEs)

### Concepto
Una CTE es una tabla temporal definida dentro de una consulta.
Mejora la legibilidad y permite reutilizar resultados.

### Sintaxis
```sql
WITH nombre_cte AS (
    SELECT ...
)
SELECT * FROM nombre_cte;
```

### Ejemplo 14.1: CTE básica
```sql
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
```

### Ejemplo 14.2: Múltiples CTEs
```sql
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
```

## 14.2 CTEs Recursivas

### Concepto
Permiten crear consultas que se referencian a sí mismas.
Útiles para jerarquías y series.

### Sintaxis
```sql
WITH RECURSIVE nombre_cte AS (
    -- Caso base (anchor)
    SELECT ...
    
    UNION ALL
    
    -- Caso recursivo
    SELECT ... FROM nombre_cte WHERE condicion_parada
)
SELECT * FROM nombre_cte;
```

### Ejemplo 14.3: Generar serie de números
```sql
-- Números del 1 al 10
WITH RECURSIVE numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 10
)
SELECT * FROM numeros;
```

### Ejemplo 14.4: Serie de fechas
```sql
-- Todos los días de mayo 2005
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
```

### Ejemplo 14.5: Jerarquía (simulada)
```sql
-- Simulando una jerarquía de categorías
-- (Sakila no tiene esto, pero es un ejemplo conceptual)
WITH RECURSIVE categoria_arbol AS (
    -- Categorías raíz
    SELECT 
        category_id,
        name,
        CAST(name AS CHAR(200)) AS path,
        0 AS nivel
    FROM category
    WHERE category_id IN (1, 2, 3)  -- Simular raíces
    
    UNION ALL
    
    -- Subcategorías (simulado)
    SELECT 
        c.category_id,
        c.name,
        CONCAT(ca.path, ' > ', c.name),
        ca.nivel + 1
    FROM category c
    INNER JOIN categoria_arbol ca ON c.category_id = ca.category_id + 5
    WHERE ca.nivel < 2
)
SELECT * FROM categoria_arbol
ORDER BY path;
```

## 14.3 Ejercicios Módulo 14

```sql
-- E14.1: Usa una CTE para encontrar películas con alquileres por encima del promedio
-- Tu solución:


-- E14.2: Crea una CTE con el resumen de ventas por tienda y úsala para comparar
-- Tu solución:


-- E14.3: Genera una serie de los últimos 30 días y cuenta alquileres por día
-- Tu solución:


-- E14.4: Usando CTEs, encuentra el cliente #1 de cada tienda
-- Tu solución:


-- E14.5: CTE recursiva para generar calendario del año con conteo de pagos por mes
-- Tu solución:

```

---

# Módulo 15: Optimización y EXPLAIN

## 15.1 EXPLAIN Básico

### Concepto
EXPLAIN muestra cómo MySQL ejecutará una consulta.

```sql
EXPLAIN SELECT * FROM film WHERE rating = 'PG-13';
```

### Columnas importantes
| Columna | Descripción |
|---------|-------------|
| type | Tipo de acceso (ALL, index, range, ref, eq_ref, const) |
| possible_keys | Índices que podrían usarse |
| key | Índice realmente usado |
| rows | Filas estimadas a examinar |
| Extra | Información adicional |

### Tipos de acceso (de peor a mejor)
1. **ALL**: Full table scan (malo)
2. **index**: Full index scan
3. **range**: Rango de índice
4. **ref**: Búsqueda por índice no único
5. **eq_ref**: Búsqueda por índice único
6. **const**: Búsqueda de una sola fila

## 15.2 EXPLAIN ANALYZE (MySQL 8.0.18+)

```sql
EXPLAIN ANALYZE 
SELECT c.first_name, c.last_name, COUNT(*) 
FROM customer c
INNER JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id;
```

## 15.3 Identificar Problemas

### Ejemplo 15.1: Consulta sin índice
```sql
-- Ver plan de ejecución
EXPLAIN SELECT * FROM film WHERE description LIKE '%Drama%';
-- Probablemente: type=ALL (full scan)

-- Comparar con columna indexada
EXPLAIN SELECT * FROM film WHERE film_id = 100;
-- Probablemente: type=const (muy eficiente)
```

### Ejemplo 15.2: JOINs y sus costos
```sql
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
```

## 15.4 Técnicas de Optimización

### 1. Evitar SELECT *
```sql
-- ❌ Malo
SELECT * FROM film WHERE rating = 'PG-13';

-- ✅ Mejor
SELECT film_id, title, rental_rate FROM film WHERE rating = 'PG-13';
```

### 2. Usar índices efectivamente
```sql
-- ❌ El índice no se usa con función
SELECT * FROM film WHERE YEAR(last_update) = 2006;

-- ✅ Mejor
SELECT * FROM film 
WHERE last_update >= '2006-01-01' 
  AND last_update < '2007-01-01';
```

### 3. Limitar resultados
```sql
-- ❌ Procesar todo y luego limitar en la app
SELECT * FROM rental ORDER BY rental_date DESC;

-- ✅ Limitar en la consulta
SELECT * FROM rental ORDER BY rental_date DESC LIMIT 10;
```

### 4. EXISTS vs IN
```sql
-- Para grandes conjuntos, EXISTS puede ser mejor
-- IN:
SELECT * FROM film 
WHERE film_id IN (SELECT film_id FROM inventory);

-- EXISTS:
SELECT * FROM film f
WHERE EXISTS (SELECT 1 FROM inventory i WHERE i.film_id = f.film_id);
```

### 5. Evitar OR en WHERE cuando sea posible
```sql
-- ❌ OR puede prevenir uso de índices
SELECT * FROM film WHERE rating = 'G' OR rating = 'PG';

-- ✅ IN usa índices mejor
SELECT * FROM film WHERE rating IN ('G', 'PG');
```

## 15.5 Índices: Conceptos Básicos

### Tipos de índices en MySQL
- **PRIMARY KEY**: Índice único, no nulo
- **UNIQUE**: Índice único, permite un NULL
- **INDEX**: Índice no único
- **FULLTEXT**: Para búsquedas de texto
- **SPATIAL**: Para datos geográficos

### Ver índices existentes
```sql
SHOW INDEX FROM film;
SHOW INDEX FROM rental;
```

## 15.6 Ejercicios Módulo 15

```sql
-- E15.1: Usa EXPLAIN para comparar estas dos consultas:
--        a) SELECT * FROM film WHERE title LIKE 'A%'
--        b) SELECT * FROM film WHERE film_id < 100
-- Observa la diferencia en 'type' y 'rows'


-- E15.2: Reescribe esta consulta para mejor rendimiento:
SELECT * FROM rental WHERE MONTH(rental_date) = 5;


-- E15.3: Compara el plan de ejecución de IN vs EXISTS
--        para buscar actores con al menos una película


-- E15.4: Identifica por qué esta consulta puede ser lenta:
SELECT * FROM film f
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
WHERE LOWER(f.title) = 'academy dinosaur';


-- E15.5: Escribe una versión optimizada de:
SELECT DISTINCT c.first_name, c.last_name
FROM customer c, rental r, inventory i, film f
WHERE c.customer_id = r.customer_id
  AND r.inventory_id = i.inventory_id
  AND i.film_id = f.film_id
  AND f.rating = 'R';

```

---

# Apéndice A: Soluciones a Ejercicios Seleccionados

## Módulo 1

```sql
-- E1.1: Lista todos los títulos de películas
SELECT title FROM film;

-- E1.2: Nombre, apellido y email de todos los clientes
SELECT first_name, last_name, email FROM customer;

-- E1.3: Todas las categorías (sin duplicados)
SELECT DISTINCT name FROM category;

-- E1.4: Título y precio con 10% descuento
SELECT title, rental_rate * 0.9 AS precio_descuento FROM film;

-- E1.5: Todos los idiomas
SELECT name FROM language;
```

## Módulo 6

```sql
-- E6.1: Películas con su categoría
SELECT f.title, c.name AS categoria
FROM film f
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category c ON fc.category_id = c.category_id;

-- E6.3: Actores en comedias
SELECT DISTINCT a.first_name, a.last_name
FROM actor a
INNER JOIN film_actor fa ON a.actor_id = fa.actor_id
INNER JOIN film_category fc ON fa.film_id = fc.film_id
INNER JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Comedy';
```

## Módulo 10

```sql
-- E10.2: Ingresos totales por mes
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS mes,
    SUM(amount) AS total
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY mes;
```

---

# Apéndice B: Cheat Sheet SQL

## Sintaxis General
```sql
SELECT [DISTINCT] columnas
FROM tabla
[JOIN otra_tabla ON condicion]
[WHERE condicion]
[GROUP BY columnas]
[HAVING condicion_agregada]
[ORDER BY columnas [ASC|DESC]]
[LIMIT n [OFFSET m]]
```

## Operadores Comunes
```sql
-- Comparación
=, <>, <, >, <=, >=

-- Lógicos
AND, OR, NOT

-- Especiales
BETWEEN x AND y
IN (valor1, valor2, ...)
LIKE 'patron%'
IS NULL / IS NOT NULL
```

## Funciones de Agregación
```sql
COUNT(*), COUNT(columna), COUNT(DISTINCT columna)
SUM(columna)
AVG(columna)
MIN(columna)
MAX(columna)
GROUP_CONCAT(columna)
```

## Window Functions
```sql
ROW_NUMBER() OVER (...)
RANK() OVER (...)
DENSE_RANK() OVER (...)
LAG(col, n) OVER (...)
LEAD(col, n) OVER (...)
FIRST_VALUE(col) OVER (...)
LAST_VALUE(col) OVER (...)
SUM(col) OVER (...)
```

---

¡Felicidades por completar esta guía! 🎉

Recuerda: La práctica constante es la clave para dominar SQL.