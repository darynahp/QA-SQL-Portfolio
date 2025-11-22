-- Purpose: Demonstrates how to check data consistency across tables and columns for QA validation

-- Sample Tables:
-- users: id, first_name, last_name, email, status
-- orders: order_id, user_id, order_amount, order_date, status

-- 1. Check that all orders have a valid positive amount
SELECT order_id, user_id, order_amount
FROM orders
WHERE order_amount <= 0;

-- 2. Check that all active users have at least one order
SELECT u.id AS user_id, u.first_name, u.last_name
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
WHERE u.status = 'active' AND o.order_id IS NULL;

-- 3. Ensure emails are in correct format
SELECT id, first_name, last_name, email
FROM users
WHERE email NOT LIKE '%_@__%.__%';

-- 4. Validate that order dates are not in the future
SELECT order_id, user_id, order_date
FROM orders
WHERE order_date > CURRENT_DATE;

-- 5. Optional: Check status consistency between orders and users
SELECT o.order_id, o.user_id, o.status AS order_status, u.status AS user_status
FROM orders o
INNER JOIN users u
    ON o.user_id = u.id
WHERE o.status NOT IN ('active', 'completed', 'cancelled')
   OR u.status NOT IN ('active', 'inactive');
