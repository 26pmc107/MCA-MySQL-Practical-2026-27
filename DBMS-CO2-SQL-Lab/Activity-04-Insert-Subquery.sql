/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 4
Topic        : Inserting records using a subquery
Purpose      : Inserts scholarship-eligible students using a SELECT subquery
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 4: Inserting records using a subquery
-- Objective: Insert students with CGPA greater than or equal to 8.0
-- into ScholarshipStudents.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- Display all scholarship student records.
SELECT * FROM ScholarshipStudents;

-- Objective: Update a student's CGPA so that the student becomes eligible.

UPDATE Students
SET CGPA = 8.10
WHERE StudentID = 105;

-- Verify the updated CGPA in the original Students table.
SELECT * FROM Students
WHERE StudentID = 105;

-- Objective: Insert newly eligible students using another subquery.
-- NOT EXISTS prevents inserting a StudentID already present in ScholarshipStudents.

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

-- Verify the final scholarship student records.
SELECT * FROM ScholarshipStudents;
