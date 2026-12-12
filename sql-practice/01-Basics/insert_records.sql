-- insert_records.sql
-- Inserts sample departments, students, courses, and enrollments.

INSERT INTO departments (department_id, department_name, building) VALUES
    (1, 'Computer Science', 'Block A'),
    (2, 'Electronics', 'Block B'),
    (3, 'Information Technology', 'Block A'),
    (4, 'Mechanical Engineering', 'Block C');

INSERT INTO students (student_id, full_name, email, department_id, cgpa, graduation_year, city) VALUES
    (101, 'Aarav Sharma', 'aarav@college.edu', 1, 9.10, 2026, 'Bengaluru'),
    (102, 'Diya Verma', 'diya@college.edu', 1, 8.45, 2026, 'Pune'),
    (103, 'Rohan Mehta', 'rohan@college.edu', 2, 7.60, 2026, 'Delhi'),
    (104, 'Ananya Nair', 'ananya@college.edu', 3, 8.90, 2027, 'Hyderabad'),
    (105, 'Karan Patel', 'karan@college.edu', 1, 6.85, 2026, 'Ahmedabad'),
    (106, 'Meera Iyer', 'meera@college.edu', 2, 8.20, 2027, 'Chennai'),
    (107, 'Vikram Joshi', 'vikram@college.edu', 3, 7.95, 2026, 'Pune'),
    (108, 'Neha Gupta', 'neha@college.edu', NULL, 8.05, 2027, 'Jaipur');

INSERT INTO courses (course_id, course_name, credits, department_id) VALUES
    (201, 'Data Structures & Algorithms', 4, 1),
    (202, 'Database Management Systems', 4, 1),
    (203, 'Operating Systems', 3, 3),
    (204, 'Digital Signal Processing', 3, 2),
    (205, 'Computer Networks', 3, 3);

INSERT INTO enrollments (enrollment_id, student_id, course_id, semester, grade_points) VALUES
    (1, 101, 201, 'Sem 5', 9.50),
    (2, 101, 202, 'Sem 5', 9.00),
    (3, 102, 201, 'Sem 5', 8.50),
    (4, 102, 205, 'Sem 6', 8.75),
    (5, 103, 204, 'Sem 5', 7.80),
    (6, 104, 202, 'Sem 4', 9.10),
    (7, 104, 203, 'Sem 4', 8.90),
    (8, 105, 201, 'Sem 5', 6.90),
    (9, 106, 204, 'Sem 4', 8.40),
    (10, 107, 203, 'Sem 5', 8.00);
