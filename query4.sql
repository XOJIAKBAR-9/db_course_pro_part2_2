/*
Business Question 4: What is the month-over-month (MoM) revenue growth for the state's top 5 distributors/vendors?

Business Relevance: Evaluates vendor performance and dependency. If a major supplier shows consistent negative MoM growth, the state may need to diversify its sourcing.

Logic & Considerations:
- Isolates the top 5 vendors by historical volume.
- Groups sales by year and month.
- Utilizes LAG() to retrieve the previous month's total sales per vendor to calculate the precise percentage change.
*/

WITH TopVendors AS (
    SELECT p.vendor_name
    FROM dim_product p
    JOIN fact_sales f ON p.product_key = f.product_key
    WHERE p.vendor_name IS NOT NULL
    GROUP BY p.vendor_name
    ORDER BY SUM(f.sale_dollars) DESC
    LIMIT 5
),
VendorMonthly AS (
    SELECT
        d.year,
        d.month,
        p.vendor_name,
        SUM(f.sale_dollars) AS monthly_sales
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    JOIN dim_product p ON f.product_key = p.product_key
    WHERE p.vendor_name IN (SELECT vendor_name FROM TopVendors)
    GROUP BY d.year, d.month, p.vendor_name
)
SELECT
    year,
    month,
    vendor_name,
    monthly_sales,
    LAG(monthly_sales) OVER(PARTITION BY vendor_name ORDER BY year, month) AS prev_month_sales,
    ROUND((monthly_sales - LAG(monthly_sales) OVER(PARTITION BY vendor_name ORDER BY year, month)) / 
    NULLIF(LAG(monthly_sales) OVER(PARTITION BY vendor_name ORDER BY year, month), 0) * 100, 2) AS mom_growth_pct
FROM VendorMonthly
ORDER BY vendor_name, year, month;