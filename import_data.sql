-- ============================================================
-- STEP 1: Fix schema (run once to correct the orders primary key)
-- ============================================================
ALTER TABLE shipping DROP CONSTRAINT IF EXISTS shipping_order_id_fkey;
ALTER TABLE orders DROP CONSTRAINT IF EXISTS orders_pkey;
ALTER TABLE orders ADD PRIMARY KEY (order_id, product_id);

-- ============================================================
-- STEP 2: Import CSV data via staging tables
-- CSV files must be in C:\retail_data\
-- Run in PowerShell to copy files there:
--   Copy-Item "C:\Users\diya\OneDrive\เอกสาร\Desktop\Retail_Project\*.csv" "C:\retail_data\"
-- ============================================================

-- Clear existing data first (reverse FK order)
TRUNCATE TABLE shipping, orders, products, customers RESTART IDENTITY CASCADE;

-- ── CUSTOMERS ──────────────────────────────────────────────
CREATE TEMP TABLE customers_staging (LIKE customers);
COPY customers_staging (customer_id, customer_name, segment, region, city, state)
FROM 'C:/retail_data/customers_updated.csv' DELIMITER ',' CSV HEADER;
INSERT INTO customers
SELECT DISTINCT ON (customer_id) * FROM customers_staging;
DROP TABLE customers_staging;

-- ── PRODUCTS ───────────────────────────────────────────────
CREATE TEMP TABLE products_staging (LIKE products);
COPY products_staging (product_id, product_name, category, sub_category)
FROM 'C:/retail_data/products_updated.csv' DELIMITER ',' CSV HEADER;
INSERT INTO products
SELECT DISTINCT ON (product_id) * FROM products_staging;
DROP TABLE products_staging;

-- ── ORDERS ─────────────────────────────────────────────────
CREATE TEMP TABLE orders_staging (LIKE orders);
COPY orders_staging (order_id, order_date, customer_id, product_id, sales, quantity, discount, profit)
FROM 'C:/retail_data/orders.csv' DELIMITER ',' CSV HEADER;
INSERT INTO orders
SELECT DISTINCT ON (order_id, product_id) * FROM orders_staging;
DROP TABLE orders_staging;

-- ── SHIPPING ───────────────────────────────────────────────
CREATE TEMP TABLE shipping_staging (LIKE shipping);
COPY shipping_staging (order_id, ship_mode, shipping_cost, order_priority, shipping_date)
FROM 'C:/retail_data/shipping_updated.csv' DELIMITER ',' CSV HEADER;
INSERT INTO shipping
SELECT DISTINCT ON (order_id) * FROM shipping_staging;
DROP TABLE shipping_staging;

-- ── VERIFY ROW COUNTS ──────────────────────────────────────
SELECT 'customers' AS tbl, COUNT(*) FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'shipping', COUNT(*) FROM shipping;
