-- University Students Database
-- 03 - Insert Sample Data
-- Technology: MySQL

USE university_db;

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
