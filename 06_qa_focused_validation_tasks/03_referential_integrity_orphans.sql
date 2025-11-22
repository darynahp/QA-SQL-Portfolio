-- Purpose: Demonstrates how to identify orphan records to ensure referential integrity in QA validation

-- Sample Tables:
-- users: id, first_name, last_name, email
-- orders: order_id, user_id, order_amount, order_date

-- 1. Find orders with no matching user (orphan orders)
SELECT o.order_id, o.user_id, o.order_amount, o.order_date
FROM orders o
LEFT JOIN users u
    ON o.user_id = u.id
WHERE u.id IS NULL;

-- 2. Count orphan orders
SELECT COUNT(*) AS orphan_orders_count
FROM orders o
LEFT JOIN users u
    ON o.user_id = u.id
WHERE u.id IS NULL;

-- 3. QA check: List users with no orders (inverse check)
SELECT u.id AS user_id, u.first_name, u.last_name
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
WHERE o.order_id IS NULL;

-- 4. Optional: Identify orphans in another related table
-- Sample Table: order_items (item_id, order_id, product_id)
SELECT oi.item_id, oi.order_id
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
