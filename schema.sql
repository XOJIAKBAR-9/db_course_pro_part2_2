-- 0. Clean up any broken leftover tables
DROP TABLE IF EXISTS fact_sales CASCADE;
DROP TABLE IF EXISTS dim_product CASCADE;
DROP TABLE IF EXISTS dim_store CASCADE;
DROP TABLE IF EXISTS dim_date CASCADE;

-- 1. Create Dimension: dim_date
CREATE TABLE dim_date (
    date_key SERIAL PRIMARY KEY,
    full_date DATE UNIQUE NOT NULL,
    year SMALLINT NOT NULL,
    month SMALLINT NOT NULL,
    quarter SMALLINT NOT NULL,
    day_of_week VARCHAR(15) NOT NULL
);

-- 2. Create Dimension: dim_store
CREATE TABLE dim_store (
    store_key SERIAL PRIMARY KEY,
    store_id INTEGER NOT NULL UNIQUE,
    store_name VARCHAR(150) NOT NULL,
    address VARCHAR(200),
    zip_code CHAR(5),
    city_name VARCHAR(100),
    county_name VARCHAR(100),
    geo_location VARCHAR(100)
);

-- 3. Create Dimension: dim_product
CREATE TABLE dim_product (
    product_key SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL UNIQUE,
    item_description VARCHAR(200) NOT NULL,
    bottle_volume_ml SMALLINT NOT NULL,
    pack SMALLINT NOT NULL,
    category_id NUMERIC(10,1),
    category_name VARCHAR(150),
    vendor_id INTEGER,
    vendor_name VARCHAR(150)
);

-- 4. Create Fact: fact_sales
CREATE TABLE fact_sales (
    sales_key SERIAL PRIMARY KEY,
    date_key INTEGER NOT NULL REFERENCES dim_date(date_key),
    store_key INTEGER NOT NULL REFERENCES dim_store(store_key),
    product_key INTEGER NOT NULL REFERENCES dim_product(product_key),
    invoice_id VARCHAR(20) NOT NULL,
    line_id INTEGER NOT NULL,
    bottles_sold SMALLINT NOT NULL CHECK (bottles_sold >= 0),
    sale_dollars NUMERIC(10,2) NOT NULL CHECK (sale_dollars >= 0),
    volume_sold_liters NUMERIC(8,3),
    volume_sold_gallons NUMERIC(8,3),
    state_bottle_cost NUMERIC(8,2) NOT NULL,
    state_bottle_retail NUMERIC(8,2) NOT NULL
);