-- ===========================================================================
-- DAY 01 Active Recall Daily Warmup (Dec 1 2026) 
-- ===========================================================================

-- Practice Queries Start 
-- Problem 1:
-- Pull the title, director, and release year of every movie 
-- released from 2001 through 2009 (including both boundary years) that has a 
-- runtime strictly over 100 minutes.
SELECT title, director, year 
FROM movies 
WHERE (year BETWEEN 2000 AND 2010)
AND (length_minutes > 100);
-- Problem 2:
-- Pull the id, title, and year of every movie released outside the 2000-2010 range
-- (excluding both 2000 and 2010) that was directed by anyone other than
-- John Lasseter or Brenda Chapman.
SELECT id, title, year 
FROM movies 
WHERE (year NOT BETWEEN 2000 AND 2010)
AND director NOT IN ('John Lasseter','Brenda Chapman');
-- Problem 3:
-- Pull the title and director of every movie whose title starts with "WALL-"
-- followed by exactly one character, or whose title contains the letters "toy"
-- anywhere inside it regardless of uppercase or lowercase.
SELECT title, director 
FROM movies
WHERE title LIKE 
'WALL-_'
 OR title ILIKE '%toy%';
 SELECT * FROM movies;
-- Problem 4:
-- Pull the title, director, and length_minutes of every movie directed by
-- Pete Docter, Brad Bird, or Andrew Stanton with a runtime of 115 minutes or less
-- whose title does not start with the letter "m" (ignoring letter case).
SELECT title, director, length_minutes
FROM movies
WHERE director IN ('Pete Docter','Brad Bird', 'Andrew Stanton')
AND length_minutes <= 115 AND title NOT ILIKE 'm%';
SELECT DISTINCT director FROM movies;
-- Problem 5:
-- Pull the id, title, and director of every movie whose id is 1, 3, 7, 11, or 87,
-- as long as its director is not John Lasseter and its runtime is strictly
-- under 105 minutes.
SELECT id, title, director
FROM movies
WHERE id IN(1,3,7,11,87) AND director != 'John Lasseter' AND length_minutes < 105;
-- Note: Used != instead of NOT ILIKE as it was case sensitive and faster to query.⬆️
-- Problem 6:
-- Pull the title, year, and length_minutes of every movie released in any year
-- other than 1995, 2004, or 2042, with a runtime of at least 100 minutes,
-- whose title does not contain a lowercase letter "a" anywhere inside it
-- (case-sensitive).
SELECT title, year , length_minutes 
FROM movies 
WHERE year NOT IN (1995,2004,2042) AND length_minutes >= 100 AND title NOT LIKE '%a%';
-- Problem 7:
-- Pull the id, title, director, and year of every movie that was either
-- directed by John Lasseter or has a title exactly two characters long,
-- keeping only rows where the release year is 2000 or later and the id is not 12.
SELECT id, title, director, year
FROM movies
WHERE (director LIKE 'John Lasseter' OR title LIKE '__')
AND year >= 2000 AND id != 12 ;
-- Practice Queries END

-- ===========================================================================
-- DRILL 1 DAY 2 - SELECT QUERIES (WHERE, ORDER BY, LIMIT, OFFSET)
-- ===========================================================================

-- ===========================================================================
-- STEP 1 : Create the Practice Table 
-- ===========================================================================
CREATE DATABASE sql_practice;

DROP TABLE IF EXISTS north_american_cities;

CREATE table north_american_cities(
id INT PRIMARY KEY,
city TEXT NOT NULL,
country TEXT NOT NULL,
population INT NOT NULL,
latitude NUMERIC(9,6) NOT NULL,
longitude NUMERIC(9,6) NOT NULL);

INSERT INTO north_american_cities (id,city,country,population,latitude,longitude)
VALUES 
(1,'Guadalajara','Mexico',1500800,20.659699,-103.349609),
(2,  'Toronto',             'Canada',        2795060, 43.653226, -79.383184),
(3,  'Houston',             'United States', 2195914, 29.760427, -95.369803),
(4,  'New York',            'United States', 8405837, 40.712784, -74.005941),
(5,  'Philadelphia',        'United States', 1553165, 39.952584, -75.165222),
(6,  'Havana',              'Cuba',          2106146, 23.05407,  -82.345189),
(7,  'Mexico City',         'Mexico',        8555500, 19.432608, -99.133208),
(8,  'Phoenix',             'United States', 1513367, 33.448377, -112.074037),
(9,  'Los Angeles',         'United States', 3884307, 34.052234, -118.243685),
(10, 'Ecatepec de Morelos', 'Mexico',        1742000, 19.601841, -99.050674),
(11, 'Montreal',            'Canada',        1717767, 45.501689, -73.567256),
(12, 'Chicago',             'United States', 2718782, 41.878114, -87.629798);

-- ===========================================================================
-- STEP 2 : BASELINE (WHERE clause with ORDER BY LIMIT OFFSET)
-- ===========================================================================
/*
SELECT colname1,colname2
FROM table_name
WHERE conditions
ORDER BY colname {ASC | DESC}
LIMIT {count | ALL} OFFSET start;
*/

-- ==========================================
-- Step 3: CIFC Deliberate Variations
-- ==========================================
-- Problem 1:
-- Pull the city, country, and longitude of every city located east of Havana,
-- ordered from east to west.
SELECT city, country, longitude
FROM north_american_cities
WHERE longitude > -82.345189
ORDER BY longitude DESC;


-- Problem 2:
-- Pull the city, country, and population of every city outside the United States
-- with a population of at least 1,700,000. Sort the results alphabetically by
-- country (A to Z), and within each country sort from largest population to smallest.
SELECT city, country, population
FROM north_american_cities
WHERE country != 'United States' AND population >= 1700000
ORDER BY country, population DESC;


-- Problem 3:
-- Pull the city, country, population, and latitude of the 2nd, 3rd, and 4th
-- southernmost cities across the table whose population is between 1,500,000
-- and 3,000,000 (inclusive).
SELECT city, country, population, latitude
FROM north_american_cities
WHERE population BETWEEN 1500000 AND 3000000
ORDER BY latitude ASC
LIMIT 3 OFFSET 1;







