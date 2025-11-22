-- Purpose: Demonstrates SELECT and WHERE clauses for QA data validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email, status, created_at

-- 1. Select all users
SELECT *
FROM users;

-- 2. Select specific columns (for reporting / testing)
SELECT id, first_name, last_name, email
FROM users;

-- 3. Filter active users
SELECT id, first_name, last_name, email
FROM users
WHERE status = 'active';

-- 4. Filter users created after Jan 1, 2025
SELECT id, first_name, last_name, email, created_at
FROM users
WHERE created_at > '2025-01-01';

-- 5. Combine multiple conditions (active users created after Jan 1, 2025)
SELECT id, first_name, last_name, email, created_at
FROM users
WHERE status = 'active'
  AND created_at > '2025-01-01';

-- 6. Check for missing emails (NULL values)
SELECT id, first_name, last_name
FROM users
WHERE email IS NULL;
