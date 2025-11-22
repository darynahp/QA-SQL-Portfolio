-- Purpose: Demonstrates INSERT statements to add new records for QA CRUD validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email, status

-- 1. Insert a single new user
INSERT INTO users (id, first_name, last_name, email, status)
VALUES (101, 'Bill', 'Gates', 'billa@example.com', 'active');

-- 2. Insert multiple users at once
INSERT INTO users (id, first_name, last_name, email, status)
VALUES 
    (102, 'John', 'Doe', 'john.doe@example.com', 'active'),
    (103, 'Jane', 'Smith', 'jane.smith@example.com', 'inactive'),
    (104, 'Alice', 'Brown', 'alice.brown@example.com', 'active');

-- Sample Table: imported_users (first_name, last_name, email)

-- 3. Insert data from another table (e.g., imported users)
INSERT INTO users (first_name, last_name, email, status)
SELECT first_name, last_name, email, 'active'
FROM imported_users
WHERE email IS NOT NULL;

-- 4. QA validation: Insert only if user does not exist (prevent duplicates)
INSERT INTO users (id, first_name, last_name, email, status)
SELECT 105, 'Bob', 'Taylor', 'bob.taylor@example.com', 'active'
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE email = 'bob.taylor@example.com'
);
