/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 12
Topic        : Using IN
Purpose      : Filters records by matching values in a specified list
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 12: Using IN
-- Objective: Display students belonging to MCA, MBA or BCA departments.

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- Objective: Display students from Kottayam, Idukki or Ernakulam.

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- Objective: Display registrations whose status is Registered or Completed.

SELECT * FROM Registrations
WHERE Status IN ('Registered', 'Completed');

-- Objective: Display training programmes conducted by either of two specified trainers.

SELECT * FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Thomas');

-- Objective: Display students belonging to Semester 2, 3 or 4.

SELECT * FROM Students
WHERE Semester IN (2, 3, 4);
