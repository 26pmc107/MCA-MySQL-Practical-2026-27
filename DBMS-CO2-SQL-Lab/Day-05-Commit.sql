/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 5
Topic        : Transaction management - COMMIT
Purpose      : Permanently saves an approved programme fee update
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 5: Transaction management - COMMIT
-- Objective: Display the existing fee of a selected training programme.

SELECT ProgramID, ProgramName, Fee
FROM TrainingProgramsv
WHERE ProgramID = 202;

-- Start a transaction before modifying the programme fee.
START TRANSACTION;

-- Objective: Increase the selected programme fee by 500.

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 202;

-- Verify the updated fee before committing.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

-- Objective: Permanently save the fee update.

COMMIT;

-- Verify that the committed fee remains available.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;
