/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table creation
Purpose      : Creates a Course table to store Course details.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT
*/
use college_db;
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE,

    course_duration INT CHECK (course_duration > 0),

    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),

    course_status VARCHAR(20) DEFAULT 'Active'
);
DESCRIBE course;
