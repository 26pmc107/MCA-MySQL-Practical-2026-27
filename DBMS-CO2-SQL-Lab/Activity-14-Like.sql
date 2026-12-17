/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 14
Topic        : Using LIKE
Purpose      : Searches names and programme titles using wildcard patterns
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 14: Using LIKE
-- Objective: Display students whose names begin with the letter 'A'.

SELECT * FROM Students
WHERE StudentName LIKE 'A%';

-- Objective: Display students whose names end with the letter 'a'.

SELECT * FROM Students
WHERE StudentName LIKE '%a';

-- Objective: Display students whose names contain the letter sequence 'an'.

SELECT * FROM Students
WHERE StudentName LIKE '%an%';

-- Objective: Display students whose names have 'a' as the second character.

SELECT * FROM Students
WHERE StudentName LIKE '_a%';

-- Objective: Display training programmes whose names contain the word 'Java'.

SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

-- Objective: Display students whose names contain exactly five characters.

SELECT * FROM Students
WHERE StudentName LIKE '_____';
