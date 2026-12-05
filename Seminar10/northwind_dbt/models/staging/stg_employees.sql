SELECT employeeid::INT AS employee_id, TRIM(lastname)::VARCHAR(255) AS last_name, TRIM(firstname)::VARCHAR(255) AS first_name, birthdate::DATE AS birth_date
FROM {{ source('bronze', 'employees') }}