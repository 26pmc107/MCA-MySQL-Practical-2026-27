/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 6
Topic        : Transaction management - ROLLBACK
Purpose      : Reverses an uncommitted fee update and demonstrates COMMIT
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 6: Transaction management - ROLLBACK
-- Objective: Display the current fee of a training programme.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

-- Start a transaction.
START TRANSACTION;

-- Objective: Temporarily change the fee to an incorrect amount.

UPDATE TrainingPrograms
SET Fee = 99999
WHERE ProgramID = 203;

-- Display the modified fee before rollback.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

-- Objective: Undo the uncommitted update.

ROLLBACK;

-- Verify that the original fee has been restored.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

-- Objective: Perform another update and permanently save it.

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 250
WHERE ProgramID = 203;

-- Verify the second update before committing.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

COMMIT;

-- Verify that the committed update remains.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;
