/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 17
Topic        : Using OR
Purpose      : Filters records that satisfy at least one of multiple conditions
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 17: Using OR
-- Objective: Display students belonging to either the MCA or MBA department.

SELECT * FROM Students
WHERE Department = 'MCA'
   OR Department = 'MBA';

-- Objective: Display students from either Kottayam or Idukki.

SELECT * FROM Students
WHERE City = 'Kottayam'
   OR City = 'Idukki';

-- Objective: Display students whose CGPA is greater than 8.5 or whose semester is 4.

SELECT * FROM Students
WHERE CGPA > 8.5
   OR Semester = 4;

-- Objective: Display registrations whose status is either Registered or Completed.

SELECT * FROM Registrations
WHERE Status = 'Registered'
   OR Status = 'Completed';
