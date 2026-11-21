\encoding UTF8

DROP SCHEMA IF EXISTS gold CASCADE;
CREATE SCHEMA gold;

CREATE TABLE gold.dim_date (
    date_id     INT PRIMARY KEY,        
    full_date   DATE NOT NULL,
    day         INT NOT NULL,
    month       INT NOT NULL,
    month_name  VARCHAR(20) NOT NULL,
    quarter     INT NOT NULL,
    year        INT NOT NULL,
    day_of_week INT NOT NULL,           
    day_name    VARCHAR(20) NOT NULL
);

CREATE TABLE gold.dim_time (
    time_id  INT PRIMARY KEY,           
    hour     INT NOT NULL,
    minute   INT NOT NULL,
    second   INT NOT NULL,
    am_pm    VARCHAR(2) NOT NULL
);

CREATE TABLE gold.dim_user (
    user_id       INT PRIMARY KEY,
    age           INT,
    age_group     VARCHAR(45),
    gender        CHAR(1),
    occupation_id INT,
    occupation    VARCHAR(255),
    zip_code      VARCHAR(255)
);

CREATE TABLE gold.dim_movies (
    movie_id     INT PRIMARY KEY,
    title        VARCHAR(255),
    release_year INT,
    genres       TEXT
);

CREATE TABLE gold.fact_rating (
    rating_id INT PRIMARY KEY,
    user_id   INT NOT NULL REFERENCES gold.dim_user(user_id),
    movie_id  INT NOT NULL REFERENCES gold.dim_movies(movie_id),
    date_id   INT NOT NULL REFERENCES gold.dim_date(date_id),
    time_id   INT NOT NULL REFERENCES gold.dim_time(time_id),
    rating    INT NOT NULL,
    rated_at  TIMESTAMP NOT NULL
);

CREATE INDEX ON gold.fact_rating(user_id);
CREATE INDEX ON gold.fact_rating(movie_id);
CREATE INDEX ON gold.fact_rating(date_id);
CREATE INDEX ON gold.fact_rating(time_id);

BEGIN;

INSERT INTO gold.dim_date (date_id, full_date, day, month, month_name, quarter, year, day_of_week, day_name)
SELECT DISTINCT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT,
    rated_at::DATE,
    EXTRACT(DAY     FROM rated_at)::INT,
    EXTRACT(MONTH   FROM rated_at)::INT,
    TRIM(TO_CHAR(rated_at, 'Month')),
    EXTRACT(QUARTER FROM rated_at)::INT,
    EXTRACT(YEAR    FROM rated_at)::INT,
    EXTRACT(ISODOW  FROM rated_at)::INT,
    TRIM(TO_CHAR(rated_at, 'Day'))
FROM silver.ratings;

INSERT INTO gold.dim_time (time_id, hour, minute, second, am_pm)
SELECT DISTINCT
    TO_CHAR(rated_at, 'HH24MISS')::INT,
    EXTRACT(HOUR   FROM rated_at)::INT,
    EXTRACT(MINUTE FROM rated_at)::INT,
    EXTRACT(SECOND FROM rated_at)::INT,
    CASE WHEN EXTRACT(HOUR FROM rated_at) < 12 THEN 'AM' ELSE 'PM' END
FROM silver.ratings;

INSERT INTO gold.dim_user (user_id, age, age_group, gender, occupation_id, occupation, zip_code)
SELECT
    u.id,
    u.age,
    ag.name,
    u.gender,
    u.occupation_id,
    o.name,
    u.zip_code
FROM silver.users u
LEFT JOIN silver.age_group   ag ON ag.id = u.age   -- skontroluj, či sa age páruje na age_group.id
LEFT JOIN silver.occupations o  ON o.id  = u.occupation_id;

INSERT INTO gold.dim_movies (movie_id, title, release_year, genres)
SELECT
    m.id,
    m.title,
    m.release_year,
    STRING_AGG(g.name, ', ' ORDER BY g.name)
FROM silver.movies m
LEFT JOIN silver.genres_movies gm ON gm.movie_id = m.id
LEFT JOIN silver.genres        g  ON g.id = gm.genre_id
GROUP BY m.id, m.title, m.release_year;

INSERT INTO gold.fact_rating (rating_id, user_id, movie_id, date_id, time_id, rating, rated_at)
SELECT
    r.id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT,
    r.rating,
    r.rated_at
FROM silver.ratings r;

COMMIT;