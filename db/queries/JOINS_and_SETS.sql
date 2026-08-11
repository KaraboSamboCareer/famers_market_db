-- SELECT p.name, p.price_per_kg, p.description, c.name AS "Category",
-- 	f.name AS "Farmer Name", f.farm_name AS "Farm Name"
-- FROM produce p
-- INNER JOIN farmers f ON p.farmer_id = f.id
-- INNER JOIN categories c ON p.category_id = c.id
-- LIMIT 10;

-- SELECT * from orders LIMIT 10;

-- NAME OF BUYER
-- NAME OF PRODUCT
-- DATE ORDERED

-- SELECT o.order_id, b.full_name AS "Buyer", 
-- 	p.name AS "Product Name", o.quantity_ordered,o.total_price, o.order_date
-- FROM orders o
-- INNER JOIN produce p ON o.listing_id = p.id
-- INNER JOIN buyers b ON o.buyer_id = b.id
-- LIMIT 50;


-- SELECT f.id, f.name, p.id AS "Product ID", p.name AS "Product" 
-- FROM farmers f
-- INNER JOIN produce p ON p.farmer_id = f.id
-- ORDER BY f.id ASC;

SELECT * FROM farmers WHERE email IN
(SELECT email from farmers 
EXCEPT
SELECT email from buyers);

