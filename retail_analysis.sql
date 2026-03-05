CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    region VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100));

CREATE TABLE IF NOT EXISTS products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    sub_category VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(50),
    order_date DATE,
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,2),

    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS shipping (
    order_id VARCHAR(50),
    ship_mode VARCHAR(50),
    shipping_cost DECIMAL(10,2),
    order_priority VARCHAR(50),
    shipping_date DATE,

    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

SELECT * FROM customers LIMIT 10;
SELECT * FROM orders LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT * FROM shipping LIMIT 10;

-- PHASE 1 — Executive Overview (High-Level KPIs)

--  Total Revenue
SELECT SUM(sales) AS total_revenue
FROM orders;
--  Total Profit
SELECT SUM(profit) AS total_profit
FROM orders;
--  Profit Margin
SELECT SUM(profit)/SUM(sales) AS profit_margin
FROM orders;
--  Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
-- Average Order Value
SELECT SUM(sales) / COUNT(DISTINCT order_id) AS avg_order_value
FROM orders;

-- PHASE 2 — Time-Based Analysis (Growth Trend)

--  Yearly Sales Trend
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(sales) AS yearly_sales,
    SUM(profit) AS yearly_profit
FROM orders 
GROUP BY year
ORDER BY year;

--  Monthly Sales Trend
SELECT 
    EXTRACT(MONTH FROM order_date)AS month,
    SUM(sales) AS monthly_sales
FROM orders 
GROUP BY month
ORDER BY month;

-- PHASE 3 — Product Performance Analysis

-- Category Performance
SELECT 
    p.category,
    SUM(o.sales) AS total_sales,
    SUM(o.profit) AS total_profit,
    SUM(o.profit)/SUM(o.sales) AS profit_margin
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Top 10 Products by Sales
SELECT 
    p.product_name,
    SUM(o.sales) AS total_sales
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Products Causing Loss
SELECT 
    p.product_name,
    SUM(o.profit) AS total_profit
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM(o.profit) < 0
ORDER BY total_profit;


-- PHASE 4 — Customer Analysis
-- Top 10 Customers
SELECT 
    c.customer_name,
    SUM(o.sales) AS total_sales,
    SUM(o.profit) AS total_profit
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Segment Performance
SELECT 
    c.segment,
    SUM(o.sales) AS total_sales,
    SUM(o.profit) AS total_profit
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.segment;

-- PHASE 5 — Regional / Market Analysis
-- Sales by Region
SELECT 
    c.region,
    SUM(o.sales) AS total_sales,
    SUM(o.profit) AS total_profit
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

-- Most Profitable Category per Region
SELECT * FROM (
    SELECT c.region, p.category,
    SUM(o.profit) AS total_profit,
    RANK() OVER (PARTITION BY c.region ORDER BY SUM(o.profit) DESC) AS profit_rank
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id  
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.region, p.category
) AS ranked
WHERE profit_rank = 1;


-- PHASE 6 — Discount Impact Analysis (Very Impressive)

SELECT 
    ROUND(discount,1) AS discount_level,
    AVG(profit) AS avg_profit
FROM orders
GROUP BY discount_level
ORDER BY discount_level;