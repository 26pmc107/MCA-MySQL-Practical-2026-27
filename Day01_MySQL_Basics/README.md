
# MySQL Practical – Day 01: MySQL Basics

A collection of MySQL practical exercises covering database creation, table creation, constraints, data manipulation, table structure modification, data querying, and an individual assignment.

## Overview

This practical demonstrates how to:

- Create databases using `CREATE DATABASE IF NOT EXISTS`.
- Select databases using `USE`.
- Create tables with appropriate data types.
- Implement constraints such as `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, and `FOREIGN KEY`.
- Insert single and multiple records into tables.
- Test database constraints by executing invalid SQL statements.
- Modify records using `UPDATE` and `DELETE`.
- Modify table structures using `ALTER TABLE`.
- Retrieve data using filtering, sorting, and pattern matching.
- Perform aggregate operations using `COUNT()` and `AVG()`.
- Group records using `GROUP BY`.
- Retrieve related records using `INNER JOIN`.
- Create and verify a library database as an individual assignment.

## Files

| File | Description |
|---|---|
| `01_database_creation.sql` | Creates and selects the `college_db` database. |
| `02_department_table.sql` | Creates the `department` table. |
| `03_course_table.sql` | Creates the `course` table with appropriate constraints. |
| `04_student_table.sql` | Creates the `student` table and establishes a foreign key relationship with `department`. |
| `05_Testing_Constraints.sql` | Inserts records and tests different database constraints. |
| `Session1_Followup_26pmc107.sql` | Contains Parts A, B, C, and D covering data population, modification, table alteration, and querying. |
| `Session1_MySQL_26PMC107.sql` | Final individual assignment: creates the `library_db` database with BOOK and MEMBER tables. |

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

**Course:** MySQL Practical  
**Session:** Day 01 – MySQL Basics  
**Date:** 06 December 2026
