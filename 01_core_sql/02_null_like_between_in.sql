-- Purpose: Demonstrates filtering data using NULL checks, pattern matching (LIKE), ranges (BETWEEN), and multi-value conditions (IN) for QA data validation

-- Sample Table: students
-- Columns: id, first_name, last_name, birth_date, gender, mother_phone, father_phone, city

-- 1. Display all the information about the students where at least one parent's phone is missing
SELECT *
FROM students
WHERE mother_phone IS NULL OR father_phone IS NULL;

-- Sample Table: subjects
-- Columns: id, name

-- 2. Display all the information about the subjects where the letter 'o' appears at least twice in the subject name
SELECT *
FROM subjects
WHERE name LIKE '%o%o%';

-- Sample Table: books
-- Columns: id, title, publication_year, page_count

-- 3. Display the title and year of publication of all the books published between 2011 and 2015 (inclusive)
SELECT title, publication_year
FROM books
WHERE publication_year BETWEEN 2011 AND 2015;

-- Sample Table: students
-- Columns: id, first_name, last_name, birth_date, gender, mother_phone, father_phone, city

-- 4. Display the first name, last name, date of birth, and city for the students whose first name is either 'David', 'Emily', or 'Amanda'
SELECT first_name, last_name, birth_date, city
FROM students
WHERE first_name IN ('David', 'Emily', 'Amanda');

-- 5. Display the first name, last name, date of birth, and city for the students, except those who were born between '2005-08-28' and '2007-06-12' inclusive
SELECT first_name, last_name, birth_date, city
FROM students
WHERE birth_date NOT BETWEEN '2005-08-28' AND '2007-06-12';