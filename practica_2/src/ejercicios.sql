-- Ejercicio 1 --

select m.title, m.revenue, m.budget
from movies m   
where m.revenue < m.budget;

-- Ejercicio 2 --

select m.title, m.release_date 
from movies m
where lower(m.title) like '%Terminator%'
order by m.release_date asc;

-- Ejercicio 3 --

select m.title, m.runtime, m.vote_average
from movies m
where m.runtime > 120;

-- Ejercicio 4 --

Select m.title, m.status, m.budget
from movies m
where m.status not in ("Released");

-- Ejercicio 5 --

select m.title, m.vote_average, m.overview
from movies m
where m.vote_average > 7.5 and lower(m.overview) like '%god%';

-- Ejercicio 6 --

select m.title, m.vote_count, m.vote_average, m.release_date
from movies m
where m.vote_count > 1000 and m.vote_average < 5.00;

-- Ejercicio 7 --

select m.title, m.popularity, m.vote_average
from movies m
where m.popularity > 100 and lower(m.overview) like '%alien%';

-- Ejercicio 8 --

select m.title, m.vote_average, m.release_date
from movies m
where m.release_date >= "1980-01-01";

-- Ejercicio 9 --

SELECT 
    m.title,
    LENGTH(m.tagline) AS tagline_length,
    m.popularity,
    m.tagline
FROM movies m
where m.tagline IS NOT NULL
    and tagline_length > 100;

-- Ejercicio 10 --

select m.title, m.release_date, m.runtime, m.vote_average
from movies m
where m.runtime is not 0
    and m.runtime <= 60;