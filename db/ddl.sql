DROP TABLE IF EXISTS continents CASCADE;
DROP TABLE IF EXISTS countries CASCADE;
DROP TABLE IF EXISTS people CASCADE;
DROP TABLE IF EXISTS citizenship CASCADE;



CREATE TABLE continents (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE countries (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    continent_id INT NOT NULL REFERENCES continents(id),
    population BIGINT NOT NULL,
    area NUMERIC(15,2) NOT NULL
);


CREATE TABLE people (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL
);


CREATE TABLE citizenship (
    person_id INT REFERENCES people(id) ON DELETE CASCADE,
    country_id INT REFERENCES countries(id) ON DELETE CASCADE,
    PRIMARY KEY (person_id, country_id)
);

