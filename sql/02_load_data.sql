-- Load CSV into staging table

\copy sales_staging
FROM '/Users/prashanth/Documents/superstore_project/dashboard/Sample-Superstore-UTF8.csv'
DELIMITER ','
CSV HEADER
QUOTE '"';