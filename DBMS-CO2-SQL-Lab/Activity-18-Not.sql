/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 18
Topic        : Using NOT
Purpose      : Excludes records matching specified conditions
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 18: Using NOT
-- Objective: Display all students who do NOT belong to the MCA department.

SELECT * FROM Students
WHERE NOT Department = 'MCA';

-- Objective: Display registrations whose status is NOT Cancelled.

SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';

-- Objective: Display students whose CGPA is NOT between 6.0 and 8.0.

SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

-- Objective: Display students who are NOT from Kottayam or Idukki.

SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

-- Objective: Display programmes whose fees are NOT between ₹3,000 and ₹8,000.

SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
