SELECT id::INT AS id, TRIM(name)::VARCHAR(255) AS name
FROM {{ source('bronze', 'occupations') }}