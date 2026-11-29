SELECT u.id AS user_id, u.gender, u.zip_code, COALESCE(a.name, 'unknown') AS age_group, COALESCE(o.name, 'unknown') AS occupation
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_age_group') }} a   ON a.id = u.age
LEFT JOIN {{ ref('stg_occupations') }} o ON o.id = u.occupation_id