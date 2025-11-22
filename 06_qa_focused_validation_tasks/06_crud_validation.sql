-- Purpose: Demonstrates validating CRUD operations (Create, Read, Update, Delete) for QA data verification

-- Sample Tables:
-- users: id, first_name, last_name, email, status
-- orders: order_id, user_id, order_amount, order_date

-- 1. Validate that a new user was created correctly
-- Check if the user with id 101 exists
SELECT *
FROM users
WHERE id = 101;

-- 2. Validate updates
-- Check if the status of user id 101 was updated correctly
SELECT id, first_name, last_name, status
FROM users
WHERE id = 101;

-- 3. Validate deletion
-- Ensure that the user with id 105 no longer exists
SELECT *
FROM users
WHERE id = 105;

-- 4. Validate order creation and link to user
SELECT o.order_id, o.user_id, o.order_amount, u.first_name, u.last_name
FROM orders o
INNER JOIN users u
    ON o.user_id = u.id
WHERE o.order_id = 201;

-- 5. QA check: Validate bulk update
-- Ensure all inactive users were updated to active
SELECT id, first_name, last_name, status
FROM users
WHERE status <> 'active';
