/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 9
Topic        : Using DISTINCT
Purpose      : Retrieves unique departments, cities, statuses and combinations
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 9: Using DISTINCT
-- Objective: Display the different departments represented in Students.

SELECT DISTINCT Department
FROM Students;

-- Objective: Display the different cities from which students come.

SELECT DISTINCT City
FROM Students;

-- Objective: Display the different registration statuses.

SELECT DISTINCT Status
FROM Registrations;

-- Objective: Display the different semesters represented in Students.

SELECT DISTINCT Semester
FROM Students;

-- Objective: Display unique combinations of Department and City.

SELECT DISTINCT Department, City
FROM Students;

-- Objective: Display the different training programmes for which students have registered.

SELECT DISTINCT TP.ProgramID, TP.ProgramName
FROM TrainingPrograms AS TP
INNER JOIN Registrations AS R
    ON TP.ProgramID = R.ProgramID;
