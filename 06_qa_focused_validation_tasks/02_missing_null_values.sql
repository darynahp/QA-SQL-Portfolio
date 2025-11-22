-- Purpose: Demonstrates how to identify missing or NULL values in a table for QA data validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email, status

-- 1. Find users with missing email
SELECT id, first_name, last_name
FROM users
WHERE email IS NULL;

-- 2. Find users with missing first or last name
SELECT id, first_name, last_name
FROM users
WHERE first_name IS NULL
   OR last_name IS NULL;

-- 3. Count how many missing emails exist
SELECT COUNT(*) AS missing_email_count
FROM users
WHERE email IS NULL;

-- 4. Count missing values for all important columns
SELECT 
    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS missing_first_name,
    SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS missing_last_name,
    SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS missing_email
FROM users;

-- 5. QA check: Find active users with missing emails
SELECT id, first_name, last_name, status
FROM users
WHERE status = 'active' 
  AND email IS NULL;
