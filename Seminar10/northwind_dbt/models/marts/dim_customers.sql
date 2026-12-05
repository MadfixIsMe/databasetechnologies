SELECT customer_id, customer_name, contact_name, city, postal_code, country
FROM {{ ref('stg_customers') }}