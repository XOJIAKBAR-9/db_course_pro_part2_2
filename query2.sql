/*
Business Question 2: How does the cumulative revenue for our top 5 most profitable stores grow throughout the recorded period?

Business Relevance: Tracking the running total of revenue helps the business forecast cash flow and observe whether the highest-grossing stores maintain steady growth or experience revenue plateaus.

Logic & Considerations:
- Filters for the 5 stores with the highest historical total revenue.
- Calculates daily sales per store.
- Uses the SUM() window function with an ORDER BY clause (without a partition frame limit) to calculate a cumulative running total.
*/

WITH TopStores AS (
    SELECT s.store_name
    FROM dim_store s
    JOIN fact_sales f ON s.store_key = f.store_key
    GROUP BY s.store_name
    ORDER BY SUM(f.sale_dollars) DESC
    LIMIT 5
),
StoreDaily AS (
    SELECT
        d.full_date,
        s.store_name,
        SUM(f.sale_dollars) AS daily_sales
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    JOIN dim_store s ON f.store_key = s.store_key
    WHERE s.store_name IN (SELECT store_name FROM TopStores)
    GROUP BY d.full_date, s.store_name
)
SELECT
    full_date,
    store_name,
    daily_sales,
    SUM(daily_sales) OVER(PARTITION BY store_name ORDER BY full_date) AS cumulative_sales
FROM StoreDaily
ORDER BY store_name, full_date;