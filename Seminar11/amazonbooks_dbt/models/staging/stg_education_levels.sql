SELECT educationid::INT AS education_id, TRIM(name)::VARCHAR(255) AS education_name
FROM {{ source('bronze', 'education_levels') }}