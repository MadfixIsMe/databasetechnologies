SELECT shipperid::INT AS shipper_id, TRIM(shippername)::VARCHAR(255) AS shipper_name, TRIM(phone)::VARCHAR(50) AS phone
FROM {{ source('bronze', 'shippers') }}