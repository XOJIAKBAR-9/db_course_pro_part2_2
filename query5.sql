/*
Business Question 5: What is the sales gap between a top-selling product and its immediate competitor within the same category?

Business Relevance: Highlights market dominance. If a #1 ranked product has a massive sales gap over the #2 product, it is a highly critical item for inventory management. If the gap is small, consumers are easily substituting.

Logic & Considerations:
- Groups total sales by category and product.
- Uses RANK() to order products within their category.
- Uses LEAD() to pull the sales volume of the product ranked immediately below it, allowing for a dynamic row-to-row calculation of the sales gap.
- Filters for only the top 5 items per category to keep insights actionable.
*/

WITH ProductSales AS (
    SELECT
        p.category_name,
        p.item_description,
        SUM(f.sale_dollars) AS total_sales
    FROM fact_sales f
    JOIN dim_product p ON f.product_key = p.product_key
    WHERE p.category_name IS NOT NULL
    GROUP BY p.category_name, p.item_description
),
RankedProducts AS (
    SELECT
        category_name,
        item_description,
        total_sales,
        RANK() OVER(PARTITION BY category_name ORDER BY total_sales DESC) AS product_rank,
        LEAD(total_sales) OVER(PARTITION BY category_name ORDER BY total_sales DESC) AS next_product_sales
    FROM ProductSales
)
SELECT
    category_name,
    product_rank,
    item_description,
    total_sales,
    next_product_sales,
    (total_sales - next_product_sales) AS sales_gap_to_next
FROM RankedProducts
WHERE product_rank <= 5
ORDER BY category_name, product_rank;