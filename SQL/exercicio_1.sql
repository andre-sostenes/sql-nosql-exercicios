-- Exercício 1 (SQL)
-- Observação: as consultas abaixo usam o schema de filmes/atores (padrão Sakila: film, category, film_category, actor, film_actor),
-- conforme os termos do enunciado (filmes, categorias, atores e duração em minutos).

-- 1) Lista de filmes e suas categorias correspondentes
SELECT
    f.title AS filme,
    c.name  AS categoria
FROM film f
INNER JOIN film_category fc ON fc.film_id = f.film_id
INNER JOIN category c       ON c.category_id = fc.category_id
ORDER BY f.title, c.name;

-- 2) Lista de todos os atores com o número de filmes que cada ator participou.
--    Ordenado pelo número de filmes, iniciando pelos atores que mais atuaram.
SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_filmes
FROM actor a
INNER JOIN film_actor fa ON fa.actor_id = a.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_filmes DESC;

-- 3) Lista de atores que atuaram em filmes com mais de duas horas de duração (120min).
--    Ordenado pelo número de filmes que cada ator participou.
SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_filmes
FROM actor a
INNER JOIN film_actor fa ON fa.actor_id = a.actor_id
INNER JOIN film f        ON f.film_id = fa.film_id
WHERE f.length > 120
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_filmes DESC;
