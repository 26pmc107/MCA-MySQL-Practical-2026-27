/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 3
Topic        : Deleting records
Purpose      : Deletes selected registrations and observes foreign-key behaviour
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 3: Deleting records
-- Objective: Delete a registration using its RegistrationID.

DELETE FROM Registrations
WHERE RegistrationID = 312;

-- Verify that the selected registration was deleted.
SELECT COUNT(*) FROM Registrations
WHERE RegistrationID = 312;

-- Objective: Delete all registrations whose status is Cancelled.

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify that no cancelled registrations remain.
SELECT * FROM Registrations
WHERE Status != 'Cancelled';

-- Objective: Delete registrations belonging to a particular training programme.

DELETE FROM Registrations
WHERE ProgramID = 204;

-- Verify that registrations for the selected programme were deleted.
SELECT COUNT(*) FROM Registrations
WHERE ProgramID = 204;

-- Objective: Attempt to delete a student who has an associated registration.


DELETE FROM Students
WHERE StudentID = 101;
-- error:MySQL Error (1451): Cannot delete or update a parent row: a foreign key constraint fails (`college_db`.`registrations`, CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`))

-- Verify the student and associated registrations.
SELECT * FROM Students
WHERE StudentID = 101;

SELECT * FROM Registrations
WHERE StudentID = 101;
