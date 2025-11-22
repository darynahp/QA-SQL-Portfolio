-- Purpose: Demonstrates UPDATE statements to modify existing records for QA CRUD validation

-- Sample Table: users
-- Columns: id, first_name, last_name, email, status

-- 1. Update the status of a single user
UPDATE users
SET status = 'inactive'
WHERE id = 101;

-- 2. Update multiple users based on a condition
UPDATE users
SET status = 'active'
WHERE status = 'inactive';

-- 3. Update email addresses for users with missing domain
UPDATE users
SET email = CONCAT(first_name, '.', last_name, '@example.com')
WHERE email NOT LIKE '%@%';

-- 4. QA validation: Update only if the user exists
UPDATE users
SET status = 'inactive'
WHERE id = 105
  AND EXISTS (SELECT 1 FROM users WHERE id = 105);

-- Sample Table: imported_users (first_name, last_name, email)

-- 5. Update based on data from another table (imported_users)
-- Note: Standard SQL approach using subquery for compatibility
UPDATE users
SET email = (
    SELECT i.email
    FROM imported_users i
    WHERE users.first_name = i.first_name
      AND users.last_name = i.last_name
)
WHERE EXISTS (
    SELECT 1
    FROM imported_users i
    WHERE users.first_name = i.first_name
      AND users.last_name = i.last_name
      AND i.email IS NOT NULL
);
