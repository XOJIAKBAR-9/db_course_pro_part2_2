-- 0. Clear out old attempts to prevent duplicate errors
TRUNCATE TABLE fact_sales, dim_product, dim_store, dim_date RESTART IDENTITY CASCADE;

-- 1. Populate dim_date
INSERT INTO dim_date (full_date, year, month, quarter, day_of_week)
SELECT DISTINCT 
    date,
    CAST(EXTRACT(YEAR FROM date) AS SMALLINT),
    CAST(EXTRACT(MONTH FROM date) AS SMALLINT),
    CAST(EXTRACT(QUARTER FROM date) AS SMALLINT),
    TO_CHAR(date, 'Day')
FROM Sales
WHERE date IS NOT NULL;

-- 2. Populate dim_store (With ZIP code trimming to fix the length error)
INSERT INTO dim_store (store_id, store_name, address, zip_code, city_name, county_name, geo_location)
SELECT DISTINCT
    s.store_number, 
    s.store_name, 
    s.address, 
    CAST(LEFT(CAST(s.zip_code AS VARCHAR), 5) AS CHAR(5)), -- Trims messy ZIPs down to 5 chars
    s.city, 
    c.county, 
    s.store_location
FROM Store s
LEFT JOIN County c ON s.county_id = c.county_id;

-- 3. Populate dim_product
INSERT INTO dim_product (product_id, item_description, bottle_volume_ml, pack, category_id, category_name, vendor_id, vendor_name)
SELECT DISTINCT
    i.item_number, 
    i.item_description, 
    i.bottle_volume_ml, 
    i.pack, 
    c.category_number, 
    c.category_name, 
    v.vendor_number, 
    v.vendor_name
FROM Item i
LEFT JOIN Category c ON i.category_id = c.category_id
LEFT JOIN Vendor v ON i.vendor_id = v.vendor_id;

-- 4. Populate fact_sales
INSERT INTO fact_sales (
    date_key, store_key, product_key, invoice_id, line_id, 
    bottles_sold, sale_dollars, volume_sold_liters, volume_sold_gallons, 
    state_bottle_cost, state_bottle_retail
)
SELECT 
    dd.date_key,
    ds.store_key,
    dp.product_key,
    sl.invoice_and_item_number, 
    sl.sales_id,                
    sl.bottles_sold,
    sl.sale_dollars,
    sl.volume_sold_liters,
    sl.volume_sold_gallons,
    i.state_bottle_cost,
    i.state_bottle_retail
FROM Sales sl
JOIN dim_date dd ON sl.date = dd.full_date
JOIN Store s ON sl.store_id = s.store_id
JOIN dim_store ds ON s.store_number = ds.store_id
JOIN Item i ON sl.item_id = i.item_id
JOIN dim_product dp ON i.item_number = dp.product_id;