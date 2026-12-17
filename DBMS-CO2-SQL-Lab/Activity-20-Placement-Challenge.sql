/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 20
Topic        : Consolidated placement officer's report
Purpose      : Combines DML, subqueries, conditions and transaction statements
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 20: Consolidated Placement Officer's Report
-- Objective 1: Display all students belonging to MCA and MBA.

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');

-- Objective 2: Identify students with CGPA above 8.0.

SELECT * FROM Students
WHERE CGPA > 8.0;

-- Objective 3: Identify students whose CGPA is higher than every student in BCA.

SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- Objective 4: Display students from Kottayam, Idukki and Ernakulam.

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- Objective 5: Display students whose names start with 'A' and whose CGPA is above 7.0.

SELECT * FROM Students
WHERE StudentName LIKE 'A%'
  AND CGPA > 7.0;

-- Objective 6: Display students whose CGPA is between 7.0 and 9.0,
-- excluding students from a specified city (Kottayam).

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
  AND City <> 'Kottayam';

-- Objective 7: Identify students who completed training and obtained scores above 75.

SELECT S.StudentID, S.StudentName, R.ProgramID, R.Score
FROM Students AS S
INNER JOIN Registrations AS R
    ON S.StudentID = R.StudentID
WHERE R.Status = 'Completed'
  AND R.Score > 75;

-- Objective 8: Identify students who have not yet received their training scores.

SELECT S.StudentID, S.StudentName, R.RegistrationID, R.ProgramID
FROM Students AS S
INNER JOIN Registrations AS R
    ON S.StudentID = R.StudentID
WHERE R.Score IS NULL;

-- Objective 9: Calculate the training fee after applying a 10% discount.

SELECT ProgramName, Fee, Fee * 0.90 AS Fee_After_10_Percent_Discount
FROM TrainingPrograms;

-- Objective 10: Insert eligible students into ScholarshipStudents using a subquery.
-- NOT EXISTS avoids duplicate StudentID values if the script is re-run.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students AS S
WHERE S.CGPA >= 8.0
  AND NOT EXISTS (
      SELECT 1
      FROM ScholarshipStudents AS SS
      WHERE SS.StudentID = S.StudentID
  );

-- Verify scholarship records.

SELECT * FROM ScholarshipStudents;

-- Objective 11: Update the status of selected registrations.

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID IN (301, 305)
  AND Status = 'Registered';

-- Verify the selected registration statuses.

SELECT * FROM Registrations
WHERE RegistrationID IN (301, 305);

-- Objective 12: Delete cancelled registrations.

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify that cancelled registrations have been deleted.

SELECT * FROM Registrations
WHERE Status = 'Cancelled';

-- Objective 13: Demonstrate a transaction using COMMIT.

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 100
WHERE ProgramID = 201;

-- Verify the update before committing.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

COMMIT;

-- Verify the committed change.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

-- Objective 14: Demonstrate a transaction using ROLLBACK.

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 10000
WHERE ProgramID = 202;

-- Display the temporary value before rollback.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;

ROLLBACK;

-- Verify that the original committed fee is restored.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;
