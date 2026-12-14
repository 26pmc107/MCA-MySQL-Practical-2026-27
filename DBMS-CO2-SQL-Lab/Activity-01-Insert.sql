/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Inserting records into tables
Purpose      : Inserts students, training programmes and registrations
Author       : Ajay M Mathew
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 1: Inserting records into tables
-- Objective: Insert at least 10 students with different departments, cities and CGPAs.

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Arun', 'Male', 'MCA', 2, 8.60, 'Kottayam'),
(102, 'Ananya', 'Female', 'MBA', 3, 8.20, 'Idukki'),
(103, 'Rahul', 'Male', 'BCA', 4, 7.40, 'Ernakulam'),
(104, 'Meera', 'Female', 'MCA', 2, 9.10, 'Kozhikode'),
(105, 'Akhil', 'Male', 'BBA', 4, 6.80, 'Kottayam'),
(106, 'Diya', 'Female', 'MBA', 2, 8.00, 'Thrissur'),
(107, 'Nikhil', 'Male', 'BCA', 3, 5.90, 'Idukki'),
(108, 'Anjali', 'Female', 'MCA', 4, 7.80, 'Ernakulam'),
(109, 'Vishnu', 'Male', 'BCom', 2, 6.50, 'Kozhikode'),
(110, 'Sara', 'Female', 'BCA', 3, 8.50, 'Thrissur');

-- Objective: Insert at least 4 training programmes with different fees and durations.

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Java Programming', 'John Mathew', 5000.00, '30 Days'),
(202, 'Python Development', 'Anu Thomas', 6500.00, '45 Days'),
(203, 'Web Development', 'John Mathew', 4000.00, '30 Days'),
(204, 'Data Analytics', 'Riya Nair', 8000.00, '60 Days');

-- Objective: Insert at least 12 registrations with different statuses.
-- The StudentID and ProgramID values must already exist in their parent tables.

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-12-01', 'Registered', NULL),
(302, 102, 202, '2026-12-02', 'Completed', 86),
(303, 103, 203, '2026-12-03', 'Cancelled', 45),
(304, 104, 201, '2026-12-04', 'Completed', 92),
(305, 105, 204, '2026-12-05', 'Registered', NULL),
(306, 106, 202, '2026-12-06', 'Completed', 78),
(307, 107, 203, '2026-12-07', 'Cancelled', 52),
(308, 108, 204, '2026-12-08', 'Registered', NULL),
(309, 109, 201, '2026-12-09', 'Completed', 67),
(310, 110, 202, '2026-12-10', 'Registered', NULL),
(311, 101, 203, '2026-12-11', 'Completed', 81),
(312, 104, 204, '2026-12-12', 'Cancelled', 60);

-- Verify inserted student records.
SELECT * FROM Students;

-- Verify inserted training programme records.
SELECT * FROM TrainingPrograms;

-- Verify inserted registration records.
SELECT * FROM Registrations;
