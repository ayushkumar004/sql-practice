-- group_by.sql
-- Demonstrates grouping records with GROUP BY for summary reports.

-- 1. Number of students and average CGPA per graduation year
SELECT
    graduation_year,
    COUNT(*) AS student_count,
    ROUND(AVG(cgpa), 2) AS avg_cgpa
FROM students
GROUP BY graduation_year
ORDER BY graduation_year;

-- 2. Student count per city
SELECT
    city,
    COUNT(*) AS total_students
FROM students
GROUP BY city
ORDER BY total_students DESC, city ASC;

-- 3. Average grade points earned per student
SELECT
    student_id,
    COUNT(*) AS courses_taken,
    ROUND(AVG(grade_points), 2) AS avg_grade_points
FROM enrollments
GROUP BY student_id
ORDER BY avg_grade_points DESC;
