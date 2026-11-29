SELECT id::INT AS id, TRIM(name)::VARCHAR(45) AS name
FROM {{ source('bronze', 'age_group') }}