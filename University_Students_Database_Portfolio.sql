-- University Students Database
-- Portfolio Project
-- Technology: MySQL
-- Purpose: Demonstrate database design, constraints, relationships,
-- CRUD operations, aggregation, JOINs, and reporting.

DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db;
USE university_db;

-- =========================================================
-- 1. DEPARTMENT
-- =========================================================
CREATE TABLE Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    office_location VARCHAR(100)
);

-- =========================================================
-- 2. STUDENT
-- =========================================================
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(20),
    age INT CHECK (age >= 16),
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

-- =========================================================
-- 3. INSTRUCTOR
-- =========================================================
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

-- =========================================================
-- 4. COURSE
-- =========================================================
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code CHAR(7) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credit_hours DECIMAL(3,1),
    course_fee DECIMAL(10,2),
    start_date DATE,
    is_available BOOLEAN DEFAULT TRUE,
    department_id INT,
    instructor_id INT,
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id)
        REFERENCES Department(department_id),
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES Instructor(instructor_id)
);

-- =========================================================
-- 5. ENROLLMENT
-- =========================================================
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES Course(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- =========================================================
-- 6. SAMPLE DATA
-- =========================================================

INSERT INTO Department (department_name, office_location)
VALUES
('Computer Science', 'Block A'),
('Information Technology', 'Block B'),
('Software Engineering', 'Block C'),
('Accounting', 'Block D');

INSERT INTO Student
(first_name, last_name, gender, email, phone_number, age, status, department_id)
VALUES
('Abebe', 'Kebede', 'Male', 'abebe.kebede@example.com', '0911000001', 20, 'Active', 1),
('Sara', 'Mekonnen', 'Female', 'sara.mekonnen@example.com', '0911000002', 21, 'Active', 2),
('Dawit', 'Tesfaye', 'Male', 'dawit.tesfaye@example.com', '0911000003', 19, 'Active', 1),
('Hana', 'Getachew', 'Female', 'hana.getachew@example.com', '0911000004', 22, 'Active', 3),
('Yonas', 'Alemu', 'Male', 'yonas.alemu@example.com', '0911000005', 20, 'Active', 2),
('Meron', 'Bekele', 'Female', 'meron.bekele@example.com', '0911000006', 23, 'Inactive', 1);

INSERT INTO Instructor
(first_name, last_name, email, department_id)
VALUES
('Abebe', 'Kebede', 'abebe.instructor@example.com', 1),
('Hana', 'Tadesse', 'hana.instructor@example.com', 1),
('Dawit', 'Mekonnen', 'dawit.instructor@example.com', 2),
('Marta', 'Solomon', 'marta.instructor@example.com', 3);

INSERT INTO Course
(course_code, course_name, credit_hours, course_fee, start_date, is_available, department_id, instructor_id)
VALUES
('CS10101', 'Programming Fundamentals', 3.0, 2500.00, '2027-01-10', TRUE, 1, 1),
('DB20201', 'Database Systems', 4.0, 3000.00, '2027-01-15', TRUE, 1, 2),
('NW30301', 'Computer Networks', 3.0, 2800.00, '2027-02-01', TRUE, 2, 3),
('SE40401', 'Software Engineering', 3.0, 3200.00, '2027-02-05', TRUE, 3, 4),
('IT50501', 'Information Systems', 3.0, 2700.00, '2027-02-10', TRUE, 2, NULL);

INSERT INTO Enrollment (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2027-01-10'),
(1, 2, '2027-01-10'),
(2, 2, '2027-01-11'),
(2, 3, '2027-01-11'),
(3, 1, '2027-01-12'),
(3, 2, '2027-01-12'),
(4, 4, '2027-01-13'),
(5, 3, '2027-01-14');

-- =========================================================
-- 7. BASIC VERIFICATION
-- =========================================================

SHOW TABLES;

DESCRIBE Department;
DESCRIBE Student;
DESCRIBE Instructor;
DESCRIBE Course;
DESCRIBE Enrollment;

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- =========================================================
-- 8. BASIC SELECT QUERIES
-- =========================================================

SELECT first_name, last_name, email
FROM Student;

SELECT
    first_name AS FirstName,
    last_name AS LastName,
    email AS EmailAddress
FROM Student;

SELECT DISTINCT department_id
FROM Student;

-- =========================================================
-- 9. FILTERING AND SORTING
-- =========================================================

SELECT *
FROM Student
WHERE age > 20;

SELECT *
FROM Student
WHERE age BETWEEN 18 AND 21;

SELECT *
FROM Student
WHERE department_id IN (1, 3);

SELECT *
FROM Student
WHERE first_name LIKE 'A%';

SELECT *
FROM Student
WHERE email IS NOT NULL;

SELECT *
FROM Student
ORDER BY age ASC;

-- =========================================================
-- 10. AGGREGATE FUNCTIONS
-- =========================================================

SELECT COUNT(*) AS total_students
FROM Student;

SELECT AVG(age) AS average_age
FROM Student;

SELECT
    MIN(age) AS youngest_age,
    MAX(age) AS oldest_age
FROM Student;

SELECT
    department_id,
    COUNT(*) AS number_of_students
FROM Student
GROUP BY department_id;

SELECT
    department_id,
    COUNT(*) AS number_of_students
FROM Student
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- =========================================================
-- 11. INNER JOIN REPORTS
-- =========================================================

-- Students and their departments
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    d.department_name
FROM Student AS s
INNER JOIN Department AS d
    ON s.department_id = d.department_id;

-- Courses and their instructors
SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM Course AS c
INNER JOIN Instructor AS i
    ON c.instructor_id = i.instructor_id;

-- Full student enrollment report
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    d.department_name,
    c.course_code,
    c.course_name,
    e.enrollment_date
FROM Student AS s
INNER JOIN Department AS d
    ON s.department_id = d.department_id
INNER JOIN Enrollment AS e
    ON s.student_id = e.student_id
INNER JOIN Course AS c
    ON e.course_id = c.course_id
ORDER BY s.student_id, e.enrollment_date;

-- =========================================================
-- 12. LEFT JOIN REPORTS
-- =========================================================

-- All courses, including courses without an instructor
SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM Course AS c
LEFT JOIN Instructor AS i
    ON c.instructor_id = i.instructor_id;

-- All students, including students without enrollment
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    e.course_id
FROM Student AS s
LEFT JOIN Enrollment AS e
    ON s.student_id = e.student_id
ORDER BY s.student_id;

-- =========================================================
-- 13. USEFUL PORTFOLIO REPORTS
-- =========================================================

-- Number of students in each department
SELECT
    d.department_name,
    COUNT(s.student_id) AS number_of_students
FROM Department AS d
LEFT JOIN Student AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY number_of_students DESC;

-- Number of students enrolled in each course
SELECT
    c.course_code,
    c.course_name,
    COUNT(e.student_id) AS enrolled_students
FROM Course AS c
LEFT JOIN Enrollment AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY enrolled_students DESC;

-- Students enrolled in more than one course
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(e.course_id) AS number_of_courses
FROM Student AS s
INNER JOIN Enrollment AS e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(e.course_id) > 1;

-- Courses with no enrolled students
SELECT
    c.course_code,
    c.course_name
FROM Course AS c
LEFT JOIN Enrollment AS e
    ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- Courses without an assigned instructor
SELECT
    course_code,
    course_name
FROM Course
WHERE instructor_id IS NULL;

-- =========================================================
-- 14. UPDATE AND DELETE EXAMPLES
-- =========================================================

-- Example update
UPDATE Student
SET email = 'sara.updated@example.com',
    department_id = 3
WHERE student_id = 2;

SELECT *
FROM Student
WHERE student_id = 2;

-- Safe delete example:
-- DELETE FROM Student
-- WHERE student_id = 6;

-- =========================================================
-- 15. DATABASE RELATIONSHIP SUMMARY
-- =========================================================
-- Department 1 ----< Student
-- Department 1 ----< Instructor
-- Department 1 ----< Course
-- Instructor 1 ----< Course
-- Student 1 ----< Enrollment >---- 1 Course
--
-- Student and Course form a many-to-many relationship
-- through the Enrollment junction table.
