-- ALTER TABLE farmers
-- ADD province_id VARCHAR(3) NOT NULL REFERENCES provinces(id);

-- ALTER TABLE farmers
-- ADD founded DATE;

-- ALTER TABLE farmers
-- DROP COLUMN founded;

-- ALTER TABLE farmers
-- ALTER COLUMN rating TYPE DECIMAL(2,1),
-- ADD CONSTRAINT check_rating
-- CHECK(rating between 0 AND 10);

-- ALTER TABLE farmers
-- RENAME COLUMN full_name TO name;

-- ALTER TABLE buyers
-- ADD COLUMN buyer_type VARCHAR(3) NOT NULL REFERENCES buyer_type(id);