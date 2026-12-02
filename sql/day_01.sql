-- ==========================================
-- DRILL 1: Numerical & Textual WHERE (PostgreSQL)
-- ==========================================
DROP TABLE IF EXISTS movies;

CREATE TABLE movies (
    id INT PRIMARY KEY,
    title TEXT,
    director TEXT,
    year INT,
    length_minutes INT
);

INSERT INTO movies (id, title, director, year, length_minutes) VALUES
(1, 'Toy Story', 'John Lasseter', 1995, 81),
(2, 'A Bug''s Life', 'John Lasseter', 1998, 95),
(3, 'Toy Story 2', 'John Lasseter', 1999, 93),
(4, 'Monsters, Inc.', 'Pete Docter', 2001, 92),
(5, 'Finding Nemo', 'Andrew Stanton', 2003, 107),
(6, 'The Incredibles', 'Brad Bird', 2004, 116),
(7, 'Cars', 'John Lasseter', 2006, 117),
(8, 'Ratatouille', 'Brad Bird', 2007, 115),
(9, 'WALL-E', 'Andrew Stanton', 2008, 104),
(10, 'Up', 'Pete Docter', 2009, 101),
(11, 'Toy Story 3', 'Lee Unkrich', 2010, 103),
(12, 'Cars 2', 'John Lasseter', 2011, 120),
(13, 'Brave', 'Brenda Chapman', 2012, 102),
(14, 'Monsters University', 'Dan Scanlon', 2013, 110),
(87, 'WALL-G', 'Brenda Chapman', 2042, 97);
-- Step 1: Frame
-- Input: movies table (id, title, director, year, length_minutes)
-- Steps: Filter movies released between 2000 and 2010 directed by John Lasseter
-- Output: title, year (expected ~2 rows)

-- Step 2: Baseline
SELECT title, year
FROM movies
WHERE director = 'John Lasseter'
  AND year BETWEEN 2000 AND 2010;


-- ==========================================
-- Step 3: CIFC Deliberate Variations
-- ==========================================

-- C (Change condition): Wrap OR in () so AND precedence doesn't leak other directors
SELECT title, year
FROM movies
WHERE director = 'John Lasseter'
  AND (year < 2000 OR year > 2010);

-- I (Inject dirty data): Handle NULL directors + case-insensitive text (ILIKE)
SELECT title, director
FROM movies
WHERE (director != 'John Lasseter' OR director IS NULL)
  AND title ILIKE 'toy%';
-- Note: ILIKE is used in POSTGRES for insensitive case 

-- F (Flip question): Movies NOT released between 2000 and 2010
SELECT title, year
FROM movies
WHERE year NOT BETWEEN 2000 AND 2010;

-- C (Chain with another idiom): WHERE + ORDER BY + LIMIT
SELECT title, year
FROM movies
WHERE year BETWEEN 2000 AND 2010
  AND title ILIKE 'toy%'
ORDER BY year DESC
LIMIT 2;