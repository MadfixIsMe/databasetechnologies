-- Active: 1790169003103@@127.0.0.1@5432@movielens

\encoding UTF8
DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

-- Tabuľky
CREATE TABLE bronze.age_group (
    id    INTEGER PRIMARY KEY,
    name  VARCHAR(45)
);

CREATE TABLE bronze.occupations (
    id    INTEGER PRIMARY KEY,
    name  VARCHAR(255)
);

CREATE TABLE bronze.users (
    id             INTEGER PRIMARY KEY,
    age            INTEGER,
    gender         CHAR(1),
    occupation_id  INTEGER,
    zip_code       VARCHAR(255)
);

CREATE TABLE bronze.movies (
    id            INTEGER PRIMARY KEY,
    title         VARCHAR(255),
    release_year  CHAR(4)
);

CREATE TABLE bronze.genres (
    id    INTEGER PRIMARY KEY,
    name  VARCHAR(255)
);

CREATE TABLE bronze.genres_movies (
    id        INTEGER PRIMARY KEY,
    movie_id  INTEGER,
    genre_id  INTEGER
);

CREATE TABLE bronze.ratings (
    id        INTEGER PRIMARY KEY,
    user_id   INTEGER,
    movie_id  INTEGER,
    rating    INTEGER,
    rated_at  TIMESTAMP
);

BEGIN;

\COPY bronze.age_group FROM 'data/age_group.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.occupations FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.users FROM 'data/users.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.movies FROM 'data/movies.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.genres FROM 'data/genres.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.genres_movies FROM 'data/genres_movies.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.ratings FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true);

COMMIT;