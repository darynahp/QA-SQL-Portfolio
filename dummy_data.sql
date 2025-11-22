-- Dummy Data for QA SQL Portfolio Validation

-- ==========================================
-- 1. Create Missing Tables (Mock Schema)
-- ==========================================

CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    gender VARCHAR(10),
    mother_phone VARCHAR(20),
    father_phone VARCHAR(20),
    city VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS dishes (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    weight DECIMAL(10,2),
    calories INTEGER
);

-- Create a view for 'dish' alias if needed, or just a table if the queries use 'dish' as a table name.
-- The error was "no such table: dish" in one query, but "dishes" in comments.
-- Let's create both or a view. SQLite supports views.
CREATE VIEW IF NOT EXISTS dish AS SELECT * FROM dishes;

CREATE TABLE IF NOT EXISTS school_faculty (
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    position VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(20),
    salary DECIMAL(10,2),
    hire_date DATE,
    termination_date DATE
);

CREATE TABLE IF NOT EXISTS books (
    id INTEGER PRIMARY KEY,
    title VARCHAR(100),
    publication_year INTEGER,
    page_count INTEGER
);

CREATE TABLE IF NOT EXISTS subjects (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50)
);
CREATE VIEW IF NOT EXISTS subject AS SELECT id, name FROM subjects;

CREATE TABLE IF NOT EXISTS order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS shipments (
    shipment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    shipped_date DATE,
    status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS user_profiles (
    user_id INTEGER,
    address VARCHAR(200),
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- Fix for orders table missing status (defined in 04_create.sql but used in queries)
-- SQLite allows adding columns
-- ALTER TABLE orders ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';

-- ==========================================
-- 2. Insert Dummy Data
-- ==========================================

-- Users (Assuming table created by 04_create.sql)
INSERT INTO users (id, first_name, last_name, email, status, created_at) VALUES
(101, 'John', 'Doe', 'john.doe@example.com', 'active', '2025-01-15 10:00:00'),
(102, 'Jane', 'Smith', 'jane.smith@example.com', 'inactive', '2024-12-20 14:30:00'),
(103, 'Alice', 'Johnson', 'alice.j@example.com', 'active', '2025-02-01 09:15:00'),
(104, 'Bob', 'Brown', NULL, 'active', '2025-01-10 11:00:00'), -- NULL email for testing
(105, 'Charlie', 'Davis', 'charlie.d@example.com', 'banned', '2023-05-05 16:45:00');

-- Orders
INSERT INTO orders (order_id, user_id, order_amount, order_date) VALUES
(1001, 101, 150.50, '2025-01-20'),
(1002, 101, 200.00, '2025-02-10'),
(1003, 102, 50.00, '2024-12-25'),
(1004, 103, 1200.00, '2025-02-05'), -- High value order
(1005, 103, 800.00, '2025-01-15'),
(1006, 104, 300.00, '2025-01-12');

-- Students
INSERT INTO students (id, first_name, last_name, birth_date, gender, mother_phone, father_phone, city) VALUES
(1, 'Michael', 'Scott', '2005-03-15', 'Male', '555-0101', '555-0102', 'Scranton'),
(2, 'Dwight', 'Schrute', '2004-01-20', 'Male', '555-0103', NULL, 'Farmsville'),
(3, 'Jim', 'Halpert', '2005-10-01', 'Male', '555-0104', '555-0105', 'Scranton'),
(4, 'Pam', 'Beesly', '2006-03-25', 'Female', '555-0106', '555-0107', 'Scranton'),
(5, 'Angela', 'Martin', '2005-06-25', 'Female', NULL, NULL, 'Scranton');

-- Dishes
INSERT INTO dishes (id, name, price, weight, calories) VALUES
(1, 'Caesar Salad', 95.00, 250, 300),
(2, 'Steak', 150.00, 400, 800),
(3, 'Soup', 50.00, 300, 150),
(4, 'Pasta', 110.00, 350, 500),
(5, 'Pizza', 120.00, 500, 1000);

-- School Faculty
INSERT INTO school_faculty (id, first_name, last_name, birth_date, position, gender, phone, salary, hire_date, termination_date) VALUES
(1, 'Albus', 'Dumbledore', '1950-08-01', 'Headmaster', 'Male', '555-9999', 20000.00, '1990-09-01', NULL),
(2, 'Minerva', 'McGonagall', '1960-10-04', 'Teacher', 'Female', '555-8888', 15000.00, '1995-09-01', NULL),
(3, 'Severus', 'Snape', '1970-01-09', 'Teacher', 'Male', '555-7777', 14000.00, '1996-09-01', '2025-01-01'), -- Terminated
(4, 'Rubeus', 'Hagrid', '1965-12-06', 'Groundskeeper', 'Male', '555-6666', 8000.00, '1990-09-01', NULL),
(5, 'Gilderoy', 'Lockhart', '1975-01-26', 'Teacher', 'Male', '555-5555', 13000.00, '2024-09-01', '2025-06-01'); -- Terminated

-- Books
INSERT INTO books (id, title, publication_year, page_count) VALUES
(1, 'Harry Potter and the Sorcerers Stone', 1997, 309),
(2, 'The Hobbit', 1937, 310),
(3, '1984', 1949, 328),
(4, 'The Great Gatsby', 1925, 180),
(5, 'Old Book', 1900, 500);

-- Subjects
INSERT INTO subjects (id, name) VALUES
(1, 'Mathematics'),
(2, 'Physics'),
(3, 'Chemistry'),
(4, 'History'),
(5, 'Literature');

-- Order Items
INSERT INTO order_items (item_id, order_id, product_id, quantity, price) VALUES
(1, 1001, 501, 2, 50.00),
(2, 1001, 502, 1, 50.50),
(3, 1004, 503, 1, 1200.00);

-- Shipments
INSERT INTO shipments (shipment_id, order_id, shipped_date, status) VALUES
(1, 1001, '2025-01-21', 'Shipped'),
(2, 1002, '2025-02-11', 'Delivered'),
(3, 1003, '2024-12-26', 'Delivered'),
(4, 1004, NULL, 'Pending');

-- User Profiles
INSERT INTO user_profiles (user_id, address, phone, email) VALUES
(101, '123 Main St', '555-1234', 'john.doe@example.com'),
(102, '456 Oak Ave', '555-5678', 'jane.smith@example.com'),
(103, '789 Pine Ln', '555-9012', 'alice.j@example.com');
