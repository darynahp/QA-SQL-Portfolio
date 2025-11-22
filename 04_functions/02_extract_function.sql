-- Purpose: Demonstrates using EXTRACT to retrieve parts of a date for QA data validation

-- Sample Table: orders
-- Columns: order_id, user_id, order_amount, order_date

-- 1. Extract the year from order_date
SELECT 
    order_id,
    user_id,
    order_amount,
    EXTRACT(YEAR FROM order_date) AS order_year
FROM orders;

-- 2. Extract the month from order_date
SELECT 
    order_id,
    user_id,
    order_amount,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM orders;

-- 3. Extract the day from order_date
SELECT 
    order_id,
    user_id,
    order_amount,
    EXTRACT(DAY FROM order_date) AS order_day
FROM orders;

-- 4. QA check: Find all orders from January 2025
SELECT 
    order_id,
    user_id,
    order_amount,
    order_date
FROM orders
WHERE EXTRACT(MONTH FROM order_date) = 1
  AND EXTRACT(YEAR FROM order_date) = 2025;

-- 5. QA check: Count orders per year
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;
