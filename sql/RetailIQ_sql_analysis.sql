-- =========================================================
-- RetailIQ - SQL Analysis
-- Retail Sales Data Analysis
-- Database: retailiq_db
-- Table: retail_sales
-- =========================================================


-- Select the RetailIQ database
USE retailiq_db;


-- =========================================================
-- 1. View the complete retail sales table
-- =========================================================

SELECT *
FROM retail_sales;


-- =========================================================
-- 2. Total number of transactions
-- =========================================================

SELECT COUNT(*) AS total_transactions
FROM retail_sales;


-- =========================================================
-- 3. Total revenue
-- =========================================================

SELECT SUM(total_amount) AS total_revenue
FROM retail_sales;


-- =========================================================
-- 4. Total units sold
-- =========================================================

SELECT SUM(quantity) AS total_units_sold
FROM retail_sales;


-- =========================================================
-- 5. Average transaction value
-- =========================================================

SELECT ROUND(AVG(total_amount), 2) AS average_transaction_value
FROM retail_sales;


-- =========================================================
-- 6. Total unique customers
-- =========================================================

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;


-- =========================================================
-- 7. Revenue by product category
-- =========================================================

SELECT
    product_category,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY product_category
ORDER BY revenue DESC;


-- =========================================================
-- 8. Revenue by gender
-- =========================================================

SELECT
    gender,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY gender
ORDER BY revenue DESC;


-- =========================================================
-- 9. Monthly revenue
-- =========================================================

SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY month_number;


-- =========================================================
-- 10. Revenue by age group
-- =========================================================

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END
ORDER BY revenue DESC;


-- =========================================================
-- 11. Units sold by product category
-- =========================================================

SELECT
    product_category,
    SUM(quantity) AS units_sold
FROM retail_sales
GROUP BY product_category
ORDER BY units_sold DESC;


-- =========================================================
-- 12. Average transaction value by product category
-- =========================================================

SELECT
    product_category,
    ROUND(AVG(total_amount), 2) AS average_transaction_value
FROM retail_sales
GROUP BY product_category
ORDER BY average_transaction_value DESC;


-- =========================================================
-- 13. Revenue by gender and product category
-- =========================================================

SELECT
    gender,
    product_category,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY gender, product_category
ORDER BY revenue DESC;


-- =========================================================
-- 14. Top 5 highest-value transactions
-- =========================================================

SELECT
    transaction_id,
    customer_id,
    product_category,
    quantity,
    total_amount
FROM retail_sales
ORDER BY total_amount DESC
LIMIT 5;


-- =========================================================
-- 15. Monthly revenue by product category
-- =========================================================

SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    product_category,
    SUM(total_amount) AS revenue
FROM retail_sales
GROUP BY
    MONTH(date),
    MONTHNAME(date),
    product_category
ORDER BY
    month_number,
    revenue DESC;