SELECT id::INT AS id, movie_id::INT  AS movie_id, genre_id::INT  AS genre_id
FROM {{ source('bronze', 'genres_movies') }}