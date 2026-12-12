-- update_delete.sql
-- Demonstrates safe UPDATE and DELETE statements with targeted WHERE clauses.
-- Tip: Preview rows with SELECT before running UPDATE or DELETE.

-- 1. Preview target student before updating CGPA
SELECT student_id, full_name, cgpa
FROM students
WHERE student_id = 105;

-- 2. Update a single student's CGPA after re-evaluation
UPDATE students
SET cgpa = 7.10
WHERE student_id = 105;

-- 3. Update city for a student
UPDATE students
SET city = 'Mumbai'
WHERE full_name = 'Rohan Mehta';

-- 4. Insert a temporary test enrollment and delete it cleanly
INSERT INTO enrollments (enrollment_id, student_id, course_id, semester, grade_points)
VALUES (99, 105, 202, 'Sem 6', 7.50);

DELETE FROM enrollments
WHERE enrollment_id = 99;
