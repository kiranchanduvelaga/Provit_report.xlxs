-- queries_task3.sql
-- Dataset: Superstore-like orders (train.csv)
-- Target: MySQL 8+ (MySQL Workbench)

/* 1) Create schema + table with appropriate data types */
CREATE SCHEMA IF NOT EXISTS superstore;
USE superstore;

DROP TABLE IF EXISTS orders_train;

CREATE TABLE orders_train (
  row_id INT NOT NULL,
  order_id VARCHAR(20) NOT NULL,
  order_date DATE NOT NULL,
  ship_date DATE NOT NULL,
  ship_mode VARCHAR(20) NOT NULL,
  customer_id VARCHAR(12) NOT NULL,
  customer_name VARCHAR(60) NOT NULL,
  segment VARCHAR(20) NOT NULL,
  country VARCHAR(30) NOT NULL,
  city VARCHAR(40) NOT NULL,
  state VARCHAR(30) NOT NULL,
  postal_code INT NULL,
  region VARCHAR(10) NOT NULL,
  product_id VARCHAR(20) NOT NULL,
  category VARCHAR(20) NOT NULL,
  sub_category VARCHAR(30) NOT NULL,
  product_name VARCHAR(150) NOT NULL,
  sales DECIMAL(12,4) NOT NULL,
  PRIMARY KEY (row_id),
  KEY idx_order_date (order_date),
  KEY idx_category (category),
  KEY idx_region (region),
  KEY idx_customer_name (customer_name)
);

/* 2) Import CSV
   MySQL Workbench route
   - Right click schema superstore -> Table Data Import Wizard
   - Select train.csv
   - Choose Existing Table: orders_train
   - Configure column mapping
   - IMPORTANT: Set date format to DD/MM/YYYY OR import to staging table as text then STR_TO_DATE

   If using LOAD DATA (fast, optional):
   (Adjust path to your local machine)
*/
-- LOAD DATA LOCAL INFILE 'C:/path/to/train.csv'
-- INTO TABLE orders_train
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '
'
-- IGNORE 1 LINES
-- (row_id, order_id, @order_date, @ship_date, ship_mode, customer_id, customer_name, segment,
--  country, city, state, postal_code, region, product_id, category, sub_category, product_name, sales)
-- SET
--   order_date = STR_TO_DATE(@order_date, '%d/%m/%Y'),
--   ship_date = STR_TO_DATE(@ship_date, '%d/%m/%Y');

/* 3) Basic SELECTs + record count verification */
SELECT * FROM orders_train LIMIT 10;

SELECT COUNT(*) AS sql_row_count FROM orders_train;
-- Expected CSV row count: 9800;

/* 4) Filtering (WHERE) and sorting (ORDER BY) */
SELECT row_id, order_id, order_date, category, sub_category, product_name, sales
FROM orders_train
WHERE category = 'Technology'
ORDER BY sales DESC
LIMIT 10;

/* 5) Aggregations (SUM/AVG/COUNT) grouped by category and region */
SELECT category,
       COUNT(*) AS order_lines,
       SUM(sales) AS total_sales,
       AVG(sales) AS avg_sales
FROM orders_train
GROUP BY category
ORDER BY total_sales DESC;

SELECT region,
       COUNT(*) AS order_lines,
       SUM(sales) AS total_sales,
       AVG(sales) AS avg_sales
FROM orders_train
GROUP BY region
ORDER BY total_sales DESC;

SELECT category,
       region,
       COUNT(*) AS order_lines,
       SUM(sales) AS total_sales
FROM orders_train
GROUP BY category, region
ORDER BY total_sales DESC;

/* 6) HAVING clause example */
SELECT category,
       SUM(sales) AS total_sales
FROM orders_train
GROUP BY category
HAVING SUM(sales) > 100000
ORDER BY total_sales DESC;

/* 7) BETWEEN for date ranges + LIKE for pattern search */
-- Monthly sales report example: November 2017
SELECT DATE_FORMAT(order_date, '%Y-%m') AS year_month,
       SUM(sales) AS total_sales
FROM orders_train
WHERE order_date BETWEEN '2017-11-01' AND '2017-11-30'
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

-- Customer name pattern search
SELECT DISTINCT customer_name
FROM orders_train
WHERE customer_name LIKE '%Smith%'
ORDER BY customer_name;

/* 8) Export query results to CSV (MySQL Workbench)
   Run the query (e.g. category-region summary), then in the Result Grid
   - Click Export icon OR right click grid -> Export Resultset
   - Choose CSV, save as sales_summary.csv
*/

/* Query used for sales_summary.csv */
SELECT category,
       region,
       COUNT(*) AS order_lines,
       SUM(sales) AS total_sales,
       AVG(sales) AS avg_sales
FROM orders_train
GROUP BY category, region
ORDER BY total_sales DESC;
