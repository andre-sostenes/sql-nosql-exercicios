-- Exercício 2 (SQL)
-- Consultas que retornam apenas o número de registros encontrados pelas buscas do Exercício 1.

-- 1) Número de registros da consulta de filmes e categorias
SELECT COUNT(*) AS total_registros
FROM film f
INNER JOIN film_category fc ON fc.film_id = f.film_id
INNER JOIN category c       ON c.category_id = fc.category_id;

-- 2) Número de atores que participaram de pelo menos um filme
--    (mesmo critério do item 2 do Exercício 1: INNER JOIN com film_actor)
SELECT COUNT(*) AS total_registros
FROM (
    SELECT a.actor_id
    FROM actor a
    INNER JOIN film_actor fa ON fa.actor_id = a.actor_id
    GROUP BY a.actor_id
) AS atores_com_filmes;

-- 3) Número de atores que atuaram em filmes com mais de 120 minutos
SELECT COUNT(*) AS total_registros
FROM (
    SELECT a.actor_id
    FROM actor a
    INNER JOIN film_actor fa ON fa.actor_id = a.actor_id
    INNER JOIN film f        ON f.film_id = fa.film_id
    WHERE f.length > 120
    GROUP BY a.actor_id
) AS atores_filmes_longos;
