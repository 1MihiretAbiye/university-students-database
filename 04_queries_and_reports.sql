-- University Students Database
-- 04 - Queries and Reports
-- Technology: MySQL

USE university_db;

-- =========================================================
-- BASIC VERIFICATION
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
-- BASIC SELECT QUERIES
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
-- FILTERING AND SORTING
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
-- AGGREGATE FUNCTIONS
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
-- INNER JOIN REPORTS
-- =========================================================

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    d.department_name
FROM Student AS s
INNER JOIN Department AS d
    ON s.department_id = d.department_id;

SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM Course AS c
INNER JOIN Instructor AS i
    ON c.instructor_id = i.instructor_id;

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
-- LEFT JOIN REPORTS
-- =========================================================

SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM Course AS c
LEFT JOIN Instructor AS i
    ON c.instructor_id = i.instructor_id;

SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    e.course_id
FROM Student AS s
LEFT JOIN Enrollment AS e
    ON s.student_id = e.student_id
ORDER BY s.student_id;

-- =========================================================
-- USEFUL PORTFOLIO REPORTS
-- =========================================================

SELECT
    d.department_name,
    COUNT(s.student_id) AS number_of_students
FROM Department AS d
LEFT JOIN Student AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY number_of_students DESC;

SELECT
    c.course_code,
    c.course_name,
    COUNT(e.student_id) AS enrolled_students
FROM Course AS c
LEFT JOIN Enrollment AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY enrolled_students DESC;

SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(e.course_id) AS number_of_courses
FROM Student AS s
INNER JOIN Enrollment AS e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(e.course_id) > 1;

SELECT
    c.course_code,
    c.course_name
FROM Course AS c
LEFT JOIN Enrollment AS e
    ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

SELECT
    course_code,
    course_name
FROM Course
WHERE instructor_id IS NULL;

-- =========================================================
-- UPDATE AND DELETE EXAMPLES
-- =========================================================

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
-- DATABASE RELATIONSHIP SUMMARY
-- =========================================================
-- Department 1 ----< Student
-- Department 1 ----< Instructor
-- Department 1 ----< Course
-- Instructor 1 ----< Course
-- Student 1 ----< Enrollment >---- 1 Course
--
-- Student and Course form a many-to-many relationship
-- through the Enrollment junction table.
