-- Purpose: Demonstrates using CONCAT to combine columns for reporting and QA data validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email

-- 1. Combine first and last name into full name
SELECT 
    id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email
FROM users;

-- 2. Create a display identifier with email
SELECT 
    id,
    CONCAT(first_name, '_', last_name, '_', email) AS user_identifier
FROM users;

-- 3. Combine static text with a column for reporting
SELECT 
    id,
    CONCAT('User: ', first_name, ' ', last_name, ' has email: ', email) AS report_line
FROM users;

-- 4. QA check: Combine names for matching another table (e.g., import data validation)
-- Sample Table: imported_users (first_name, last_name)
SELECT 
    u.id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name_db,
    CONCAT(i.first_name, ' ', i.last_name) AS full_name_import
FROM users u
LEFT JOIN imported_users i
    ON CONCAT(u.first_name, ' ', u.last_name) = CONCAT(i.first_name, ' ', i.last_name);
