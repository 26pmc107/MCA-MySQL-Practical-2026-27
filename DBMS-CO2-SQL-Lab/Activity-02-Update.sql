/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 2
Topic        : Updating existing records
Purpose      : Updates student, programme and registration details
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 2: Updating existing records
-- Objective: Change the city of a student whose StudentID is specified.

UPDATE Students
SET City = 'Kottayam'
WHERE StudentID = 105;

-- Verify the updated city.
SELECT * FROM Students
WHERE StudentID = 105;

-- Objective: Update the CGPA of a particular student.

UPDATE Students
SET CGPA = 8.25
WHERE StudentID = 107;

-- Verify the updated CGPA.
SELECT * FROM Students
WHERE StudentID = 107;

-- Objective: Increase the fee of a selected training programme by 10%.

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

-- Verify the revised programme fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

-- Objective: Change a student's registration status from Registered to Completed.

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 301
  AND Status = 'Registered';

-- Verify the updated registration status.
SELECT * FROM Registrations
WHERE RegistrationID = 301;

-- Objective: Update scores of all students registered for a particular programme.

UPDATE Registrations
SET Score = 75
WHERE ProgramID = 202;

-- Verify scores for the selected programme.
SELECT * FROM Registrations
WHERE ProgramID = 202;

-- Objective: Update the status of all registrations belonging to a particular programme.

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 203;

-- Verify registration statuses for the selected programme.
SELECT * FROM Registrations
WHERE ProgramID = 203;
