-- left_join.sql
-- Demonstrates LEFT JOIN to keep all rows from the left table even when no match exists.

-- 1. List ALL students (including Neha who has department_id = NULL)
SELECT
    s.student_id,
    s.full_name,
    s.cgpa,
    COALESCE(d.department_name, 'Unassigned') AS department_name
FROM students s
LEFT JOIN departments d
    ON s.department_id = d.department_id
ORDER BY s.student_id;

-- 2. Find students who are NOT enrolled in any course yet
SELECT
    s.student_id,
    s.full_name,
    s.email
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;
