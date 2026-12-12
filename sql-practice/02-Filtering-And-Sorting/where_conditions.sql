-- where_conditions.sql
-- Demonstrates filtering with comparison operators, AND/OR, BETWEEN, IN, LIKE, and IS NULL.

-- 1. Students meeting placement cutoff (CGPA >= 8.0 and graduating in 2026)
SELECT student_id, full_name, cgpa, graduation_year
FROM students
WHERE cgpa >= 8.00 AND graduation_year = 2026;

-- 2. Students with CGPA between 7.50 and 8.90 (inclusive)
SELECT full_name, cgpa
FROM students
WHERE cgpa BETWEEN 7.50 AND 8.90;

-- 3. Students located in specific tech hubs
SELECT full_name, city
FROM students
WHERE city IN ('Bengaluru', 'Pune', 'Hyderabad');

-- 4. Pattern matching: names starting with 'A'
SELECT student_id, full_name, email
FROM students
WHERE full_name LIKE 'A%';

-- 5. Students who do not yet have an assigned department
SELECT student_id, full_name, email
FROM students
WHERE department_id IS NULL;
