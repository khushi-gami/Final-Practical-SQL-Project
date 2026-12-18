-- Final practical SQL project
CREATE DATABASE students;
USE students;

-- ===========================================
-- CREATE TABLES
-- ===========================================

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(200),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- ===========================================
-- INSERT DATA 
-- ===========================================

INSERT INTO departments (department_id, department_name)
VALUES
    (1, 'Computer Science'),
    (2, 'Information Technology'),
    (3, 'Mechanical Engineering'),
    (4, 'Electrical Engineering'),
    (5, 'Civil Engineering'),
    (6, 'Business Administration'),
    (7, 'Data Science');

INSERT INTO students (
    student_id,
    name,
    dob,
    gender,
    email,
    phone_number,
    address,
    admission_date,
    department_id
)
VALUES
    (101, 'Rahul Sharma', '2003-05-12', 'Male', 'rahul@gmail.com',
     '9876500001', 'Surat', '2022-07-10', 1),
    (102, 'Priya Patel', '2004-02-18', 'Female', 'priya@gmail.com',
     '9876500002', 'Ahmedabad', '2022-07-12', 2),
    (103, 'Amit Verma', '2003-11-25', 'Male', 'amit@gmail.com',
     '9876500003', 'Vadodara', '2022-07-15', 1),
    (104, 'Neha Shah', '2004-08-09', 'Female', 'neha@gmail.com',
     '9876500004', 'Rajkot', '2023-07-10', 3),
    (105, 'Karan Mehta', '2003-03-30', 'Male', 'karan@gmail.com',
     '9876500005', 'Surat', '2023-07-12', 4),
    (106, 'Sneha Joshi', '2004-06-14', 'Female', 'sneha@gmail.com',
     '9876500006', 'Mumbai', '2023-07-15', 7),
    (107, 'Arjun Desai', '2003-09-21', 'Male', 'arjun@gmail.com',
     '9876500007', 'Pune', '2022-07-18', 6);

INSERT INTO faculty (
    faculty_id,
    name,
    email,
    phone_number,
    department_id
)
VALUES
    (201, 'Dr. Amit Kumar', 'amit.faculty@gmail.com', '9876510001', 1),
    (202, 'Dr. Priya Singh', 'priya.faculty@gmail.com', '9876510002', 2),
    (203, 'Dr. Rajesh Patel', 'rajesh.faculty@gmail.com', '9876510003', 3),
    (204, 'Dr. Neha Sharma', 'neha.faculty@gmail.com', '9876510004', 4),
    (205, 'Dr. Karan Shah', 'karan.faculty@gmail.com', '9876510005', 5),
    (206, 'Dr. Sneha Mehta', 'sneha.faculty@gmail.com', '9876510006', 6),
    (207, 'Dr. Rahul Verma', 'rahul.faculty@gmail.com', '9876510007', 7);

INSERT INTO courses (course_id, course_name, faculty_id)
VALUES
    (301, 'Python Programming', 201),
    (302, 'Database Management System', 202),
    (303, 'Machine Learning', 207),
    (304, 'Data Structures', 201),
    (305, 'Computer Networks', 202),
    (306, 'Business Analytics', 206),
    (307, 'Mathematics', 203);

INSERT INTO enrollments (
    enrollment_id,
    student_id,
    course_id,
    enrollment_date
)
VALUES
    (401, 101, 301, '2023-08-01'),
    (402, 102, 302, '2023-08-02'),
    (403, 103, 303, '2023-08-03'),
    (404, 104, 304, '2023-08-04'),
    (405, 105, 305, '2023-08-05'),
    (406, 106, 306, '2023-08-06'),
    (407, 107, 307, '2023-08-07');

INSERT INTO attendance (
    attendance_id,
    student_id,
    course_id,
    attendance_date,
    status
)
VALUES
    (501, 101, 301, '2023-08-10', 'Present'),
    (502, 102, 302, '2023-08-10', 'Absent'),
    (503, 103, 303, '2023-08-10', 'Present'),
    (504, 104, 304, '2023-08-10', 'Late'),
    (505, 105, 305, '2023-08-10', 'Present'),
    (506, 106, 306, '2023-08-10', 'Absent'),
    (507, 107, 307, '2023-08-10', 'Late');

INSERT INTO grades (
    grade_id,
    student_id,
    course_id,
    marks_obtained,
    grade
)
VALUES
    (601, 101, 301, 85, 'A'),
    (602, 102, 302, 72, 'B'),
    (603, 103, 303, 95, 'A+'),
    (604, 104, 304, 65, 'C'),
    (605, 105, 305, 78, 'B'),
    (606, 106, 306, 88, 'A'),
    (607, 107, 307, 55, 'D');


-- =================================
-- READ DATA
-- =================================
SELECT * FROM departments;
SELECT * FROM grades;
SELECT * FROM attendance;
SELECT * FROM enrollments;
SELECT * FROM courses;
SELECT * FROM faculty;
SELECT * FROM students;



-- Operations perform on data -------------------------------------------------------------

-- 1. CRUD operations

-- 1.1 insert 

INSERT INTO students 
VALUES (
        108,
        'Riya Patel',
        '2004-04-15',
        'Female',
        'riya@gmail.com',
        '9876500008',
        'Surat',
        '2024-07-10',
        7
    );

INSERT INTO faculty
VALUES (
        208,
        'Dr. Anjali Sharma',
        'anjali.faculty@gmail.com',
        '9876510008',
        7
    );

INSERT INTO courses
VALUES (308, 'Advanced SQL', 208);

INSERT INTO enrollments
VALUES (408, 108, 308, '2024-08-01');


-- 1.2 update

UPDATE students
SET phone_number = '9999900001'
WHERE student_id = 101;

UPDATE students
SET email = 'rahul.sharma@gmail.com'
WHERE student_id = 101;

-- 1.3 delete

DELETE FROM attendance
WHERE attendance_id = 501;

DELETE FROM students
WHERE student_id = 101;

-- 2 USE clauses 

-- 2.1

SELECT s.student_id,
    s.name,
    d.department_name
FROM students s
    INNER JOIN departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- 2.2

SELECT s.student_id,
    s.name,
    g.marks_obtained,
    g.grade
FROM students s
    INNER JOIN grades g ON s.student_id = g.student_id
ORDER BY g.marks_obtained DESC
LIMIT 10;

-- 2.3

SELECT student_id,
    (
        SUM(
            CASE
                WHEN status = 'Present' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*)
    ) AS attendance_percentage
FROM attendance
GROUP BY student_id
HAVING attendance_percentage < 75;

-- 3. SQL Operators

-- 3.1

SELECT s.student_id,
    s.name,
    g.marks_obtained,
    (
        SUM(
            CASE
                WHEN a.status = 'Present' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*)
    ) AS attendance_percentage
FROM Students s
    JOIN Grades g ON s.student_id = g.student_id
    JOIN Attendance a ON s.student_id = a.student_id
    AND g.course_id = a.course_id
GROUP BY s.student_id,
    s.name,
    g.marks_obtained
HAVING attendance_percentage < 50
    AND g.marks_obtained < 40;

-- 3.2

-- 3.3

SELECT f.faculty_id,
    f.name,
    f.email
FROM faculty f
    LEFT JOIN courses c ON f.faculty_id = c.faculty_id
WHERE c.course_id IS NULL;


-- 4. sorting & grouping

-- 4.1

SELECT *
FROM students
ORDER BY name ASC;

-- 4.2

SELECT department_id,
    COUNT(student_id) AS total_student
FROM students
GROUP BY department_id;

-- 4.3

SELECT course_id,
    AVG(marks_obtained) AS average_marks
FROM grades
GROUP BY course_id;

-- 5. sum , average , max , min , count

-- 5.1

SELECT AVG(attendance_percentage) AS average_attendance
FROM (
        SELECT student_id,
            (
                SUM(
                    CASE
                        WHEN status = 'Present' THEN 1
                        ELSE 0
                    END
                ) * 100.0 / COUNT(*)
            ) AS attendance_percentage
        FROM Attendance
        GROUP BY student_id
    ) AS student_attendance;

-- 5.2

SELECT course_id,
    MAX(marks_obtained) AS highest_marks,
    MIN(marks_obtained) AS lowest_marks
FROM grades
GROUP BY course_id;

-- 5.3

SELECT department_id,
    COUNT(student_id) AS total_students
FROM students
GROUP BY department_id;

-- 6. primary & foreign key relationships

-- 6.1

ALTER TABLE enrollments
ADD UNIQUE (student_id, course_id);

-- 6.2

ALTER TABLE courses
ADD FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id);

-- 7. implimentation of joins

-- 7.1

SELECT s.student_id,
    s.name,
    d.department_name
FROM students s
    INNER JOIN departments d ON s.department_id = d.department_id;

-- 7.2

SELECT s.student_id,
    s.name
FROM students s
    LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 7.3

SELECT c.course_id,
    c.course_name,
    f.name AS faculty_name
FROM faculty f
    RIGHT JOIN courses c ON f.faculty_id = c.faculty_id
WHERE c.faculty_id IS NULL;

-- 7.4

SELECT s.student_id,
    s.name,
    g.marks_obtained,
    g.grade
FROM students s
    LEFT JOIN grades g ON s.student_id = g.student_id
UNION
SELECT s.student_id,
    s.name,
    g.marks_obtained,
    g.grade
FROM students s
    RIGHT JOIN grades g ON s.student_id = g.student_id;
    
-- 8. subqueries

-- 8.1

SELECT student_id,
    name
FROM students
WHERE student_id IN (
        SELECT student_id
        FROM grades
        WHERE marks_obtained > (
                SELECT AVG(marks_obtained)
                FROM grades
            )
    );

-- 8.2 (no any column experience)

SELECT course_id,
    course_name
FROM courses
WHERE faculty_id IN (
        SELECT faculty_id
        FROM faculty
        WHERE experience >= 5
    );

-- 8.3

SELECT student_id,
    name
FROM students
WHERE student_id IN (
        SELECT student_id
        FROM attendance
        WHERE status = 'Absent'
        GROUP BY student_id
        HAVING COUNT(*) > 10
    );

-- 9. date & time 

-- 9.1

SELECT attendance_id,
    student_id,
    MONTH(attendance_date) AS attendance_month
FROM attendance;

-- 9.2

SELECT student_id,
    name,
    admission_date,
    TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admision
FROM students;

-- 9.3

SELECT attendance_id,
    student_id,
    DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date
FROM attendance;

-- 10. manipulation function

-- 10.1

SELECT faculty_id,
    UPPER(name) AS faculty_name
FROM faculty;

-- 10.2

SELECT student_id,
    TRIM(name) AS student_name
FROM students;

-- 10.3

SELECT student_id,
    name,
    IFNULL(email, 'Email Not Provided') AS email
FROM students;

-- 11. windows functions

-- 11.1

SELECT s.student_id,
    s.name,
    g.marks_obtained,
    RANK() OVER (
        ORDER BY g.marks_obtained DESC
    ) AS student_rank
FROM students s
    JOIN grades g ON s.student_id = g.student_id;

-- 11.2

SELECT course_id,
    attendance_date,
    status,
    SUM(
        CASE
            WHEN status = 'Present' THEN 1
            ELSE 0
        END
    ) OVER (
        PARTITION BY course_id
        ORDER BY attendance_date
    ) * 100.0 / COUNT(*) OVER (
        PARTITION BY course_id
        ORDER BY attendance_date
    ) AS cumulative_attendance_percentage
FROM attendance;

-- 11.3

SELECT enrollment_month,
    monthly_students,
    SUM(monthly_students) OVER (
        ORDER BY enrollment_month
    ) AS running_total
FROM (
        SELECT YEAR(enrollment_date) AS enrollment_year,
            MONTH(enrollment_date) AS enrollment_month,
            COUNT(student_id) AS monthly_students
        FROM enrollments
        GROUP BY YEAR(enrollment_date),
            MONTH(enrollment_date)
    ) AS monthly_enrollments
ORDER BY enrollment_year,
    enrollment_month;


-- 12. case expressions

-- 12.1

SELECT s.student_id,
    s.name,
    g.marks_obtained,
    CASE
        WHEN g.marks_obtained > 90 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM students s
    JOIN grades g ON s.student_id = g.student_id;

-- 12.2







