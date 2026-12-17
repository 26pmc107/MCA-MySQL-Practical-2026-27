/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 8
Topic        : Arithmetic operators in SQL statements
Purpose      : Performs calculations on programme fees, CGPAs and scores
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 8: Arithmetic operators in SQL statements
-- Objective: Display programme fee with an additional ₹500 administrative charge.

SELECT ProgramName, Fee, Fee + 500 AS Fee_With_Admin_Charge
FROM TrainingPrograms;

-- Objective: Display programme fee after a 10% increase.

SELECT ProgramName, Fee, Fee * 1.10 AS Fee_After_10_Percent_Increase
FROM TrainingPrograms;

-- Objective: Display programme fee after a 15% discount.

SELECT ProgramName, Fee, Fee * 0.85 AS Fee_After_15_Percent_Discount
FROM TrainingPrograms;

-- Objective: Display each student's CGPA multiplied by 10.

SELECT StudentName, CGPA, CGPA * 10 AS Percentage_Equivalent
FROM Students;

-- Objective: Display CGPA and its difference from 8.0.

SELECT StudentName, CGPA, CGPA - 8.0 AS Difference_From_8
FROM Students;

-- Objective: Display registration scores increased by 5 bonus marks.

SELECT RegistrationID, Score, Score + 5 AS Score_With_Bonus
FROM Registrations;

-- Objective: Display remaining fee after deducting a ₹1,000 advance payment.

SELECT ProgramName, Fee, Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;
