/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 16
Topic        : Using AND
Purpose      : Filters records that satisfy multiple conditions simultaneously
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 16: Using AND
-- Objective: Display MCA students whose CGPA is greater than 7.5.

SELECT * FROM Students
WHERE CGPA > 7.5
  AND Department = 'MCA';

-- Objective: Display students whose CGPA is greater than 8.0 and are in Semester 2.

SELECT * FROM Students
WHERE CGPA > 8.0
  AND Semester = 2;

-- Objective: Display students from Kottayam whose CGPA is greater than 7.0.

SELECT * FROM Students
WHERE City = 'Kottayam'
  AND CGPA > 7.0;

-- Objective: Display completed registrations whose score is greater than 70.

SELECT * FROM Registrations
WHERE Status = 'Completed'
  AND Score > 70;
