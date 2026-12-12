-- count_sum_avg.sql
-- Demonstrates aggregate functions: COUNT, SUM, AVG, MIN, and MAX.

-- 1. Overall student summary statistics
SELECT
    COUNT(*) AS total_students,
    COUNT(department_id) AS students_with_department,
    ROUND(AVG(cgpa), 2) AS average_cgpa,
    MIN(cgpa) AS lowest_cgpa,
    MAX(cgpa) AS highest_cgpa
FROM students;

-- 2. Total course credits offered across all courses
SELECT
    COUNT(*) AS total_courses,
    SUM(credits) AS total_credits
FROM courses;

-- 3. Average grade points across all enrollments
SELECT ROUND(AVG(grade_points), 2) AS overall_avg_grade_points
FROM enrollments;
