INSERT INTO sales_clean
SELECT
    CAST(row_id AS INTEGER) AS row_id,
    order_id,

    TO_DATE(order_date,'MM/DD/YYYY') AS order_date,
    TO_DATE(ship_date,'MM/DD/YYYY') AS ship_date,

    ship_mode,

    customer_id,
    customer_name,
    segment,

    country,
    city,
    state_name,

    CAST(postal_code AS INTEGER) AS postal_code,

    region,

    product_id,
    category,
    sub_category,
    product_name,

    CAST(sales AS NUMERIC(12,2)) AS sales,
    CAST(quantity AS INTEGER) AS quantity,
    CAST(discount AS NUMERIC(5,2)) AS discount,
    CAST(profit AS NUMERIC(12,2)) AS profit

FROM sales_staging;