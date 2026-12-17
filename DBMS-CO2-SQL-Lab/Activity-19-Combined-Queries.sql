/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 19
Topic        : Combining logical operators
Purpose      : Combines AND, OR, NOT and parentheses in SELECT queries
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 19: Combining logical operators
-- Objective: Display MCA students whose CGPA is greater than 8.0
-- and who are in Semester 2 or Semester 4.

SELECT * FROM Students
WHERE Department = 'MCA'
  AND CGPA > 8.0
  AND Semester IN (2, 4);

-- Objective: Display MCA or MBA students who have a CGPA greater than 7.5.

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA')
  AND CGPA > 7.5;

-- Objective: Display registrations that are Completed with score > 70
-- or Registered with score > 80.

SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
   OR (Status = 'Registered' AND Score > 80);

-- Objective: Display students who are NOT from Kottayam
-- and have a CGPA greater than 7.0.

SELECT * FROM Students
WHERE City <> 'Kottayam'
  AND CGPA > 7.0;

-- Objective: Display students whose CGPA is between 7.0 and 9.0
-- and who belong to either MCA or MBA.

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
  AND Department IN ('MCA', 'MBA');
