CREATE VIEW vw_sales_summary AS
SELECT
    ROUND(SUM(sales),2) AS total_revenue,
    ROUND(SUM(profit),2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        SUM(profit)*100/SUM(sales),
        2
    ) AS profit_margin_pct
FROM fact_sales;


CREATE VIEW vw_region_analysis AS
SELECT
    region,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM fact_sales
GROUP BY region;


CREATE VIEW vw_customer_segment AS
SELECT
    c.segment,

    ROUND(SUM(f.sales),2) AS revenue,
    ROUND(SUM(f.profit),2) AS profit,

    COUNT(DISTINCT f.customer_id) AS customers

FROM fact_sales f
JOIN dim_customer c
ON f.customer_id = c.customer_id

GROUP BY c.segment;


CREATE VIEW vw_discount_analysis AS
SELECT
    CASE
        WHEN discount <= 0.20 THEN '0-20%'
        ELSE 'Above 20%'
    END AS discount_group,

    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit

FROM fact_sales

GROUP BY
    CASE
        WHEN discount <= 0.20 THEN '0-20%'
        ELSE 'Above 20%'
    END;


CREATE VIEW vw_yearly_trend AS
SELECT
    EXTRACT(YEAR FROM date_id) AS year,

    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit

FROM fact_sales

GROUP BY year
ORDER BY year;


CREATE VIEW vw_product_analysis AS
SELECT
    p.category,
    p.sub_category,
    p.product_name,

    ROUND(SUM(f.sales),2) AS revenue,
    ROUND(SUM(f.profit),2) AS profit,
    SUM(f.quantity) AS quantity_sold

FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id

GROUP BY
    p.category,
    p.sub_category,
    p.product_name;