# MySQL Practical – Day 01: MySQL Basics

A collection of MySQL practical exercises covering database creation, table creation, constraints, data manipulation, table structure modification, data querying, table copying, `TRUNCATE`, `DELETE`, `DROP TABLE`, and scenario-based database design.

**Course:** MCA MySQL Practical  
**Academic Year:** 2026–2027  
**Author:** Ajay M Mathew  
**Register Number:** 26PMc107  
**Date:** 06 December 2026

---

## Overview

This practical demonstrates how to:

- Create databases using `CREATE DATABASE IF NOT EXISTS`.
- Select databases using `USE`.
- Create tables with appropriate data types.
- Implement `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, and `FOREIGN KEY` constraints.
- Insert single and multiple records into tables.
- Test database constraints using invalid SQL statements.
- Modify records using `UPDATE` and `DELETE`.
- Modify table structures using `ALTER TABLE`.
- Retrieve data using filtering, sorting, and pattern matching.
- Perform aggregate operations using `COUNT()` and `AVG()`.
- Group records using `GROUP BY`.
- Retrieve related records using `INNER JOIN`.
- Copy tables using `CREATE TABLE ... AS SELECT`.
- Remove records using `DELETE` and `TRUNCATE TABLE`.
- Drop tables using `DROP TABLE` and `DROP TABLE IF EXISTS`.
- Understand foreign key restrictions when truncating or dropping referenced tables.
- Design relational databases based on real-world scenarios.

## Files

| File | Description |
|---|---|
| `01_database_creation.sql` | Creates and selects the `college_db` database. |
| `02_department_table.sql` | Creates the `department` table. |
| `03_course_table.sql` | Creates the `course` table with appropriate constraints. |
| `04_student_table.sql` | Creates the `student` table and establishes a foreign key relationship with `department`. |
| `05_Testing_Constraints.sql` | Inserts records and tests different database constraints. |
| `07_truncate_table_11-12-2026.sql` | Covers table copying, `TRUNCATE TABLE`, `DELETE FROM`, and foreign key restrictions. |
| `08_drop_table_11-12-2026.sql` | Covers dropping tables, `DROP TABLE IF EXISTS`, and foreign key restrictions. |
| `Session1_Followup_26pmc107.sql` | Contains Parts A, B, C, and D covering data population, modification, table alteration, and querying. |
| `Session1_MySQL_26PMC107.sql` | Final individual assignment: creates the `library_db` database with `BOOK` and `MEMBER` tables. |
| `Session1_Scenario_26pmc107.sql` | Scenario-based assignment: designs the `citycare_db` hospital database with Department, Doctor, Patient, and Appointment tables. |

---

# Part 1: College Database

**Database:** `college_db`

The first part focuses on creating a college database with three related tables: `department`, `course`, and `student`.

## 1. Database Creation

The `01_database_creation.sql` file creates the database if it does not already exist, selects it, and displays the currently selected database.

```sql
CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;
SELECT DATABASE();
```

**Execution output**

![College database creation](../Screenshots/Day_01/01_Database_Creation.png)

## 2. Table Creation

### 2.1 Department

Stores college department information.

**Constraints used:** `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `DEFAULT`.

![Department table structure](../Screenshots/Day_01/02_Department_table.png)

### 2.2 Course

Stores course details, including course name, course code, duration, fee, and status.

**Constraints used:** `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`.

![Course table structure](../Screenshots/Day_01/03_Course_table.png)

### 2.3 Student

Stores student details and links each student to a department using a foreign key.

**Constraints used:** `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, `CHECK`, `FOREIGN KEY`.

![Student table structure](../Screenshots/Day_01/04_student_table.png)

## 3. Constraint Testing

The `05_Testing_Constraints.sql` file inserts valid records and tests invalid statements to demonstrate how MySQL enforces integrity constraints.

| Experiment | Constraint | Expected Result |
|---|---|---|
| Duplicate primary key | `PRIMARY KEY` | Error |
| NULL in a `NOT NULL` column | `NOT NULL` | Error |
| Duplicate email | `UNIQUE` | Error |
| Age below 18 | `CHECK` | Error |
| Non-existing department ID | `FOREIGN KEY` | Error |
| Insert without specifying status | `DEFAULT` | Success |

**Department constraint test**

![Department constraint testing](../Screenshots/Day_01/05_1_Department.png)

**Student constraint test**

![Student constraint testing](../Screenshots/Day_01/05_2_Student.png)

**Additional constraint test output**

![Specific constraint test output](../Screenshots/Day_01/05_3_Specific.png)

These experiments demonstrate how MySQL prevents invalid or inconsistent data from being inserted.

---

# Part 2: Follow-up Exercises

The `Session1_Followup_26pmc107.sql` file contains four parts covering data population, modification, table alteration, and querying.

## Part A: Populating the Database

Demonstrates inserting additional records into the department, student, and course tables.

**SQL concepts:** `INSERT INTO`, `VALUES`, multiple-row insertion.

## Part B: Modifying Data (UPDATE & DELETE)

Demonstrates updating student and course records and deleting student and department records.

**SQL concepts:** `UPDATE`, `SET`, `WHERE`, `DELETE`, foreign key constraint, safe delete practice.

## Part C: Altering Table Structure

Demonstrates modifying existing table structures by adding, modifying, and dropping columns.

**SQL concepts:** `ALTER TABLE`, `ADD COLUMN`, `MODIFY COLUMN`, `DROP COLUMN`.

## Part D: Querying Data

Demonstrates retrieving and analysing data using filtering, sorting, aggregation, grouping, and joining operations.

**SQL concepts:** `SELECT`, `WHERE`, `AND`, `OR`, `LIKE`, `ORDER BY`, `DESC`, `COUNT()`, `AVG()`, `GROUP BY`, `INNER JOIN`.

### Follow-up Exercise Outputs

**Exercise 8 – Filtering with AND/OR**

![Follow-up Exercise 8](../Screenshots/Day_01/Followup_Exercise%208.png)

**Exercise 9 – Pattern matching with LIKE**

![Follow-up Exercise 9](../Screenshots/Day_01/Followup_Exercise%209.png)

**Exercise 10 – Sorting results**

![Follow-up Exercise 10](../Screenshots/Day_01/Followup_Exercise%2010.png)

**Exercise 11 – Aggregate functions (COUNT and AVG)**

![Follow-up Exercise 11 COUNT](../Screenshots/Day_01/Followup_Exercise%2011.png)

![Follow-up Exercise 11 AVG](../Screenshots/Day_01/Followup_Exercise%2011_1.png)

**Exercise 12 – Grouping data using GROUP BY**

![Follow-up Exercise 12](../Screenshots/Day_01/Followup_Exercise%2012.png)

**Exercise 13 – Joining tables using INNER JOIN**

![Follow-up Exercise 13](../Screenshots/Day_01/Followup_Exercise%2013.png)

---

# Part 3: Final Individual Assignment – Library Database

**SQL file:** `Session1_MySQL_26PMC107.sql`  
**Database:** `library_db`

The individual assignment involves creating two tables: `BOOK` and `MEMBER`.

## 1. BOOK Table

| Column | Requirement |
|---|---|
| `book_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `title` | `NOT NULL` |
| `isbn` | `UNIQUE` |
| `price` | `CHECK (price > 0)` |
| `publication_year` | `CHECK (publication_year >= 1900)` |

## 2. MEMBER Table

| Column | Requirement |
|---|---|
| `member_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `member_name` | `NOT NULL` |
| `email` | `UNIQUE` |
| `membership_type` | `DEFAULT 'Regular'` |
| `age` | `CHECK (age >= 18)` |

### Execution Outputs

**Database tables**

![Library database tables](../Screenshots/Day_01/session1_mysql_01.png)

**BOOK table structure**

![Library BOOK table structure](../Screenshots/Day_01/session1_mysql_02.png)

**MEMBER table structure**

![Library MEMBER table structure](../Screenshots/Day_01/session1_mysql_03.png)

**Additional execution output**

![Library database execution output](../Screenshots/Day_01/session1_mysql_05.png)

---

# Part 4: Scenario-Based Assignment – CityCare Hospital Database

**SQL file:** `Session1_Scenario_26pmc107.sql`  
**Database:** `citycare_db`

This assignment demonstrates the design and implementation of a relational database for a hospital management scenario.

The database contains four tables: `DEPARTMENT`, `DOCTOR`, `PATIENT`, and `APPOINTMENT`.

## 1. DEPARTMENT Table

Stores hospital department information.

| Column | Requirement |
|---|---|
| `department_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `department_name` | `NOT NULL`, `UNIQUE` |
| `floor_number` | `NOT NULL` |

## 2. DOCTOR Table

Stores doctor details and links each doctor to a department.

| Column | Requirement |
|---|---|
| `doctor_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `medical_registration_number` | `NOT NULL`, `UNIQUE` |
| `doctor_name` | `NOT NULL` |
| `specialization` | `NOT NULL` |
| `email` | `NOT NULL`, `UNIQUE` |
| `department_id` | `NOT NULL`, `FOREIGN KEY` |

## 3. PATIENT Table

Stores patient information and validates blood groups.

| Column | Requirement |
|---|---|
| `patient_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `patient_name` | `NOT NULL` |
| `date_of_birth` | `NOT NULL` |
| `phone_number` | `NOT NULL`, `UNIQUE` |
| `blood_group` | `NOT NULL`, `CHECK` |

**Allowed blood groups:**
- A+, A-
- B+, B-
- AB+, AB-
- O+, O-

## 4. APPOINTMENT Table

Stores appointment details and establishes relationships between doctors and patients.

| Column | Requirement |
|---|---|
| `appointment_id` | `PRIMARY KEY`, `AUTO_INCREMENT` |
| `appointment_datetime` | `NOT NULL` |
| `doctor_id` | `NOT NULL`, `FOREIGN KEY` |
| `patient_id` | `NOT NULL`, `FOREIGN KEY` |
| `appointment_status` | `DEFAULT 'Scheduled'`, `CHECK` |

**Allowed appointment statuses:**
- Scheduled
- Completed
- Cancelled

## 5. Constraint Testing

The assignment demonstrates four constraint violations.

| Experiment | Constraint | Expected Result |
|---|---|---|
| Insert doctor with a non-existing department ID | `FOREIGN KEY` | Error 1452 |
| Insert patient with invalid blood group `C+` | `CHECK` | Error 3819 |
| Insert patient with an existing phone number | `UNIQUE` | Error 1062 |
| Insert doctor without a doctor name | `NOT NULL` | Error 1364 |

### Execution Outputs

**Step 1 – Database and table creation**

![CityCare database and tables](../Screenshots/Day_01/Scenerio_step-6_1.png)

**Step 2 – Department table**

![CityCare department table](../Screenshots/Day_01/Scenerio_step-6_2.png)

**Step 3 – Doctor table**

![CityCare doctor table](../Screenshots/Day_01/Scenerio_step-6_3.png)

**Step 4 – Patient and Appointment table structures**

![CityCare patient and appointment table structures](../Screenshots/Day_01/Scenerio_step-6_4.png)


---

# Part 5: TRUNCATE TABLE and DELETE FROM

**SQL file:** `07_truncate_table_11-12-2026.sql`  
**Database:** `college_db`

This practical section demonstrates how to create a copy of an existing table, remove all records using `TRUNCATE TABLE`, delete selected records using `DELETE`, and understand how foreign key relationships affect truncation.

## 1. Creating a Copy of the Department Table (Q13)

The `department_copy` table is created from the structure and data of the existing `department` table using `CREATE TABLE ... AS SELECT`. Three sample records are then inserted into the copied table.

```sql
CREATE TABLE department_copy AS
SELECT * FROM department;

INSERT INTO department_copy
VALUES
(101, 'Computer Science'),
(102, 'Commerce'),
(103, 'Mathematics');

SELECT * FROM department_copy;
```

## 2. Truncating the Table

`TRUNCATE TABLE` removes all records from `department_copy` while keeping the table structure.

```sql
TRUNCATE TABLE department_copy;
SELECT COUNT(*) FROM department_copy;
```

The `COUNT(*)` query verifies that the table contains zero records after truncation.

**Execution output – Before and after TRUNCATE**

![Q13 – Department copy before truncation](../Screenshots/Day_01/07_truncate_table_Q13.png)

![Q13 – Verification after truncation](../Screenshots/Day_01/07_truncate_table_Q13_1.png)

## 3. Difference Between TRUNCATE and DELETE (Q14)

The practical compares `DELETE` and `TRUNCATE TABLE`.

| `DELETE` | `TRUNCATE TABLE` |
|---|---|
| Removes selected records or all records. | Removes all records from a table. |
| Supports a `WHERE` clause. | Does not support a `WHERE` clause. |
| Can be rolled back within a transaction when supported by the storage engine and transaction context. | Causes an implicit commit in MySQL. |
| Does not normally reset the `AUTO_INCREMENT` counter. | Resets the `AUTO_INCREMENT` counter. |
| Generally slower when removing all rows from a large table. | Generally faster for removing all rows. |

Example from the practical:

```sql
DELETE FROM department_copy
WHERE department_id = 101;

TRUNCATE TABLE department_copy;
```

## 4. TRUNCATE with a FOREIGN KEY Constraint (Q15)

The `department` table is referenced by the `student` table through a foreign key. MySQL therefore prevents truncating the parent table while the foreign key relationship exists.

```sql
TRUNCATE TABLE department;
```

**Expected result:** MySQL Error 1701, because the `department` table is referenced by a foreign key constraint in `student`.

The SQL file demonstrates a workaround by deleting the child-table records first and then deleting the parent-table records:

```sql
DELETE FROM student;
DELETE FROM department;
```

This removes the records while respecting the foreign key relationship. It does not remove either table.

---

# Part 6: DROP TABLE and IF EXISTS

**SQL file:** `08_drop_table_11-12-2026.sql`  
**Database:** `college_db`

This section demonstrates how to remove tables, verify their removal, use `IF EXISTS`, and understand foreign key restrictions when dropping a referenced table.

## 1. Creating and Dropping a Temporary Table (Q16)

A temporary test table named `temp_test` is created, populated with one record, and then dropped.

```sql
CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Temporary test record');

SELECT * FROM temp_test;

DROP TABLE temp_test;
SHOW TABLES;
```

The final `SHOW TABLES` statement verifies that `temp_test` no longer exists.

**Execution output – Creating and dropping the test table**

![Q16 – Temporary table creation and execution](../Screenshots/Day_01/08_drop_table_11-12-2026_16.png)

![Q16 – Verification after dropping the table](../Screenshots/Day_01/08_drop_table_11-12-2026_16_1.png)

## 2. Using DROP TABLE IF EXISTS (Q17)

The following statement drops `department_copy` only when the table exists:

```sql
DROP TABLE IF EXISTS department_copy;
```

`IF EXISTS` is useful in lab scripts that may be executed more than once. It prevents an error when the specified table is already absent, allowing the script to continue.

## 3. DROP TABLE with a FOREIGN KEY Constraint (Q18)

The `student` table contains a foreign key that references the `department` table. MySQL prevents dropping the referenced parent table while that foreign key constraint exists.

```sql
-- This statement is intentionally not executed:
-- DROP TABLE department;
```

The SQL file explains the safe approach:

1. Identify the foreign key constraint in the `student` table.
2. Drop the foreign key constraint from the `student` table.
3. Drop the `department` table if it is required.

This demonstrates that foreign key constraints protect relationships between tables and prevent accidental removal of referenced tables.

---


---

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
- `CREATE TABLE ... AS SELECT`
- `TRUNCATE TABLE`
- `DELETE FROM`
- `DROP TABLE`
- `DROP TABLE IF EXISTS`
- `COUNT(*)`
- `SHOW TABLES`
- `DESCRIBE`
- `PRIMARY KEY`
- `AUTO_INCREMENT`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`
- `FOREIGN KEY`
- `REFERENCES`

## Learning Outcomes

After completing this practical session, the following concepts were practised:

1. Creating and selecting MySQL databases.
2. Designing relational database tables.
3. Selecting appropriate SQL data types.
4. Implementing primary and foreign key relationships.
5. Applying integrity constraints.
6. Inserting single and multiple records.
7. Updating and deleting records.
8. Modifying table structures using `ALTER TABLE`.
9. Retrieving and analysing data using filtering, sorting, aggregate functions, grouping, and joins.
10. Identifying constraint violations and understanding MySQL error messages.
11. Designing databases for college, library, and hospital scenarios.
12. Copying existing tables and removing records using `TRUNCATE TABLE` and `DELETE`.
13. Dropping tables safely and understanding the purpose of `IF EXISTS`.
14. Understanding how foreign key constraints affect truncating and dropping referenced tables.

## Conclusion

The Day 01 MySQL practical provided hands-on experience with database creation, relational table design, integrity constraints, data manipulation, and querying. The exercises progressed from basic college database operations to individual library database design, a scenario-based CityCare Hospital database, and practical demonstrations of `TRUNCATE`, `DELETE`, and `DROP TABLE` operations.

---

## Author

**Ajay M Mathew**  
**Register Number:** 26PMc107  
**Course:** MCA – MySQL Practical  
**Session:** Day 01 – MySQL Basics  
**Date:** 06 December 2026

<p align="center">

  **MCA MySQL Practical | Day 01**

</p>
