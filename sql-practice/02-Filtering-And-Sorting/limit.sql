-- limit.sql
-- Demonstrates pagination and top-N queries using LIMIT and OFFSET.

-- 1. Top 3 students by CGPA
SELECT student_id, full_name, cgpa
FROM students
ORDER BY cgpa DESC
LIMIT 3;

-- 2. Second highest CGPA (skip the first row, return 1 row)
SELECT student_id, full_name, cgpa
FROM students
ORDER BY cgpa DESC
LIMIT 1 OFFSET 1;

-- 3. Pagination example: Page 2 with 3 students per page
SELECT student_id, full_name, city
FROM students
ORDER BY student_id ASC
LIMIT 3 OFFSET 3;
