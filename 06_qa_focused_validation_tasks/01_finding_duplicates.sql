-- Purpose: Demonstrates how to find duplicate records in a table for QA data validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email

-- 1. Find duplicate emails
SELECT email, COUNT(*) AS email_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Find duplicate first and last name combinations
SELECT first_name, last_name, COUNT(*) AS name_count
FROM users
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

-- 3. Find duplicates including their IDs for QA review
SELECT id, first_name, last_name, email
FROM users
WHERE email IN (
    SELECT email
    FROM users
    GROUP BY email
    HAVING COUNT(*) > 1
);

-- 4. Optional: Find duplicates across multiple columns
SELECT first_name, last_name, email, COUNT(*) AS duplicate_count
FROM users
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;
