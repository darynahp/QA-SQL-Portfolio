-- Purpose: Demonstrates RIGHT JOIN to combine data from two tables for QA data validation, including unmatched records from the right table

-- Sample Tables:
-- users: id, first_name, last_name, email
-- orders: order_id, user_id, order_amount, order_date

-- 1. List all orders and their users (including orders without matching users)
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
RIGHT JOIN orders o
    ON u.id = o.user_id;

-- 2. Count orders per user, including orders without a matching user
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users u
RIGHT JOIN orders o
    ON u.id = o.user_id
GROUP BY u.id, u.first_name, u.last_name;

-- 3. Find orders with no matching user
SELECT 
    o.order_id,
    o.user_id,
    o.order_amount,
    o.order_date
FROM users u
RIGHT JOIN orders o
    ON u.id = o.user_id
WHERE u.id IS NULL;

-- 4. Find orders over $500, including orders without a matching user
SELECT 
    u.id AS user_id,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_amount,
    o.order_date
FROM users u
RIGHT JOIN orders o
    ON u.id = o.user_id
WHERE o.order_amount > 500;
