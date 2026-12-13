/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : TRUNCATE TABLE and DELETE FROM
Purpose      : Demonstrates table copying, truncating,deleting records and FOREIGN KEY constraints.
Author       : Ajay M Mathew
Date         : 13-12-2026
--------------------------------------------------
Commands used:
1. CREATE TABLE AS SELECT
2. INSERT INTO
3. TRUNCATE TABLE
4. SELECT COUNT(*)
5. DELETE FROM
6. FOREIGN KEY Constraint
--------------------------------------------------
*/

USE college_db;


-- Q13. Create a copy of department table

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert three records
-- Modify values according to department table structure

INSERT INTO department_copy
VALUES
(101, 'Computer Science'),
(102, 'Commerce'),
(103, 'Mathematics');

-- Display records before truncating
SELECT * FROM department_copy;

-- Remove all records
TRUNCATE TABLE department_copy;

-- Verify the table is empty
SELECT COUNT(*) FROM department_copy;


-- Q14. Difference between TRUNCATE and DELETE

-- DELETE removes selected records
DELETE FROM department_copy
WHERE department_id = 101;

-- TRUNCATE removes all records
TRUNCATE TABLE department_copy;

-- Differences:
-- 1. TRUNCATE is generally faster than DELETE.
-- 2. DELETE supports WHERE clause, but TRUNCATE does not.
-- 3. TRUNCATE resets AUTO_INCREMENT.
-- 4. DELETE can be rolled back within a transaction
--    using a transactional storage engine.
--    TRUNCATE causes an implicit commit.


-- Q15. TRUNCATE with FOREIGN KEY Constraint

-- Display department records
SELECT * FROM department;

-- Display student records
SELECT * FROM student;

-- Attempt to truncate the department table
TRUNCATE TABLE department;

-- Error:MySQL Error (1701): Cannot truncate a table referenced in a foreign key constraint (`college_db`.`student`, CONSTRAINT `student_ibfk_1`)


-- Safe workaround:
-- Delete child table records first
DELETE FROM student;

-- Then delete parent table records
DELETE FROM department;
