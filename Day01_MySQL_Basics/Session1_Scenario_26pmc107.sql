/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : CityCare Hospital Database Design
Purpose      : Creates a hospital database with  Department, Doctor, Patient, and Appointment tables.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
Tables Created:
1. department
2. doctor
3. patient
4. appointment
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. FOREIGN KEY
6. CHECK
7. DEFAULT
--------------------------------------------------
*/

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS citycare_db;

-- Select the database
USE citycare_db;

-- Step 2: Create DEPARTMENT table
-- Stores hospital department information.
CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

-- Step 3: Create DOCTOR table
-- Each doctor must belong to one department.

CREATE TABLE doctor
(
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    medical_registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Step 4: Create PATIENT table
-- Stores patient details and validates blood groups.

CREATE TABLE patient
(
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- Step 5: Create APPOINTMENT table
-- Links patients and doctors for appointments.

CREATE TABLE appointment
(
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),
    CHECK (appointment_status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);


-- Step 6: Verify database structure

SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


-- Step 7: Populate the database
-- 1. Insert department records
INSERT INTO department
(department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 4);

-- View department records
SELECT * FROM department;


-- 2. Insert doctor records
INSERT INTO doctor
(medical_registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Arun Kumar', 'Cardiologist', 'arun@citycare.com', 1),
('MED1002', 'Dr. Priya Sharma', 'Pediatrician', 'priya@citycare.com', 2),
('MED1003', 'Dr. Rahul Nair', 'Orthopedic Surgeon', 'rahul@citycare.com', 3),
('MED1004', 'Dr. Meera Joseph', 'General Physician', 'meera@citycare.com', 4);

-- View doctor records
SELECT * FROM doctor;

-- 3. Insert patient records
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Akhil Raj', '2000-05-15', '9876543210', 'A+'),
('Anjali Menon', '1998-08-20', '9876543211', 'B+'),
('Vishnu Das', '2002-03-10', '9876543212', 'O+'),
('Neha Thomas', '1995-11-25', '9876543213', 'AB-');

-- View patient records
SELECT * FROM patient;

-- 4. Insert appointment records
INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id, appointment_status)
VALUES
('2026-12-10 10:00:00', 1, 1, 'Scheduled'),
('2026-12-10 11:00:00', 2, 2, 'Completed'),
('2026-12-11 09:30:00', 3, 3, 'Scheduled'),
('2026-12-11 14:00:00', 4, 4, 'Cancelled');

-- View appointment records
SELECT * FROM appointment;


-- Step 8: Test Constraints
-- Experiment 1: FOREIGN KEY violation.

INSERT INTO doctor
(medical_registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED1099', 'Dr. Test Doctor', 'Cardiologist', 'test@citycare.com', 99);
-- Result:MySQL Error (1452): Cannot add or update a child row: a foreign key constraint fails (`citycare_db`.`doctor`, CONSTRAINT `doctor_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`))

-- Experiment 2: CHECK constraint violation
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2000-01-01', '9876543299', 'C+');
-- Result:MySQL Error (3819): Check constraint 'patient_chk_1' is violated.

-- Experiment 3: UNIQUE constraint violation
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Duplicate Patient', '1999-02-10', '9876543210', 'A-');
-- Result:MySQL Error (1062): Duplicate entry '9876543210' for key 'patient.phone_number'

-- Experiment 4: NOT NULL constraint violation
INSERT INTO doctor
(medical_registration_number, specialization, email, department_id)
VALUES
('MED1098', 'Cardiologist', 'missingname@citycare.com', 1);
-- Result:MySQL Error (1364): Field 'doctor_name' doesn't have a default value

-- Step 9: Final verification
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;