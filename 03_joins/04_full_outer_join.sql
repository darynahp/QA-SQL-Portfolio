-- Purpose: Demonstrates FULL OUTER JOIN to combine data from two tables for QA data validation, including unmatched records from both tables

-- Sample Tables:
-- users: id, first_name, last_name, email
-- orders: order_id, user_id, order_amount, order_date

-- 1. List all users and all orders, including unmatched records from both tables
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
FULL OUTER JOIN orders o
    ON u.id = o.user_id;

-- 2. Count total orders per user, including users with no orders and orders without matching users
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users u
FULL OUTER JOIN orders o
    ON u.id = o.user_id
GROUP BY u.id, u.first_name, u.last_name;

-- 3. Find unmatched records from both tables
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount
FROM users u
FULL OUTER JOIN orders o
    ON u.id = o.user_id
WHERE u.id IS NULL OR o.order_id IS NULL;

-- 4. Find orders over $500 and include unmatched users
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
FULL OUTER JOIN orders o
    ON u.id = o.user_id
WHERE o.order_amount > 500 OR u.id IS NULL;
