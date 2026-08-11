-- SELECT name, price_per_kg, 
-- 			quantity_kg, 
-- 			TO_CHAR(price_per_kg * quantity_kg, 'L999,999.99') AS "Potential Revenue"
-- FROM produce;

-- SELECT * 
-- FROM produce
-- WHERE price_per_kg 100;

-- SELECT name, category_id, description 
-- FROM produce
-- WHERE category_id IN ('VEG','FRT');

-- SELECT name, category_id, price_per_kg, COALESCE(description, 'No Description Provided') AS Notes
-- FROM produce
-- WHERE category_id IN ('VEG','FRT')
-- AND price_per_kg BETWEEN 20 AND 100
-- ORDER BY name ASC, price_per_kg DESC;

-- SELECT name, category_id, price_per_kg, COALESCE(description, 'No Description Provided') AS Notes
-- FROM produce
-- WHERE category_id IN ('VEG','FRT')
-- LIMIT 10; -- Limits rows to number of rows

SELECT id, name, category_id, price_per_kg, COALESCE(description, 'No Description Provided') AS Notes
FROM produce
LIMIT 10 -- Limits rows to number of rows
OFFSET 10 -- Skip first 10
