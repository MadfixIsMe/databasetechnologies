SELECT id::INT AS id, TRIM(name)::VARCHAR(45) AS name
FROM "movielens"."bronze"."age_group"