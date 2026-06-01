-- Total Revenue

SELECT
    ROUND(SUM(sales),2) AS total_revenue
FROM sales_clean;

-- Total Profit

SELECT
    ROUND(SUM(profit),2) AS total_profit
FROM sales_clean;

-- Total Orders

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_clean;

-- Total Customers

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales_clean;

-- Profit Margin

SELECT
    ROUND(
        SUM(profit) * 100 / SUM(sales),
        2
    ) AS profit_margin_pct
FROM sales_clean;

-- Category Analysis

SELECT
    category,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales_clean
GROUP BY category
ORDER BY revenue DESC;

-- Region Analysis

SELECT
    region,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales_clean
GROUP BY region
ORDER BY revenue DESC;

-- Customer Segment Analysis

SELECT
    segment,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit,
    COUNT(DISTINCT customer_id) AS customers
FROM sales_clean
GROUP BY segment
ORDER BY revenue DESC;

-- Yearly Trend

SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales_clean
GROUP BY year
ORDER BY year;

-- Top 10 Products by Revenue

SELECT
    product_name,
    ROUND(SUM(sales),2) AS revenue
FROM sales_clean
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Products by Profit

SELECT
    product_name,
    ROUND(SUM(profit),2) AS profit
FROM sales_clean
GROUP BY product_name
ORDER BY profit DESC
LIMIT 10;