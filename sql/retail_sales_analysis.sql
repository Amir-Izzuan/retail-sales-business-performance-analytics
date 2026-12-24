/*
=========================================================
PROJECT: Retail Sales & Business Performance Analytics
DATABASE: retail_analytics
TABLE: orders
PURPOSE: Analyse retail sales, profitability and customer
         purchasing behaviour.
=========================================================
*/


-- =======================================================
-- 1. OVERALL BUSINESS PERFORMANCE
-- =======================================================

-- 1.1 Total Revenue, Total Profit and Overall Profit Margin

SELECT
	SUM(sales) AS total_revenue,
	SUM(profit) AS total_profit,
	ROUND(
		(SUM(profit) / SUM(sales)) * 100, 2
	) AS profit_margin
FROM orders;

-- =======================================================
-- 2. PRODUCT AND CATEGORY PERFORMANCE
-- =======================================================

-- 2.1 Revenue and Profit by Category

SELECT
    category,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;

-- 2.2 Top 10 Most Profitable Products

SELECT
    product_id,
    product_name,
    category,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit
FROM orders
GROUP BY
    product_id,
    product_name,
    category
ORDER BY total_profit DESC
LIMIT 10; 

-- 2.3 Top 10 Least Profitable Products

SELECT
    product_id,
    product_name,
    category,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit
FROM orders
GROUP BY
    product_id,
    product_name,
    category
ORDER BY total_profit ASC
LIMIT 10;

-- =======================================================
-- 3. REGIONAL PERFORMANCE
-- =======================================================

-- 3.1 Revenue and Profit by Region

SELECT
    region,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY region
ORDER BY total_revenue DESC;


-- 3.2 Profitability by Category within Each Region

SELECT
    region,
    category,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY
    region,
    category
ORDER BY
    region,
	total_profit DESC;

-- =======================================================
-- 4. SALES TRENDS AND TIME ANALYSIS
-- =======================================================

-- 4.1 Yearly Revenue and Profit

SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY sales_year
ORDER BY sales_year;

-- 4.2 Monthly Revenue and Profit

SELECT
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit
FROM orders
GROUP BY sales_month
ORDER BY sales_month ASC;

-- 4.3 Year-over-Year Revenue Growth

WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS sales_year,
        SUM(sales) AS total_revenue
    FROM orders
    GROUP BY sales_year
),
yearly_comparison AS (
    SELECT
        sales_year,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue
    FROM yearly_sales
)
SELECT
    sales_year,
    total_revenue,
    previous_year_revenue,
    ROUND(
        ((total_revenue - previous_year_revenue)
        / previous_year_revenue) * 100, 2
    ) AS revenue_growth_percentage
FROM yearly_comparison
ORDER BY sales_year ASC;

-- =======================================================
-- 5. CUSTOMER ANALYSIS
-- =======================================================

-- 5.1 Total Spending by Customer

SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS number_of_orders,
    SUM(sales) AS total_spending,
    SUM(profit) AS total_profit
FROM orders
GROUP BY
    customer_id,
    customer_name
ORDER BY total_spending DESC;

-- 5.2 Customer Segmentation

WITH customer_spending AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_spending
    FROM orders
    GROUP BY
        customer_id,
        customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending,
    CASE
        WHEN total_spending > 5000 THEN 'High Value'
        WHEN total_spending >= 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer_spending
ORDER BY total_spending DESC;

-- 5.3 Customer Segment Distribution

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(sales) AS total_spending
    FROM orders
    GROUP BY customer_id
),
customer_segments AS (
    SELECT
        customer_id,
        total_spending,
        CASE
            WHEN total_spending > 5000 THEN 'High Value'
            WHEN total_spending >= 2000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_segment
    FROM customer_spending
)
SELECT
    customer_segment,
    COUNT(*) AS number_of_customers
FROM customer_segments
GROUP BY customer_segment
ORDER BY number_of_customers DESC;

-- =======================================================
-- 6. DISCOUNT AND PROFITABILITY ANALYSIS
-- =======================================================

-- 6.1 Revenue and Profit by Discount Level

SELECT
    discount,
    COUNT(*) AS number_of_transactions,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY discount
ORDER BY discount ASC;

-- 6.2 Discount and Profitability by Category

SELECT
    category,
    discount,
    COUNT(*) AS number_of_transactions,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100, 2
    ) AS profit_margin
FROM orders
GROUP BY
    category,
    discount
ORDER BY
    category,
    discount ASC;

-- =======================================================
-- 7. DATA VALIDATION
-- =======================================================

-- 7.1 Check Total Records and Missing Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) AS missing_profit
FROM orders;