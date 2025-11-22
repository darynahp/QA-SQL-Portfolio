-- Purpose: Demonstrates how to identify mismatched or inconsistent data across tables for QA validation

-- Sample Tables:
-- users: id, first_name, last_name, email, status
-- orders: order_id, user_id, order_amount, order_date, status

-- 1. Find orders where the order status does not match the user's status
SELECT o.order_id, o.user_id, o.status AS order_status, u.status AS user_status
FROM orders o
INNER JOIN users u
    ON o.user_id = u.id
WHERE o.status <> u.status;

-- 2. Find orders with user_id that does not exist in users table (orphan + mismatch)
SELECT o.order_id, o.user_id, o.order_amount
FROM orders o
LEFT JOIN users u
    ON o.user_id = u.id
WHERE u.id IS NULL;

-- 3. QA check: Users with inconsistent data in other tables
-- Sample Table: user_profiles (user_id, email)
SELECT u.id AS user_id, u.email AS users_email, up.email AS profile_email
FROM users u
INNER JOIN user_profiles up
    ON u.id = up.user_id
WHERE u.email <> up.email;

-- 4. Identify mismatched dates between orders and shipments
-- Sample Table: shipments (shipment_id, order_id, shipped_date)
SELECT o.order_id, o.order_date, s.shipped_date
FROM orders o
INNER JOIN shipments s
    ON o.order_id = s.order_id
WHERE o.order_date > s.shipped_date; -- Orders recorded after shipment, likely data error
