-- Purpose: Demonstrates different types of JOINs to combine data from multiple tables for QA data validation

-- Sample Tables:
-- users: id, first_name, last_name, email
-- orders: order_id, user_id, order_amount, order_date

-- 1. List all orders along with user info
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
INNER JOIN orders o
    ON u.id = o.user_id;

-- 2. Count orders per user (only for users who have placed at least one order)
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users u
INNER JOIN orders o
    ON u.id = o.user_id
GROUP BY u.id, u.first_name, u.last_name;

-- 3. Find users with orders over $500
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount
FROM users u
INNER JOIN orders o
    ON u.id = o.user_id
WHERE o.order_amount > 500;