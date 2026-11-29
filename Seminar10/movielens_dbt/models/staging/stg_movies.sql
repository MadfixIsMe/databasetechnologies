SELECT id::INT AS id, TRIM(title)::VARCHAR(255) AS title, NULLIF(TRIM(release_year), '')::INT AS release_year
FROM {{ source('bronze', 'movies') }}