-- Crear una vista de películas con calificaciones

CREATE OR REPLACE VIEW peliculas_con_rating AS
SELECT
    b.tconst,
    b.primaryTitle,
    b.startYear,
    r.averageRating,
    r.numVotes
FROM title_basics b
INNER JOIN title_ratings r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie';

-- Consultar la vista creada

SELECT *
FROM peliculas_con_rating
LIMIT 20;

-- Buscar películas con rating superior a 8

SELECT *
FROM peliculas_con_rating
WHERE averageRating > 8
ORDER BY averageRating DESC
LIMIT 20;

-- Crear una vista de películas populares

CREATE OR REPLACE VIEW peliculas_populares AS
SELECT
    primaryTitle,
    startYear,
    averageRating,
    numVotes
FROM peliculas_con_rating
WHERE numVotes > 100000
    AND averageRating >= 7;

-- Consultar películas populares

SELECT *
FROM peliculas_populares
ORDER BY numVotes DESC
LIMIT 20;