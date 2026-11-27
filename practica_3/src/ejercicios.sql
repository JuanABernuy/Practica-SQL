-- ALTER TABLE movies ADD COLUMN pr_countries TEXT; --

UPDATE movies
SET pr_countries = json_extract(production_countries, '$[0].name');

-- Ejercicio 1: -- 

SELECT m.id, m.title, m.vote_average, m.release_date, m.popularity, m.pr_countries
FROM movies m
WHERE m.pr_countries <> 'United States of America'
ORDER BY m.popularity DESC;

-- Ejercicio 2: --

SELECT m.id, m.title, m.vote_average, m.release_date, m.popularity, m.pr_countries
FROM movies m
WHERE m.pr_countries = 'United States of America'
  AND m.vote_average <= 5;

-- Ejercicio 3: --

SELECT m.id, m.title, m.popularity, m.vote_average, m.release_date, m.pr_countries
FROM movies m
WHERE m.pr_countries LIKE '%Japan%'
  AND (strftime('%H', m.release_date) >= '22' OR strftime('%H', m.release_date) <= '05');

-- Realese date no tiene hora, comprobado con el comando SELECT DISTINCT strftime('%H', release_date) FROM movies; y devuelve 00 para todas las fechas. Por lo tanto, no se puede filtrar por hora de lanzamiento.

-- Ejercicio 4: --

SELECT m.id, m.title, m.release_date, m.vote_average, m.popularity, m.pr_countries
FROM movies m
WHERE m.pr_countries LIKE '%Japan%'
  OR m.pr_countries LIKE '%China%'
  OR m.pr_countries LIKE '%India%'
  OR m.pr_countries LIKE '%Korea%'
ORDER BY m.pr_countries ASC, m.release_date ASC;

-- Ejercicio 5: --

SELECT m.pr_countries, m.original_language, m.title, COALESCE(NULLIF(m.original_title, ''), NULLIF(m.title, ''), 'Sin título') AS NombreFinal
FROM movies m
ORDER BY m.pr_countries ASC;

-- Ejercicio 6: --

SELECT m.title, m.pr_countries, m.original_language, m.homepage, m.vote_average
FROM movies m
WHERE m.pr_countries LIKE '%Spain%'
  OR m.pr_countries LIKE '%España%';

