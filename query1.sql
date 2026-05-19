/*
Business Question 1: What are the top 3 selling product categories each quarter, and how does their revenue compare to their own performance in the previous quarter?

Business Relevance: Identifies consistently strong product categories while tracking their quarter-over-quarter (QoQ) momentum to inform seasonal purchasing decisions.

Logic & Considerations:
- Joins the fact table to the date and product dimensions.
- Uses RANK() partitioned by year/quarter to isolate the top 3 categories.
- Uses LAG() partitioned by category to fetch the previous quarter's sales for direct comparison.
- Calculates a percentage growth metric.
*/

WITH CategoryQuarterly AS (
    SELECT
        d.year,
        d.quarter,
        p.category_name,
        SUM(f.sale_dollars) AS total_sales
    FROM fact_sales f
    JOIN dim_date d ON f.date_key = d.date_key
    JOIN dim_product p ON f.product_key = p.product_key
    WHERE p.category_name IS NOT NULL
    GROUP BY d.year, d.quarter, p.category_name
),
RankedCategories AS (
    SELECT
        year,
        quarter,
        category_name,
        total_sales,
        RANK() OVER(PARTITION BY year, quarter ORDER BY total_sales DESC) as category_rank,
        LAG(total_sales) OVER(PARTITION BY category_name ORDER BY year, quarter) as prev_quarter_sales
    FROM CategoryQuarterly
)
SELECT
    year,
    quarter,
    category_rank,
    category_name,
    total_sales,
    prev_quarter_sales,
    ROUND((total_sales - prev_quarter_sales) / NULLIF(prev_quarter_sales, 0) * 100, 2) AS pct_growth
FROM RankedCategories
WHERE category_rank <= 3
ORDER BY year, quarter, category_rank;