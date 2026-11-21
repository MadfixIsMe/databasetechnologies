\encoding UTF8

DROP SCHEMA IF EXISTS silver CASCADE;
CREATE SCHEMA silver;

CREATE VIEW silver.age_group AS
SELECT
    id::INT          AS id,
    TRIM(name)::VARCHAR(45) AS name
FROM bronze.age_group;

CREATE VIEW silver.occupations AS
SELECT
    id::INT          AS id,
    TRIM(name)::VARCHAR(255) AS name
FROM bronze.occupations;

CREATE VIEW silver.users AS
SELECT
    id::INT              AS id,
    age::INT             AS age,
    TRIM(gender)::CHAR(1) AS gender,
    occupation_id::INT   AS occupation_id,
    TRIM(zip_code)::VARCHAR(255) AS zip_code
FROM bronze.users;

CREATE VIEW silver.movies AS
SELECT
    id::INT                  AS id,
    TRIM(title)::VARCHAR(255) AS title,
    NULLIF(TRIM(release_year), '')::INT AS release_year
FROM bronze.movies;

CREATE VIEW silver.genres AS
SELECT
    id::INT                  AS id,
    TRIM(name)::VARCHAR(255) AS name
FROM bronze.genres;

CREATE VIEW silver.genres_movies AS
SELECT
    id::INT        AS id,
    movie_id::INT  AS movie_id,
    genre_id::INT  AS genre_id
FROM bronze.genres_movies;

CREATE VIEW silver.ratings AS
SELECT
    id::INT          AS id,
    user_id::INT     AS user_id,
    movie_id::INT    AS movie_id,
    rating::INT      AS rating,
    rated_at::TIMESTAMP AS rated_at
FROM bronze.ratings;