-- Create staging table

CREATE TABLE sales_staging (
row_id TEXT,
order_id TEXT,
order_date TEXT,
ship_date TEXT,
ship_mode TEXT,
customer_id TEXT,
customer_name TEXT,
segment TEXT,
country TEXT,
city TEXT,
state_name TEXT,
postal_code TEXT,
region TEXT,
product_id TEXT,
category TEXT,
sub_category TEXT,
product_name TEXT,
sales TEXT,
quantity TEXT,
discount TEXT,
profit TEXT
);

-- Create cleaned table

CREATE TABLE sales_clean (
row_id INTEGER,
order_id TEXT,
order_date DATE,
ship_date DATE,
ship_mode TEXT,
customer_id TEXT,
customer_name TEXT,
segment TEXT,
country TEXT,
city TEXT,
state_name TEXT,
postal_code INTEGER,
region TEXT,
product_id TEXT,
category TEXT,
sub_category TEXT,
product_name TEXT,
sales NUMERIC(12,2),
quantity INTEGER,
discount NUMERIC(5,2),
profit NUMERIC(12,2)
);
q