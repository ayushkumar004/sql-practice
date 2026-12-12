-- right_join.sql
-- Demonstrates RIGHT JOIN to keep all rows from the right table (departments),
-- showing departments even if they currently have zero enrolled students.
-- Note: Supported in MySQL, PostgreSQL, and SQLite 3.39+.

-- 1. Show all departments and their students (Mechanical Engineering appears with NULL student)
SELECT
    d.department_id,
    d.department_name,
    s.student_id,
    s.full_name
FROM students s
RIGHT JOIN departments d
    ON s.department_id = d.department_id
ORDER BY d.department_id, s.student_id;

-- 2. Count students per department, including departments with 0 students
SELECT
    d.department_name,
    COUNT(s.student_id) AS student_count
FROM students s
RIGHT JOIN departments d
    ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY student_count DESC, d.department_name ASC;
