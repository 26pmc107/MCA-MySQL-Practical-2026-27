/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 7
Topic        : Simple SELECT statements
Purpose      : Retrieves all records and selected columns from tables
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 7: Simple SELECT statements
-- Objective: Display all records from the Students table.

SELECT * FROM Students;

-- Objective: Display all records from the TrainingPrograms table.

SELECT * FROM TrainingPrograms;

-- Objective: Display all records from the Registrations table.

SELECT * FROM Registrations;

-- Objective: Display only StudentName, Department and CGPA.

SELECT StudentName, Department, CGPA
FROM Students;

-- Objective: Display only ProgramName and Fee.

SELECT ProgramName, Fee
FROM TrainingPrograms;

-- Objective: Display StudentID, ProgramID and Status.

SELECT StudentID, ProgramID, Status
FROM Registrations;

-- Objective: Display student names and CGPAs using meaningful aliases.

SELECT StudentName AS `Student Name`,
       CGPA AS `Grade Point Average`
FROM Students;
