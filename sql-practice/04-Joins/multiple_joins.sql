-- multiple_joins.sql
-- Demonstrates joining three or more tables and combining joins with aggregation.

-- 1. Full transcript view: student name, department, course name, semester, and grade points
SELECT
    s.full_name AS student_name,
    d.department_name AS student_department,
    c.course_name,
    e.semester,
    e.grade_points
FROM enrollments e
INNER JOIN students s
    ON e.student_id = s.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
LEFT JOIN departments d
    ON s.department_id = d.department_id
ORDER BY s.full_name, e.semester;

-- 2. Course enrollment summary: average grade points and student count per course
SELECT
    c.course_name,
    d.department_name AS offered_by,
    COUNT(e.enrollment_id) AS enrolled_students,
    ROUND(AVG(e.grade_points), 2) AS avg_grade_points
FROM courses c
INNER JOIN departments d
    ON c.department_id = d.department_id
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, d.department_name
ORDER BY enrolled_students DESC, c.course_name ASC;
