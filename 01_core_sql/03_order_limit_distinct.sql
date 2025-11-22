-- Purpose: Demonstrates sorting, limiting, and removing duplicate records using ORDER BY, LIMIT, and DISTINCT for QA data validation

-- Sample Table: students
-- Columns: id, first_name, last_name, birth_date, gender, mother_phone, father_phone, city

-- 1. Display all student information. Sort the results by first name, then by last name, in alphabetical order
SELECT *
FROM students
ORDER BY first_name ASC,last_name ASC;

-- Sample Table: dishes
-- Columns: id, name, price, weight, calories

-- 2. Display the name, weight, and price of the dishes that cost between 90 and 125 inclusive. Sort the results: by price, in descending order; by weight, in ascending order
SELECT name, weight, price 
FROM dish
WHERE price BETWEEN 90 AND 125
ORDER BY price DESC, weight;


-- Sample Table: school_faculty
-- Columns: id, first_name, last_name, birth_date, position, gender, phone, salary, hire_date, termination_date

-- 3. Display the first name, last name, and date of birth of the oldest person still employed
SELECT first_name, last_name, birth_date
FROM school_faculty
WHERE termination_date IS NULL
ORDER BY birth_date
LIMIT 1;

-- 4. Return the first name, last name, and birth date of the youngest person who has quit their job
SELECT first_name, last_name, birth_date
FROM school_faculty
WHERE termination_date IS NOT NULL
ORDER BY birth_date DESC
LIMIT 1;

-- 5. Display a list of unique positions for the employees whose salary is greater than 12000. Sort the result by position in alphabetical order
SELECT DISTINCT position
FROM school_faculty
WHERE salary > 12000
ORDER BY position;
