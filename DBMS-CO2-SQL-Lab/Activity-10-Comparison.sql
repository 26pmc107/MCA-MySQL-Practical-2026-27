/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 10
Topic        : Conditional restrictions - Comparison operators
Purpose      : Filters students, programmes and registrations using comparisons
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 10: Using comparison operators
-- Objective: Display students whose CGPA is greater than 8.0.

SELECT * FROM Students
WHERE CGPA > 8.0;

-- Objective: Display students whose CGPA is less than 6.0.

SELECT * FROM Students
WHERE CGPA < 6.0;

-- Objective: Display students whose CGPA is equal to 8.5.

SELECT * FROM Students
WHERE CGPA = 8.5;

-- Objective: Display students whose CGPA is not equal to 7.0.

SELECT * FROM Students
WHERE CGPA <> 7.0;

-- Objective: Display students whose CGPA is greater than or equal to 7.0.

SELECT * FROM Students
WHERE CGPA >= 7.0;

-- Objective: Display students whose CGPA is less than or equal to 6.5.

SELECT * FROM Students
WHERE CGPA <= 6.5;

-- Objective: Display training programmes whose fees are greater than ₹5,000.

SELECT * FROM TrainingPrograms
WHERE Fee > 5000;

-- Objective: Display registrations where the score is less than 50.

SELECT * FROM Registrations
WHERE Score < 50;
