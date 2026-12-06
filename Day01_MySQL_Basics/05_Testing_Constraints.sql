/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Constraint testing
Purpose      : Inserts data  into the tables to test constraints
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------

SQL Concepts used:
1. INSERT INTO
2. VALUES
3. Multiple Row Insertion
*/
use college_db;

-- Inserting data into department table.
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

-- View the records
SELECT * FROM department;

-- Inserting data into department table.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- View the records
SELECT * FROM student;

-- Try inserting a student with an existing student ID

INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'Arun Kumar', 'arun1@gmail.com', 20, '2026-06-01', 1);
-- Result:MySQL Error (1062): Duplicate entry '1' for key 'student.PRIMARY'

-- Try inserting a student without providing a student name
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'student2@gmail.com', 21, '2026-06-01', 1);
-- Result:MySQL Error (1048): Column 'student_name' cannot be null

-- Try inserting another student using an existing email
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul Kumar', 'arun@gmail.com', 22, '2026-06-01', 1);
-- Result:MySQL Error (1062): Duplicate entry 'arun@gmail.com' for key 'student.email'

-- Try inserting a student with age 15
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anand Raj', 'anand@gmail.com', 15, '2026-06-01', 1);
-- Result:MySQL Error (3819): Check constraint 'student_chk_1' is violated.

-- Try inserting a student with a non-existing department ID
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Vishnu Raj', 'vishnu@gmail.com', 21, '2026-06-01', 99);
-- Result:MySQL Error (1452): Cannot add or update a child row: a foreign key constraint fails (`college_db`.`student`, CONSTRAINT `student_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`))

-- Insert a student without specifying status
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Meera Nair', 'meera@gmail.com', 21, '2026-06-01', 1);

-- Display the inserted record
SELECT * FROM student
WHERE email = 'meera@gmail.com';