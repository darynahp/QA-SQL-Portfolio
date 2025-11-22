-- Purpose: Demonstrates LEFT JOIN to combine data from two tables for QA data validation, including unmatched records

-- Sample Tables:
-- users: id, first_name, last_name, email
-- orders: order_id, user_id, order_amount, order_date

-- 1. List all users and their orders (including users with no orders)
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id;

-- 2. Count orders per user, including users with zero orders
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
GROUP BY u.id, u.first_name, u.last_name;

-- 3. Find users with no orders
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
WHERE o.order_id IS NULL;

-- 4. Find users with orders less than $100, including users with no orders
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
WHERE o.order_amount < 100 OR o.order_id IS NULL;
