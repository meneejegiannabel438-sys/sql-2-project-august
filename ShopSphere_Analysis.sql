-- ShopSphere E-Commerce Analysis
-- August SQL Practice Project
-- Database: MySQL
-- Run ShopSphere_Ecommerce_Dataset.sql first, then run this file.

USE shopsphere;

-- =========================================================
-- PART 1: BASIC EXPLORATION
-- =========================================================

-- Q1. How many customers are in the database?
SELECT COUNT(*) AS total_customers
FROM customers;

-- Q2. How many products are available?
SELECT COUNT(*) AS total_products
FROM products;

-- Q3. How many orders have been placed?
SELECT COUNT(*) AS total_orders
FROM orders;

-- Q4. What product categories are available?
SELECT DISTINCT category
FROM products
ORDER BY category;

-- Q5. Which countries do customers come from?
SELECT DISTINCT country
FROM customers
ORDER BY country;


-- =========================================================
-- PART 2: PRODUCT ANALYSIS
-- =========================================================

-- Q6. How many products are in each category?
SELECT
    category,
    COUNT(*) AS number_of_products
FROM products
GROUP BY category
ORDER BY number_of_products DESC, category;

-- Q7. How many units have been sold in total?
SELECT SUM(quantity) AS total_units_sold
FROM order_items;

-- Q8. Which products have the highest unit sales?
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, p.product_name;


-- =========================================================
-- PART 3: CUSTOMER ANALYSIS
-- =========================================================

-- Q9. How many orders has each customer placed?
SELECT
    c.customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY number_of_orders DESC, c.customer_name;

-- Q10. Which customers have placed the most orders?
SELECT
    c.customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY number_of_orders DESC, c.customer_name;

-- Q11. Which customers have not placed any orders?
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_name;


-- =========================================================
-- PART 4: JOIN PRACTICE
-- =========================================================

-- Q12. Which customers are associated with each order?
SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- Q13. Which products were included in each order, and in what quantity?
SELECT
    o.order_id,
    p.product_name,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
ORDER BY o.order_id, p.product_name;

-- Q14. What are the product names and their categories?
SELECT
    product_name,
    category
FROM products
ORDER BY category, product_name;

-- Q15. What is the order-level product quantity total?
SELECT
    o.order_id,
    SUM(oi.quantity) AS total_items_in_order
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY o.order_id;
