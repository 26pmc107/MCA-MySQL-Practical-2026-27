/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : DROP TABLE and IF EXISTS
Purpose      : Demonstrates dropping temporary tables, using IF EXISTS and FOREIGN KEY constraints.
Author       : Ajay M Mathew
Date         : 13-12-2026
--------------------------------------------------
Commands used:
1. CREATE TABLE
2. INSERT INTO
3. DROP TABLE
4. SHOW TABLES
5. DROP TABLE IF EXISTS
6. FOREIGN KEY Constraint
--------------------------------------------------
*/

USE college_db;


-- Q16. Create and drop a temporary test table

CREATE TABLE temp_test(id INT PRIMARY KEY,note VARCHAR(50));

-- Insert one record
INSERT INTO temp_test
VALUES (1, 'Temporary test record');

-- Display the record
SELECT * FROM temp_test;

-- Drop the table
DROP TABLE temp_test;

-- Verify that the table no longer exists
SHOW TABLES;


-- Q17. Drop department_copy only if it exists

DROP TABLE IF EXISTS department_copy;

-- IF EXISTS prevents an error if the table
-- does not exist.
-- It is useful when re-running lab scripts
-- because the script can execute without
-- stopping due to a missing table.


-- Q18. DROP TABLE with FOREIGN KEY Constraint

-- Display student records
SELECT * FROM student;

-- Display department records
SELECT * FROM department;

-- The following statement is NOT executed:
-- DROP TABLE department;

-- Explanation:
-- The student table contains a FOREIGN KEY
-- referencing the department table.
--
-- Therefore, MySQL prevents dropping the
-- department table while the foreign key
-- constraint exists.
--
-- Steps to safely drop the department table:
--
-- 1. Identify the FOREIGN KEY constraint
--    in the student table.
--
-- 2. Drop the FOREIGN KEY constraint
--    from the student table.
--
-- 3. Drop the department table if required.
