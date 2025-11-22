-- Purpose: Demonstrates using column and table aliases (AS) to improve query readability and clarity for QA reporting and validation

-- Sample Table: subjects
-- Columns: id, name

-- 1. Find subjects with names at least 7 letters long. The result should contain two columns: subject_id and subject_name
SELECT id AS subject_id, name AS subject_name
FROM subject
WHERE name LIKE '_______%';

-- Sample Table: dishes
-- Columns: id, name, price, weight, calories

-- 2. Display the id, name, and price of the 3 most expensive dishes. The result should contain three columns: dish_id, dish_name, and dish_price
SELECT id AS dish_id, name AS dish_name, price AS dish_price
FROM dishes
ORDER BY price DESC
LIMIT 3;

-- Sample Table: books
-- Columns: id, title, publication_year, page_count

-- 3. Find the oldest book and display its title. For the resulting column, set an alias — book_title
SELECT title AS book_title
FROM books
ORDER BY publication_year
LIMIT 1;