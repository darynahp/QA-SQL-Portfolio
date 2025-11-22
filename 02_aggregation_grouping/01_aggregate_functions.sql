-- Purpose: Demonstrates SQL aggregate functions (COUNT, SUM, MIN, MAX, AVG) for summarizing and validating data in QA tasks

-- Sample Table: school_faculty
-- Columns: id, first_name, last_name, birth_date, position, gender, phone, salary, hire_date, termination_date

-- 1. Find the number of people who: are still employed; work as teacher; have a salary of 9000 or higher. Assign an alias number_of_staff to the resulting column
SELECT COUNT(*) AS number_of_staff
FROM school_faculty
WHERE termination_date IS NULL AND position = 'teacher' AND salary >= 9000;

-- 2. Find the highest salary among the people who: are still employed; work as a teacher. Assign an alias max_salary to the resulting column
SELECT MAX (salary) AS max_salary
FROM school_faculty
WHERE termination_date IS NULL AND position = 'teacher';

-- 3. Find the date when the first employee was hired. Assign an alias hiring_date to the resulting column
SELECT MIN(hire_date) AS hiring_date
FROM school_faculty
LIMIT 1;

-- 4. Find the average salary of all employees who were hired after 2015-01-01. Assign an alias average_salary to the resulting column
SELECT AVG (salary) AS average_salary
FROM school_faculty
WHERE hire_date > '2015-01-01';

-- Sample Table: books
-- Columns: id, title, publication_year, page_count

-- 5. Find the total page count of all books published after 2012. Assign an alias total_number_of_pages to the resulting column 
SELECT SUM (page_count) AS total_number_of_pages
FROM books 
WHERE publication_year > 2012;