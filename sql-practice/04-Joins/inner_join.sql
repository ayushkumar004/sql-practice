-- inner_join.sql
-- Demonstrates INNER JOIN to retrieve matching rows from related tables.

-- 1. List students along with their department name and building
SELECT
    s.student_id,
    s.full_name,
    s.cgpa,
    d.department_name,
    d.building
FROM students s
INNER JOIN departments d
    ON s.department_id = d.department_id
ORDER BY s.student_id;

-- 2. List all courses along with the offering department
SELECT
    c.course_id,
    c.course_name,
    c.credits,
    d.department_name
FROM courses c
INNER JOIN departments d
    ON c.department_id = d.department_id
ORDER BY d.department_name, c.course_name;
