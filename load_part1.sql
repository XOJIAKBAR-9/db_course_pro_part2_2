-- 0. Clean slate for Part 1 Tables
DROP TABLE IF EXISTS Sales CASCADE;
DROP TABLE IF EXISTS Item CASCADE;
DROP TABLE IF EXISTS Store CASCADE;
DROP TABLE IF EXISTS County CASCADE;
DROP TABLE IF EXISTS Category CASCADE;
DROP TABLE IF EXISTS Vendor CASCADE;
DROP TABLE IF EXISTS staging_liquor_sales CASCADE;

-- 1. Build the exact Part 1 Tables
CREATE TABLE Vendor (
    vendor_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    vendor_number INT UNIQUE,
    vendor_name VARCHAR(255)
);

CREATE TABLE Category (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_number NUMERIC UNIQUE,
    category_name VARCHAR(255)
);

CREATE TABLE County (
    county_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    county_number INT UNIQUE,
    county VARCHAR(255)
);

CREATE TABLE Store (
    store_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_number INT UNIQUE,
    store_name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    store_location VARCHAR(255),
    county_id INT,
    CONSTRAINT fk_county FOREIGN KEY (county_id) REFERENCES County(county_id)
);

CREATE TABLE Item (
    item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    item_number INT UNIQUE,
    item_description VARCHAR(255),
    pack INT,
    bottle_volume_ml INT,
    state_bottle_cost NUMERIC,
    state_bottle_retail NUMERIC,
    category_id INT,
    vendor_id INT,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES Category(category_id),
    CONSTRAINT fk_vendor FOREIGN KEY (vendor_id) REFERENCES Vendor(vendor_id)
);

CREATE TABLE Sales (
    sales_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_and_item_number VARCHAR(50) UNIQUE,
    date DATE,
    store_id INT,
    item_id INT,
    bottles_sold INT DEFAULT 1,
    sale_dollars NUMERIC,
    volume_sold_liters NUMERIC,
    volume_sold_gallons NUMERIC,
    gallons_from_liters NUMERIC GENERATED ALWAYS AS (volume_sold_liters * 0.264172) STORED,
    CONSTRAINT fk_store FOREIGN KEY (store_id) REFERENCES Store(store_id),
    CONSTRAINT fk_item FOREIGN KEY (item_id) REFERENCES Item(item_id)
);

-- 2. Build the Staging Table
CREATE TABLE staging_liquor_sales (
    invoice_and_item_number VARCHAR(50),
    date DATE,
    store_number NUMERIC,
    store_name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    store_location VARCHAR(255),
    county_number NUMERIC,
    county VARCHAR(255),
    category NUMERIC,
    category_name VARCHAR(255),
    vendor_number NUMERIC,
    vendor_name VARCHAR(255),
    item_number NUMERIC,
    item_description VARCHAR(255),
    pack NUMERIC,
    bottle_volume_ml NUMERIC,
    state_bottle_cost NUMERIC,
    state_bottle_retail NUMERIC,
    bottles_sold NUMERIC,
    sale_dollars NUMERIC,
    volume_sold_liters NUMERIC,
    volume_sold_gallons NUMERIC
);

-- 3. Load the CSV
\copy staging_liquor_sales FROM 'iowa_liquor_sales.csv' WITH (FORMAT csv, HEADER true);

-- 4. Move data into Part 1 tables safely
INSERT INTO Vendor (vendor_number, vendor_name)
SELECT DISTINCT CAST(vendor_number AS INT), vendor_name 
FROM staging_liquor_sales WHERE vendor_number IS NOT NULL
ON CONFLICT (vendor_number) DO NOTHING;

INSERT INTO Category (category_number, category_name)
SELECT DISTINCT category, category_name 
FROM staging_liquor_sales WHERE category IS NOT NULL
ON CONFLICT (category_number) DO NOTHING;

INSERT INTO County (county_number, county)
SELECT DISTINCT CAST(county_number AS INT), county 
FROM staging_liquor_sales WHERE county_number IS NOT NULL
ON CONFLICT (county_number) DO NOTHING;

INSERT INTO Store (store_number, store_name, address, city, zip_code, store_location, county_id)
SELECT DISTINCT CAST(s.store_number AS INT), s.store_name, s.address, s.city, s.zip_code, s.store_location, c.county_id
FROM staging_liquor_sales s LEFT JOIN County c ON CAST(s.county_number AS INT) = c.county_number
WHERE s.store_number IS NOT NULL
ON CONFLICT (store_number) DO NOTHING;

INSERT INTO Item (item_number, item_description, pack, bottle_volume_ml, state_bottle_cost, state_bottle_retail, category_id, vendor_id)
SELECT DISTINCT CAST(s.item_number AS INT), s.item_description, CAST(s.pack AS INT), CAST(s.bottle_volume_ml AS INT), s.state_bottle_cost, s.state_bottle_retail, c.category_id, v.vendor_id
FROM staging_liquor_sales s
LEFT JOIN Category c ON s.category = c.category_number
LEFT JOIN Vendor v ON CAST(s.vendor_number AS INT) = v.vendor_number
WHERE s.item_number IS NOT NULL 
ON CONFLICT (item_number) DO NOTHING;

INSERT INTO Sales (invoice_and_item_number, date, store_id, item_id, bottles_sold, sale_dollars, volume_sold_liters, volume_sold_gallons)
SELECT DISTINCT s.invoice_and_item_number, s.date, st.store_id, i.item_id, CAST(s.bottles_sold AS INT), s.sale_dollars, s.volume_sold_liters, s.volume_sold_gallons
FROM staging_liquor_sales s
LEFT JOIN Store st ON CAST(s.store_number AS INT) = st.store_number
LEFT JOIN Item i ON CAST(s.item_number AS INT) = i.item_number
WHERE s.invoice_and_item_number IS NOT NULL 
ON CONFLICT (invoice_and_item_number) DO NOTHING;