-- having.sql
-- Demonstrates filtering grouped results with HAVING (and contrasting WHERE vs HAVING).

-- 1. Departments (by department_id) that have at least 2 students
SELECT
    department_id,
    COUNT(*) AS student_count,
    ROUND(AVG(cgpa), 2) AS avg_cgpa
FROM students
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- 2. Students who completed more than 1 course and maintained >= 8.50 avg grade points
SELECT
    student_id,
    COUNT(*) AS courses_completed,
    ROUND(AVG(grade_points), 2) AS avg_grade_points
FROM enrollments
GROUP BY student_id
HAVING COUNT(*) > 1 AND AVG(grade_points) >= 8.50;

-- 3. Semesters with total grade points above 15
SELECT
    semester,
    COUNT(*) AS enrollment_count,
    SUM(grade_points) AS total_grade_points
FROM enrollments
GROUP BY semester
HAVING SUM(grade_points) > 15;
