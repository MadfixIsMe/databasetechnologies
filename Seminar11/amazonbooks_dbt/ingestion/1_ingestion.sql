\encoding UTF8

DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

CREATE TABLE bronze.books (isbn VARCHAR(20), title TEXT, author TEXT, year INTEGER, publisher TEXT);
CREATE TABLE bronze.education_levels (educationid INTEGER PRIMARY KEY, name VARCHAR(255));
CREATE TABLE bronze.occupations (occupationid INTEGER PRIMARY KEY, name VARCHAR(255));
CREATE TABLE bronze.users (userid INTEGER PRIMARY KEY, fname VARCHAR(100), lname VARCHAR(100), age INTEGER, gender VARCHAR(10), occupationid INTEGER, educationid INTEGER);
CREATE TABLE bronze.ratings (isbn VARCHAR(20), userid INTEGER, rating INTEGER, datetime TIMESTAMP);

BEGIN;

\COPY bronze.books FROM 'data/books.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.education_levels FROM 'data/education_levels.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.occupations FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.users FROM 'data/users.csv' WITH (FORMAT csv, HEADER true);
\COPY bronze.ratings FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true);

COMMIT;