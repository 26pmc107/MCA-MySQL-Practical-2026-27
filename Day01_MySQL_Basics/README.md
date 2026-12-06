
# MySQL Practical – Day 01: MySQL Basics

A collection of MySQL practical exercises covering database creation, table creation, constraints, data manipulation, table structure modification, data querying, and scenario-based database design.

## Overview

This practical demonstrates how to:

- Create databases using `CREATE DATABASE IF NOT EXISTS`.
- Select databases using `USE`.
- Create tables with appropriate data types.
- Implement constraints such as `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, and `FOREIGN KEY`.
- Insert single and multiple records into tables.
- Test database constraints using invalid SQL statements.
- Modify records using `UPDATE` and `DELETE`.
- Modify table structures using `ALTER TABLE`.
- Retrieve data using filtering, sorting, and pattern matching.
- Perform aggregate operations using `COUNT()` and `AVG()`.
- Group records using `GROUP BY`.
- Retrieve related records using `INNER JOIN`.
- Design relational databases based on real-world scenarios.

## Files

| File | Description |
|---|---|
| `01_database_creation.sql` | Creates and selects the `college_db` database. |
| `02_department_table.sql` | Creates the `department` table. |
| `03_course_table.sql` | Creates the `course` table with appropriate constraints. |
| `04_student_table.sql` | Creates the `student` table and establishes a foreign key relationship with `department`. |
| `05_Testing_Constraints.sql` | Inserts records and tests different database constraints. |
| `Session1_Followup_26pmc107.sql` | Contains Parts A, B, C, and D covering data population, modification, table alteration, and querying. |
| `Session1_MySQL_26PMC107.sql` | Final individual assignment: creates the `library_db` database with `BOOK` and `MEMBER` tables. |
| `Session1_Scenario_26PMC107.sql` | Scenario-based assignment: designs the `citycare_db` hospital database with Department, Doctor, Patient, and Appointment tables. |

## Database Tables

### 1. Department

Stores college department information.

**Constraints used:**

1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT

### 2. Course

Stores course details, including course name, course code, duration, fee, and status.

**Constraints used:**

1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT

### 3. Student

Stores student details and links each student to a department using a foreign key.

**Constraints used:**

1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. FOREIGN KEY

## Constraint Testing

The `05_Testing_Constraints.sql` file demonstrates the following experiments:

| Experiment | Constraint | Expected Result |
|---|---|---|
| Duplicate primary key | PRIMARY KEY | Error |
| NULL in a NOT NULL column | NOT NULL | Error |
| Duplicate email | UNIQUE | Error |
| Age below 18 | CHECK | Error |
| Non-existing department ID | FOREIGN KEY | Error |
| Insert without specifying status | DEFAULT | Success |

These experiments help understand how MySQL enforces constraints and prevents invalid data from being inserted.

## Follow-up Exercises

The `Session1_Followup_26pmc107.sql` file contains four parts.

### Part A: Populating the Database

Demonstrates inserting additional records into the department, student, and course tables.

**SQL Concepts:**
- `INSERT INTO`
- `VALUES`
- Multiple Row Insertion

### Part B: Modifying Data (UPDATE & DELETE)

Demonstrates updating student and course records and deleting student and department records.

**SQL Concepts:**
- `UPDATE`
- `SET`
- `WHERE`
- `DELETE`
- Foreign Key Constraint
- Safe Delete Practice

### Part C: Altering Table Structure

Demonstrates modifying existing table structures by adding, modifying, and dropping columns.

**SQL Concepts:**
- `ALTER TABLE`
- `ADD COLUMN`
- `MODIFY COLUMN`
- `DROP COLUMN`

### Part D: Querying Data

Demonstrates retrieving and analysing data using filtering, sorting, aggregation, grouping, and joining operations.

**SQL Concepts:**
- `SELECT`
- `WHERE`
- `AND / OR`
- `LIKE`
- `ORDER BY`
- `DESC`
- `COUNT()`
- `AVG()`
- `GROUP BY`
- `INNER JOIN`

## Final Individual Assignment – Library Database

**Database:** `library_db`

The individual assignment involves creating two tables.

### 1. BOOK Table

| Column | Requirement |
|---|---|
| `book_id` | PRIMARY KEY, AUTO_INCREMENT |
| `title` | NOT NULL |
| `isbn` | UNIQUE |
| `price` | CHECK (price > 0) |
| `publication_year` | CHECK (publication_year >= 1900) |

### 2. MEMBER Table

| Column | Requirement |
|---|---|
| `member_id` | PRIMARY KEY, AUTO_INCREMENT |
| `member_name` | NOT NULL |
| `email` | UNIQUE |
| `membership_type` | DEFAULT 'Regular' |
| `age` | CHECK (age >= 18) |

## Scenario-Based Assignment – CityCare Hospital Database

**Database:** `citycare_db`

This assignment demonstrates the design and implementation of a relational database for a hospital management scenario.

The database contains four tables.

### 1. DEPARTMENT Table

Stores hospital department information.

| Column | Requirement |
|---|---|
| `department_id` | PRIMARY KEY, AUTO_INCREMENT |
| `department_name` | NOT NULL, UNIQUE |
| `floor_number` | NOT NULL |

### 2. DOCTOR Table

Stores doctor details and links each doctor to a department.

| Column | Requirement |
|---|---|
| `doctor_id` | PRIMARY KEY, AUTO_INCREMENT |
| `medical_registration_number` | NOT NULL, UNIQUE |
| `doctor_name` | NOT NULL |
| `specialization` | NOT NULL |
| `email` | NOT NULL, UNIQUE |
| `department_id` | NOT NULL, FOREIGN KEY |

### 3. PATIENT Table

Stores patient information and validates blood groups.

| Column | Requirement |
|---|---|
| `patient_id` | PRIMARY KEY, AUTO_INCREMENT |
| `patient_name` | NOT NULL |
| `date_of_birth` | NOT NULL |
| `phone_number` | NOT NULL, UNIQUE |
| `blood_group` | NOT NULL, CHECK |

**Allowed blood groups:**
- A+, A-
- B+, B-
- AB+, AB-
- O+, O-

### 4. APPOINTMENT Table

Stores appointment details and establishes relationships between doctors and patients.

| Column | Requirement |
|---|---|
| `appointment_id` | PRIMARY KEY, AUTO_INCREMENT |
| `appointment_datetime` | NOT NULL |
| `doctor_id` | NOT NULL, FOREIGN KEY |
| `patient_id` | NOT NULL, FOREIGN KEY |
| `appointment_status` | DEFAULT 'Scheduled', CHECK |

**Allowed appointment statuses:**
- Scheduled
- Completed
- Cancelled

### Constraint Testing

The assignment demonstrates four constraint violations:

| Experiment | Constraint | Expected Result |
|---|---|---|
| Insert doctor with a non-existing department ID | FOREIGN KEY | Error 1452 |
| Insert patient with invalid blood group `C+` | CHECK | Error 3819 |
| Insert patient with an existing phone number | UNIQUE | Error 1062 |
| Insert doctor without a doctor name | NOT NULL | Error 1364 |

**SQL Concepts:**
- Relational Database Design
- Primary and Foreign Keys
- One-to-Many Relationships
- AUTO_INCREMENT
- NOT NULL
- UNIQUE
- CHECK
- DEFAULT
- Referential Integrity
- Constraint Testing

## SQL Concepts Covered

- `CREATE DATABASE IF NOT EXISTS`
- `USE`
- `CREATE TABLE`
- `INSERT INTO`
- `VALUES`
- `UPDATE`
- `SET`
- `DELETE`
- `ALTER TABLE`
- `ADD COLUMN`
- `MODIFY COLUMN`
- `DROP COLUMN`
- `SHOW TABLES`
- `SELECT`
- `SELECT DATABASE()`
- `WHERE`
- `AND`
- `OR`
- `LIKE`
- `ORDER BY`
- `DESC`
- `COUNT()`
- `AVG()`
- `GROUP BY`
- `INNER JOIN`
- `DESCRIBE`
- `PRIMARY KEY`
- `AUTO_INCREMENT`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`
- `FOREIGN KEY`
- `REFERENCES`

## Author

**Ajay M Mathew**
**26PMc107**
**Course:** MySQL Practical  
**Session:** Day 01 – MySQL Basics  
**Date:** 06 December 2026
