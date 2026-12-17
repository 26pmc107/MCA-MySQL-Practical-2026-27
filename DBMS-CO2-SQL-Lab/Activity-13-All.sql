/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 13
Topic        : Using ALL with a subquery
Purpose      : Compares values against every value returned by a subquery
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 13: Using ALL with a subquery
-- Objective: Display students whose CGPA is greater than ALL CGPAs
-- of students belonging to the specified BCA department.

SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- Objective: Display registrations whose score is greater than ALL scores
-- obtained by students registered for the specified programme (ProgramID 201).

SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 201
      AND Score IS NOT NULL
);

-- Objective: Display programmes whose fees are greater than ALL fees
-- of programmes conducted by the specified trainer.
-- The comparison set should be non-empty.

SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
