-- Customer Dimension

CREATE TABLE dim_customer AS
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM sales_clean;

-- Product Dimension

CREATE TABLE dim_product AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM sales_clean;

-- Region Dimension

CREATE TABLE dim_region AS
SELECT DISTINCT
    city,
    state_name,
    region
FROM sales_clean;

-- Date Dimension

CREATE TABLE dim_date AS
SELECT DISTINCT
    order_date AS date_id,

    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    TO_CHAR(order_date,'Month') AS month_name,
    EXTRACT(QUARTER FROM order_date) AS quarter

FROM sales_clean;

-- Fact Table

CREATE TABLE fact_sales AS
SELECT

    row_id,
    order_id,

    order_date AS date_id,

    customer_id,
    product_id,

    city,
    state_name,
    region,

    sales,
    quantity,
    discount,
    profit

FROM sales_clean;