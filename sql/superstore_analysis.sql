
-- =========================================
-- PROJECT 1: SALES TREND VISUALIZATION
-- =========================================

CREATE DATABASE IF NOT EXISTS superstore_db;

USE superstore_db;

-- 1. Create table

CREATE TABLE IF NOT EXISTS superstore_sales (
    row_id INT,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(30),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,4)
);

-- 2. Total sales, profit and quantity

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore_sales;

-- 3. Monthly sales trend

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- 4. Yearly sales

SELECT
    YEAR(order_date) AS year,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY YEAR(order_date)
ORDER BY year;

-- 5. Sales by category

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 6. Sales by region

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 7. Top 10 products by sales

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Profit by sub-category

SELECT
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 9. Sales by customer segment

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 10. Discount impact on profit

SELECT
    discount,
    ROUND(AVG(profit), 2) AS average_profit,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY discount
ORDER BY discount;

-- 11. Loss-making sub-categories

SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- 12. Average order value

SELECT
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2)
    AS average_order_value
FROM superstore_sales;

-- 13. Shipping mode analysis

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY ship_mode
ORDER BY total_orders DESC;
