--Countries

--Country with the biggest population (id and name of the country)
SELECT id, name
FROM countries
ORDER BY population DESC
Limit 1;

--  Top 10 countries with the lowest population density (names of the countries)
SELECT id, name
FROM countries
ORDER BY (population / area) ASC
Limit 10;

--Countries with population density higher than average across all countries
SELECT id, name
FROM countries
WHERE (population / area) > (SELECT AVG(population / area) FROM countries);

--Country with the longest name (if several countries have name of the same length, show all of them)
SELECT id, name
FROm countries
WHERE LENGTH(name) = (SELECT MAX(LENGTH(name)) FROM countries);

--All countries with name containing letter “F”, sorted in alphabetical order
SELECT name
FROM countries
WHERE name LIKE '%f%'
ORDER BY name ASC;

--Country which has a population, closest to the average population of all countries
SELECT id, name
FROM countries
ORDER BY ABS(population - (SELECT AVG(population) FROM countries))
LIMIT 1;


--Countries and Continents

--Count of countries for each continent
SELECT c.name AS continent, COUNT(co.id) AS country_count
FROM continents c
LEFT JOIN countries co ON co.continent_id = c.id
GROUP BY c.id, c.name;

--Total area for each continent (print continent name and total area), sorted by area from biggest to smallest
SELECT c.name AS continent, SUM(co.area) AS total_area
FROM continents c
LEFT JOIN countries co ON co.continent_id = c.id
GROUP BY c.id, c.name
GROUP BY total_area DESC;

--Average population density per continent
SELECT c.name AS continent, AVG(co.population / co.area) AS avg_density
FROM continents c
LEFT JOIN countries co ON co.continent_id = c.id
GROUP BY c.id, c.name;

--For each continent, find a country with the smallest area (print continent name, country name and area)
SELECT c.name AS continent, co.name AS country, co.area
FROM continents c
JOIN countries co ON co.continent_id = c.id
WHERE co.area = (
    SELECT MIN(area)
    FROM countries
    WHERE continent_id = c.id
);

--Find all continents, which have average country population less than 20 million
SELECT c.name
FROM continents c
JOIN countries co ON co.continent_id = c.id
GROUP BY c.id, c.name
HAVING AVG(co.population) < 20000000;


--People

--Person with the biggest number of citizenship
SELECT p.id, p.name, COUNT(c.country_id) AS citizenship_count
FROM people p
LEFT JOIN citizenship c ON p.id = c.person_id
GROUP BY p.id, p.name
ORDER BY citizenship_count DESC
LIMIT 1;

--All people who have no citizenship
SELECT p.id, p.name
FROM people p
LEFT JOIN citizenship c ON p.id = c.person_id
WHERE c.country_id IS NULL;

--Country with the least people in People table
SELECT co.id, co.name, COUNT(ct.person_id) AS people_count
FROM countries co
LEFT JOIN citizenship ct ON co.id = ct.country_id
GROUP BY co.id, co.name
ORDER BY people_count ASC
LIMIT 1;

--Continent with the most people in People table
SELECT con.id, con.name, COUNT(ct.person_id) AS people_count
FROM continents con
JOIN countries co ON co.continent_id = con.id
LEFT JOIN citizenship ct ON ct.country_id = co.id
GROUP BY con.id, con.name
ORDER BY people_count DESC
LIMIT 1;

--Find pairs of people with the same name - print 2 ids and the name
SELECT p1.id AS person1_id, p2.id AS person2_id, p1.name
FROM people p1
JOIN people p2 ON p1.name = p2.name AND p1.id < p2.id;
