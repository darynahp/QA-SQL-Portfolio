-- Purpose: Demonstrates creating tables with proper columns, data types, and constraints for QA validation

-- 1. Create a users table
CREATE TABLE users (
    id INT PRIMARY KEY,                -- Unique identifier for QA reference
    first_name VARCHAR(50) NOT NULL,   -- User's first name
    last_name VARCHAR(50) NOT NULL,    -- User's last name
    email VARCHAR(100) UNIQUE,         -- Unique email for data integrity checks
    status VARCHAR(20) DEFAULT 'active', -- User status
    created_at TIMESTAMP DEFAULT NOW()  -- Track record creation time
);

-- 2. Create an orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,           -- Unique order ID
    user_id INT,                        -- Reference to users table
    order_amount DECIMAL(10,2) NOT NULL, -- Amount of the order
    order_date DATE DEFAULT CURRENT_DATE, -- Date of order
    status VARCHAR(20) DEFAULT 'Pending', -- Order status
    FOREIGN KEY (user_id) REFERENCES users(id) -- Ensure referential integrity
);

-- 3. QA validation: Create a simple imported_users table for testing imports
CREATE TABLE imported_users (
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100)
);
