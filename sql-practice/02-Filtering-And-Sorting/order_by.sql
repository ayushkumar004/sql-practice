-- order_by.sql
-- Demonstrates single-column and multi-column sorting (ASC and DESC).

-- 1. Sort all students by CGPA from highest to lowest
SELECT student_id, full_name, cgpa
FROM students
ORDER BY cgpa DESC;

-- 2. Multi-column sort: graduation year ascending, then CGPA descending
SELECT student_id, full_name, graduation_year, cgpa
FROM students
ORDER BY graduation_year ASC, cgpa DESC;

-- 3. Sort courses alphabetically by course name
SELECT course_id, course_name, credits
FROM courses
ORDER BY course_name ASC;
