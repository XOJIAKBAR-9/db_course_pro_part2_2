/*
Business Question 3: What is the 7-day moving average of total state-wide liquor sales?

Business Relevance: Daily sales fluctuate wildly due to weekends and holidays. A 7-day moving average smooths out this volatility, allowing management to see the actual underlying trends in consumer demand.

Logic & Considerations:
- Aggregates total sales by day.
- Uses the AVG() window function paired with a window frame: ROWS BETWEEN 6 PRECEDING AND CURRENT ROW.
- This creates a rolling 7-day average.
*/

WITH DailyTotal AS (
    SELECT
        d.full_date,
        SUM(f.sale_dollars) AS total_daily_sales
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    GROUP BY d.full_date
)
SELECT
    full_date,
    total_daily_sales,
    ROUND(AVG(total_daily_sales) OVER(
        ORDER BY full_date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_7_day
FROM DailyTotal
ORDER BY full_date;