-- Purpose: Demonstrates the GROUP BY clause for aggregating data and validating grouped results in QA tasks

-- Sample Table: students
-- Columns: id, first_name, last_name, birth_date, gender, mother_phone, father_phone, city

-- 1. Count students for each unique first name. Sort the first names in alphabetical order. Present the result in the following form: the first column is the first_name; the second column is the number_of_students
SELECT DISTINCT first_name, COUNT(*) AS number_of_students
FROM students
GROUP BY first_name
ORDER BY first_name;

-- 2. Count the number of students in each city. Present the result in the following form: the first column should be the city; the second column should be the number_of_students
SELECT city, COUNT(*) AS number_of_students
FROM students 
GROUP BY city;

-- Sample Table: school_faculty
-- Columns: id, first_name, last_name, birth_date, position, gender, phone, salary, hire_date, termination_date

-- 3. Find the maximum salary for each position. Present the result in the following form: the first column is the position; the second column is the max_salary
SELECT position, MAX(salary) AS max_salary
FROM school_faculty
GROUP BY position;

-- Sample Table: books
-- Columns: id, title, publication_year, page_count

-- 4. Find the total number of pages for books published each year between 2011 and 2015, inclusive. Sort the result by year of publication in descending order. Present the result in the following format: the first column is the year; the second column is the number_of_page
SELECT publication_year AS year, SUM(page_count) AS number_of_pages
FROM books
WHERE publication_year BETWEEN 2011 AND 2015
GROUP BY publication_year
ORDER BY publication_year DESC;