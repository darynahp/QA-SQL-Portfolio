-- Purpose: Demonstrates DELETE statements to remove records for QA CRUD validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email, status

-- 1. Delete a single user by ID
DELETE FROM users
WHERE id = 101;

-- 2. Delete users with a specific status
DELETE FROM users
WHERE status = 'inactive';

-- 3. Delete users with missing email
DELETE FROM users
WHERE email IS NULL;

-- 4. QA validation: Delete only if user exists
DELETE FROM users
WHERE id = 105
  AND EXISTS (SELECT 1 FROM users WHERE id = 105);

-- Sample Table: imported_users (first_name, last_name, email)
-- 5. Delete users imported incorrectly (example from imported_users table)
DELETE FROM users
WHERE (first_name, last_name, email) IN (
    SELECT first_name, last_name, email
    FROM imported_users
);
