-- Purpose: Demonstrates the HAVING clause for filtering aggregated data and validating grouped results in QA tasks

-- Sample Table: orders
-- Columns: order_id, customer_id, order_amount, order_date, status

-- 1. Count orders per customer and show only customers with more than 5 orders
SELECT user_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY user_id
HAVING COUNT(order_id) > 5;

-- 2. Sum order amounts per customer and show only those who spent more than $1000
SELECT user_id, SUM(order_amount) AS total_spent
FROM orders
GROUP BY user_id
HAVING SUM(order_amount) > 1000;

-- 3. Average order amount per status and filter only statuses with average > $500
SELECT status, AVG(order_amount) AS avg_order
FROM orders
GROUP BY status
HAVING AVG(order_amount) > 500;

-- 4. Combined example: count orders and sum amounts per customer, filter by both criteria
SELECT user_id, COUNT(order_id) AS total_orders, SUM(order_amount) AS total_spent
FROM orders
GROUP BY user_id
HAVING COUNT(order_id) > 5 AND SUM(order_amount) > 1000;
