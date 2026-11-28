-- Basic sales analysis queries.
-- Create the ecommerce_sales table before running these queries.

-- 1. Check the data.
SELECT *
FROM ecommerce_sales
LIMIT 10;

-- 2. Total revenue.
SELECT ROUND(SUM(Revenue), 2) AS total_revenue
FROM ecommerce_sales;

-- 3. Total number of orders.
SELECT COUNT(DISTINCT Order_ID) AS total_orders
FROM ecommerce_sales;

-- 4. Revenue by platform.
SELECT
    Platform,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM ecommerce_sales
GROUP BY Platform
ORDER BY total_revenue DESC;

-- 5. Revenue by product.
SELECT
    Product,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM ecommerce_sales
GROUP BY Product
ORDER BY total_revenue DESC;

-- 6. Quantity sold by product.
SELECT
    Product,
    SUM(Quantity) AS units_sold
FROM ecommerce_sales
GROUP BY Product
ORDER BY units_sold DESC;

-- 7. Average order value.
SELECT
    ROUND(SUM(Revenue) / COUNT(DISTINCT Order_ID), 2) AS average_order_value
FROM ecommerce_sales;

-- 8. Revenue by country.
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM ecommerce_sales
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;

-- 9. Monthly revenue.
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue
FROM ecommerce_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY sales_month;

-- 10. Platforms with revenue above 3 million.
SELECT
    Platform,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM ecommerce_sales
GROUP BY Platform
HAVING SUM(Revenue) > 3000000
ORDER BY total_revenue DESC;
