-- select_queries.sql
-- Basic SELECT queries: all columns, selected columns, aliases, and DISTINCT values.

-- 1. Fetch all student records
SELECT * FROM students;

-- 2. Select specific columns with readable aliases
SELECT
    student_id AS id,
    full_name AS student_name,
    cgpa AS current_cgpa
FROM students;

-- 3. List distinct cities represented by students
SELECT DISTINCT city
FROM students;

-- 4. Computed column: convert 10-point CGPA to approximate percentage
SELECT
    full_name,
    cgpa,
    ROUND(cgpa * 9.5, 2) AS approx_percentage
FROM students;
