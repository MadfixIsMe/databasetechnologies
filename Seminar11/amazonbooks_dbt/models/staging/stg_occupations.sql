SELECT occupationid::INT AS occupation_id, TRIM(name)::VARCHAR(255) AS occupation_name
FROM {{ source('bronze', 'occupations') }}