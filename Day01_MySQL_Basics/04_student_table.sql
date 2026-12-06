/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Student table creation
Purpose      : Creates a Student table to store student details.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. FOREIGN KEY
*/
USE college_db;
CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,

    student_name VARCHAR(60) NOT NULL,

    email VARCHAR(100) UNIQUE NOT NULL,

    age INT CHECK (age >= 18),

    admission_date DATE NOT NULL,

    status VARCHAR(20) DEFAULT 'Active',

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
-- Display the table structure
DESCRIBE student;