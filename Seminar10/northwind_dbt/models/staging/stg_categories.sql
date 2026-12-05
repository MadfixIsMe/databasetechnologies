SELECT categoryid::INT AS category_id, TRIM(categoryname)::VARCHAR(255) AS category_name, TRIM(description) AS description
FROM {{ source('bronze', 'categories') }}