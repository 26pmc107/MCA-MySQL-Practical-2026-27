/*
--------------------------------------------------
Course       : MySQL Practical
Topic        : Table Creation
Purpose      : Creates tables for student,
               training program and registration
--------------------------------------------------
*/

-- Select the database
USE college_db;

-- 1. Students Table
CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(100),
    Semester INT,
    CGPA DECIMAL(4,2),
    City VARCHAR(50)
);

-- 2. TrainingPrograms Table
CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration VARCHAR(30)
);

-- 3. Registrations Table
CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(30),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

-- 4. ScholarshipStudents Table
CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Department VARCHAR(100),
    CGPA DECIMAL(4,2)
);

-- Verify table creation
SHOW TABLES;

-- Display table structures
DESC Students;
DESC TrainingPrograms;
DESC Registrations;
DESC ScholarshipStudents;