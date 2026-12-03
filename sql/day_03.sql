-- ===========================================================================
-- DAY 02 Active Recall Daily Warmup (Dec 2 2026) 
-- ===========================================================================
-- Practice Queries Start 
-- Problem 1:
-- Return a unique list of countries that have a city whose name contains
-- the letter "m" anywhere inside it (ignoring uppercase or lowercase),
-- sorted in reverse alphabetical order (Z to A).
SELECT DISTINCT country FROM north_american_cities
WHERE city ILIKE '%m%'
ORDER BY country DESC;
SELECT * FROM north_american_cities;

-- Problem 2:
-- Pull the city, country, population, and longitude of every city located
-- strictly west of Chicago (longitude -87.629798) with a population of
-- at least 1,700,000. Sort alphabetically by country (A to Z), and within
-- each country sort from largest population to smallest.
SELECT city, country, population, longitude FROM north_american_cities
WHERE longitude < -87.629798 AND population >= 1700000
ORDER BY country ASC, population DESC;


-- Problem 3:
-- Pull the city, country, and population of the 2nd, 3rd, and 4th most
-- populous cities whose name does not contain a lowercase letter "a"
-- anywhere inside it (case-sensitive).
-- Practice Queries End 
SELECT city, country, population FROM north_american_cities
WHERE city NOT LIKE '%a%'
ORDER BY population DESC
LIMIT 3 OFFSET 1;

-- ===========================================================================
-- DRILL 1 DAY 3 - JOINS (Entity Data, Shared Relationship, Data Normalization)
-- ===========================================================================

-- ===========================================================================
-- STEP 1 : Create the Practice Table 
-- ===========================================================================
CREATE TABLE buildings (
building_name TEXT NOT NULL,
capacity INT);

INSERT INTO buildings (building_name, capacity)
VALUES 
('1e',24),
('1w',32),
('2e',16),
('2w',20);

SELECT * FROM buildings;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
role TEXT NOT NULL,
Name TEXT NOT NULL,
building TEXT,
year_employed INT);

INSERT INTO employees(role,name,building,year_employed)
VALUES
('Engineer', 'Becky A.',   '1e', 4),
('Engineer', 'Dan B.',     '1e', 2),
('Engineer', 'Sharon F.',  '1e', 6),
('Engineer', 'Dan M.',     '1e', 4),
('Engineer', 'Malcom S.',  '1e', 1),
('Artist',   'Tylar S.',   '2w', 2),
('Artist',   'Sherman D.', '2w', 8),
('Artist',   'Jakob J.',   '2w', 6),
('Artist',   'Lillia A.',  '2w', 7),
('Artist',   'Brandon J.', '2w', 7),
('Manager',  'Scott K.',   '1e', 9),
('Manager',  'Shirlee M.', '1e', 3),
('Manager',  'Daria O.',   '2w', 6),
('Intern', 'Alex P.', NULL, 1);



-- ===========================================================================
-- STEP 2 : BASELINE Query  (INNER/LEFT/RIGHT/FULL JOINS)
-- ===========================================================================
/*
SELECT column, another_column, …
FROM mytable
INNER/LEFT/RIGHT/FULL JOIN another_table 
    ON mytable.id = another_table.matching_id
WHERE condition(s)
ORDER BY column, … ASC/DESC
LIMIT num_limit OFFSET num_offset;
*/

SELECT * FROM employees;
-- ==========================================
-- Step 3: CIFC Deliberate Variations
-- ==========================================
-- Problem 1:
-- Pull the employee name, role, building name, and building capacity for every
-- employee who has been employed for at least 5 years. Sort by building capacity
-- from smallest to largest, and within the same capacity sort alphabetically
-- by employee name (A to Z).
SELECT name,role,building_name,capacity FROM employees
LEFT JOIN buildings
ON employees.building = buildings.building_name
WHERE year_employed >= 5 
ORDER BY capacity ASC,name ASC;

-- Problem 2:
-- Pull the building name and capacity of every building that currently has
-- no employees assigned to it. Sort by capacity from largest to smallest.
SELECT building_name, capacity FROM buildings
LEFT JOIN employees
ON employees.building = buildings.building_name
WHERE name IS NULL
ORDER BY capacity DESC;

-- Problem 3:
-- Pull every building's name, its capacity, and the unique employee roles
-- working in that building (including empty buildings). Sort alphabetically
-- by building name (A to Z), then by role (A to Z), and return only the
-- 2nd, 3rd, and 4th rows.
SELECT DISTINCT building_name,capacity,role FROM buildings
LEFT JOIN employees
ON employees.building = buildings.building_name
ORDER BY building_name ASC , role ASC
LIMIT 3 OFFSET 1;

-- Problem 4:
-- Pull every building's name and capacity alongside the names of any Engineers
-- working in that building. Every building must appear in your output—even
-- buildings that have no Engineers assigned to them. Sort alphabetically by
-- building name (A to Z), then by employee name (A to Z).
SELECT building_name, capacity, name FROM buildings
LEFT JOIN employees
ON employees.building = buildings.building_name AND employees.role = 'Engineer'
-- WHERE role = 'Engineer'
ORDER BY building_name ASC, name ASC;

SELECT * FROM employees;
-- Problem 5:
-- Pull the employee name, role, building name, and building capacity for the
-- 2nd and 3rd longest-employed staff members who are NOT Managers, whose name
-- does not contain a lowercase "a" (case-sensitive), and who are assigned to
-- a building with a capacity of at least 20. Break any ties in tenure
-- alphabetically by employee name (A to Z).
SELECT name, role, building,capacity FROM employees
LEFT JOIN buildings
ON employees.building = buildings.building_name
WHERE role NOT LIKE 'Manager' AND name NOT LIKE '%a%' AND capacity >= 20 
ORDER BY year_employed DESC, name ASC
LIMIT 2 OFFSET 1;

-- Problem 6:
-- In a single query, pull every "unmatched" record across both tables: any
-- building that has no employees assigned AND any employee who has no building
-- assigned. Return the building name, employee name, and role, sorted
-- alphabetically by building name (A to Z), then employee name (A to Z).
SELECT building_name,name, role FROM employees
FULL JOIN buildings
ON employees.building = buildings.building_name
WHERE name IS NULL OR building_name IS NULL
ORDER BY building_name ASC, name ASC;

