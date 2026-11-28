-- Buscar títulos cuya duración sea superior al promedio general

SELECT primaryTitle, runtimeMinutes
FROM title_basics
WHERE runtimeMinutes > (
    SELECT AVG(runtimeMinutes)
    FROM title_basics
);

--Buscar titulos cuya duración sea superior al promedio de películas

SELECT primaryTitle, runtimeMinutes
FROM title_basics
WHERE runtimeMinutes > (
    SELECT AVG(runtimeMinutes)
    FROM title_basics
    WHERE titleType = 'movie'
);

-- Buscar títulos con una duración superior a la película más larga

SELECT primaryTitle, runtimeMinutes
FROM title_basics
WHERE runtimeMinutes > (
    SELECT MAX(runtimeMinutes)
    FROM title_basics
    WHERE titleType = 'movie'
);

-- Buscar títulos pertenecientes a tipos con más de 1 millón de registros
SELECT primaryTitle, titleType
FROM title_basics
WHERE titleType IN (
    SELECT titleType
    FROM title_basics
    GROUP BY titleType
    HAVING COUNT(*) > 1000000
);