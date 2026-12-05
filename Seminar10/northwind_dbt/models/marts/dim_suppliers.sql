SELECT supplier_id, supplier_name, contact_name, city, country
FROM {{ ref('stg_suppliers') }}