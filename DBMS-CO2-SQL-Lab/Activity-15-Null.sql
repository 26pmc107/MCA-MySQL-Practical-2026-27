/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 15
Topic        : Using IS NULL and IS NOT NULL
Purpose      : Identifies records with missing and available optional values
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 15: Using IS NULL and IS NOT NULL
-- Objective: Display students whose City is NULL.

SELECT * FROM Students
WHERE City IS NULL;

-- Objective: Display students whose City is NOT NULL.

SELECT * FROM Students
WHERE City IS NOT NULL;

-- Objective: Display registrations whose Score is NULL.

SELECT * FROM Registrations
WHERE Score IS NULL;

-- Objective: Display registrations whose Score is NOT NULL.

SELECT * FROM Registrations
WHERE Score IS NOT NULL;

-- Objective: Display students whose CGPA is NULL, if such records exist.

SELECT * FROM Students
WHERE CGPA IS NULL;

-- Optional setup example: Make one registration score NULL for testing.
-- Run only if you need to create a NULL score record.
-- UPDATE Registrations
-- SET Score = NULL
-- WHERE RegistrationID = 301;
