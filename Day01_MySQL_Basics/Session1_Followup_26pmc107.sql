/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Part A - Populating the Database
Purpose      : Inserts additional records into the department, student, and course tables.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
SQL Concepts used:
1. INSERT INTO
2. VALUES
3. Multiple Row Insertion
--------------------------------------------------
*/

USE college_db;

-- 1. Insert additional departments
INSERT INTO department
(department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

-- View department records
SELECT * FROM department;

-- 2. Insert additional students
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera.joseph@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- View student records
SELECT * FROM student;

-- 3. Insert courses
INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- View course records
SELECT * FROM course;
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Part B - Modifying Data (UPDATE & DELETE)
Purpose      : Updates student and course records and demonstrates deletion with foreign key constraints.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
SQL Concepts used:
1. UPDATE
2. SET
3. WHERE
4. DELETE
5. Foreign Key Constraint
6. Safe Delete Practice
--------------------------------------------------
*/

USE college_db;

-- Exercise 1: Update a single record
-- Update Arun Kumar's department to Commerce (department_id = 2)
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

-- View the updated student record
SELECT * FROM student
WHERE student_name = 'Arun Kumar';


-- Exercise 2: Update multiple records
-- Increase the fee of all courses by 10%
UPDATE course
SET course_fee = course_fee * 1.10;

-- View updated course records
SELECT * FROM course;


-- Exercise 3: Delete a record
-- Delete Amit Singh's student record
DELETE FROM student
WHERE student_name = 'Amit Singh';

-- Verify the deletion
SELECT * FROM student
WHERE student_name = 'Amit Singh';


-- Exercise 4: Safe delete practice
-- Try deleting the Science department (department_id = 3)
DELETE FROM department
WHERE department_id = 3;

-- Result:MySQL Error (1451): Cannot delete or update a parent row: a foreign key constraint fails (`college_db`.`student`, CONSTRAINT `student_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`))

-- View department records
SELECT * FROM department;

-- View students belonging to Science
SELECT * FROM student
WHERE department_id = 3;
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Part C - Altering Table Structure
Purpose      : Modifies existing table structures by adding, modifying, and dropping columns.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
SQL Concepts used:
1. ALTER TABLE
2. ADD COLUMN
3. MODIFY COLUMN
4. DROP COLUMN
--------------------------------------------------
*/

USE college_db;


-- Exercise 5: Add a new column
-- Add phone_number column to the student table
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);
-- View the updated student table structure
DESCRIBE student;


-- Exercise 6: Modify a column
-- Change student_name from VARCHAR(60) to VARCHAR(100)
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);
-- View the updated student table structure
DESCRIBE student;

-- Exercise 7: Drop a column
-- Remove the building column from the department table
ALTER TABLE department
DROP COLUMN building;

-- View the updated department table structure
DESCRIBE department;
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Part D - Querying Data
Purpose      : Retrieves and analyses data using filtering, sorting, aggregation, grouping, and joining operations.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
SQL Concepts used:
1. SELECT
2. WHERE
3. AND / OR
4. LIKE
5. ORDER BY
6. DESC
7. COUNT()
8. AVG()
9. GROUP BY
10. INNER JOIN
--------------------------------------------------
*/
USE college_db;


-- Exercise 8: Basic filtering with AND/OR
-- Find students older than 20 belonging to department_id 1
SELECT *
FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Pattern matching with LIKE
-- Find students whose email ends with @gmail.com

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting results
-- List all students by admission_date in descending order
SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise 11: Aggregation (COUNT, AVG)
-- Find the total number of students
SELECT COUNT(*) AS total_students
FROM student;

-- Find the average age of all students

SELECT AVG(age) AS average_age
FROM student;


-- Exercise 12: Grouping data (GROUP BY)
-- Find the number of students in each department

SELECT
    department_id,
    COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- Exercise 13: Joining tables (INNER JOIN)
-- Display student name, email, and department name
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;
