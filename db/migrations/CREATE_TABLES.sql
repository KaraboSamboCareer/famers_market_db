-- -----------------------------------------
-- LOOK-UP TABLES
-- -----------------------------------------
DROP TABLE IF EXISTS provinces
CREATE TABLE IF NOT EXISTS provinces(
	id VARCHAR(3) PRIMARY KEY CHECK(LENGTH(id) > 1),
	name VARCHAR(150) NOT NULL
);


DROP TABLE IF EXISTS categories
CREATE TABLE IF NOT EXISTS categories(
	id CHAR(3) PRIMARY KEY,
	name VARCHAR(150) NOT NULL
);

DROP TABLE IF EXISTS order_statuses
CREATE TABLE IF NOT EXISTS order_statuses(
	id CHAR(3) PRIMARY KEY,
	name VARCHAR(150) NOT NULL
);

DROP TABLE IF EXISTS buyer_types
CREATE TABLE IF NOT EXISTS buyer_types(
	id CHAR(3) PRIMARY KEY,
	name VARCHAR(150) NOT NULL
);



-- -----------------------------------------
-- ENTITY TABLES
-- -----------------------------------------

DROP TABLE IF EXISTS farmers;
CREATE TABLE IF NOT EXISTS farmers(
	id SERIAL PRIMARY KEY,
	name VARCHAR(150) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	phone_number CHAR(10) NOT NULL,
	farm_name VARCHAR(200) NOT NULL,
	location VARCHAR(200) NOT NULL,
	province_id VARCHAR(3) NOT NULL REFERENCES provinces(id),
	rating NUMERIC(3,2) DEFAULT 0.0 CHECK (rating BETWEEN 0 AND 10),
	is_verified BOOLEAN DEFAULT FALSE NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


DROP TABLE IF EXISTS produce;
CREATE TABLE IF NOT EXISTS produce(
	id SERIAL PRIMARY KEY,
	farmer_id INT NOT NULL,
	name VARCHAR(200) NOT NULL, 
	category_id VARCHAR(3) NOT NULL,
	price_per_kg NUMERIC(10,2) NOT NULL,
	quantity_kg NUMERIC(10,2) NOT NULL DEFAULT 1,
	is_available BOOLEAN NOT NULL DEFAULT TRUE,
	harvest_date DATE NOT NULL,
	date_listed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	description VARCHAR(500),
	CONSTRAINT fk_produce_farmer FOREIGN KEY (farmer_id) REFERENCES farmers(id),
	CONSTRAINT fk_produce_category FOREIGN KEY (category_id) REFERENCES categories(id),
	CONSTRAINT ch_name_minimum CHECK (LENGTH(name) >= 3),
	CONSTRAINT ch_price_greater_than_zero CHECK (price_per_kg >= 0),
	CONSTRAINT ch_quantity_greater_than_zero CHECK (quantity_kg >= 0)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE IF NOT EXISTS orders(
	order_id SERIAL PRIMARY KEY,
	buyer_id INT NOT NULL References buyers(id),
	listing_id INT NOT NULL REFERENCES produce(id),
	quantity_ordered NUMERIC(10, 2) NOT NULL CHECK (quantity_ordered > 0),
	total_price NUMERIC(10, 2) NOT NULL,
	status_id VARCHAR(3) NOT NULL REFERENCES order_status(id),
	order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	collection_date TIMESTAMP,
	notes VARCHAR(500),
);

DROP TABLE IF EXISTS reviews;
CREATE TABLE IF NOT EXISTS reviews(
	review_id SERIAL PRIMARY KEY,
	order_id INT NOT NULL UNIQUE REFERENCES orders(order_id),
	buyer_id INT NOT NULL References buyers(id),
	farmer_id INT NOT NULL REFERENCES farmers(id),
	rating NUMERIC(2, 1) NOT NULL DEFAULT 0 CHECK(rating BETWEEN 1 AND 5),
	date_posted TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	comment VARCHAR(1000),
);

DROP TABLE IF EXISTS price_history;
CREATE TABLE IF NOT EXISTS price_history(
	history_id SERIAL PRIMARY KEY,
	listing_id INT NOT NULL REFERENCES produce(id),
	old_price NUMERIC(10, 2) NOT NULL,
	new_price NUMERIC(10, 2) NOT NULL,
	changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	changed_by VARCHAR(150)
);
















