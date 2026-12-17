# DBMS CO2 SQL Lab

**Scenario:** College Student Training and Placement Management System  
**Database:** `college_db`  
**Course:** MCA – DBMS Practical  
**Academic Year:** 2026–2027

This folder contains the SQL scripts and execution evidence for the DBMS CO2 lab activities. The work is organized around student records, training programmes, registrations, scholarship eligibility, and transaction management.

## Progress overview

All 20 activity SQL scripts are present in this folder. Execution screenshots are currently available for Activities 1–5 only; Activities 6–20 still need their execution evidence added after testing. A script being present does not by itself confirm that it has been executed successfully.

| Activity | Topic | SQL script | Repository evidence |
|---:|---|---|---|
| 1 | INSERT records | `Activity-01-Insert.sql` | Script + screenshots |
| 2 | UPDATE records | `Activity-02-Update.sql` | Script + screenshots |
| 3 | DELETE records and foreign-key behaviour | `Activity-03-Delete.sql` | Script + screenshots |
| 4 | INSERT using a subquery | `Activity-04-Insert-Subquery.sql` | Script + screenshots |
| 5 | Transaction management – COMMIT | `Activity-05-Commit.sql` | Script + screenshot |
| 6 | Transaction management – ROLLBACK | `Activity-06-Rollback.sql` | Script available |
| 7 | Simple SELECT | `Activity-07-Simple-Select.sql` | Script available |
| 8 | Arithmetic operators | `Activity-08-Arithmetic.sql` | Script available |
| 9 | DISTINCT | `Activity-09-Distinct.sql` | Script available |
| 10 | Comparison operators | `Activity-10-Comparison.sql` | Script available |
| 11 | BETWEEN | `Activity-11-Between.sql` | Script available |
| 12 | IN | `Activity-12-In.sql` | Script available |
| 13 | ALL and subqueries | `Activity-13-All.sql` | Script available |
| 14 | LIKE | `Activity-14-Like.sql` | Script available |
| 15 | NULL conditions | `Activity-15-Null.sql` | Script available |
| 16 | AND | `Activity-16-And.sql` | Script available |
| 17 | OR | `Activity-17-Or.sql` | Script available |
| 18 | NOT | `Activity-18-Not.sql` | Script available |
| 19 | Combined logical operators | `Activity-19-Combined-Queries.sql` | Script available |
| 20 | Placement Officer's Report | `Activity-20-Placement-Challenge.sql` | Script available |

**Progress summary:** 20/20 SQL scripts are present. Screenshots are available for Activities 1–5 (16 images in the CO2 evidence folder). No execution screenshots for Activities 6–20 are included in the supplied archive.

## Repository contents

| File / folder | Purpose |
|---|---|
| `Tables_CO2.sql` | Creates the four CO2 tables and displays their structures. |
| `Activity-01-Insert.sql` | Inserts sample students, training programmes, and registrations. |
| `Activity-02-Update.sql` | Updates student, programme, and registration records. |
| `Activity-03-Delete.sql` | Deletes selected registrations and tests referential integrity. |
| `Activity-04-Insert-Subquery.sql` | Inserts scholarship-eligible students using `INSERT ... SELECT`. |
| `Activity-05-Commit.sql` | Demonstrates saving a fee update using `COMMIT`; the table-name reference is corrected in the current script. |
| `../Screenshots/DBMS-CO2-SQL-Lab_SS/` | Screenshots of SQL execution results for Activities 1–5. |



## Before running the scripts

1. Start the MySQL server.
2. Create or select the `college_db` database.
3. Run `Tables_CO2.sql` to create the required tables.
4. Run `Activity-01-Insert.sql` first to populate the sample records.
5. Run Activities 2 onward in sequence, because UPDATE and DELETE operations change the data used by later activities.
6. Check the foreign-key relationships and transaction engine before testing deletion and transaction behaviour.

### Database schema

The lab uses these four tables:

| Table | Purpose |
|---|---|
| `Students` | Stores student identity, department, semester, CGPA, gender, and city. |
| `TrainingPrograms` | Stores programme name, trainer, fee, and duration. |
| `Registrations` | Connects students with training programmes and stores registration date, status, and score. |
| `ScholarshipStudents` | Stores students who meet the scholarship CGPA condition. |

`Registrations.StudentID` references `Students.StudentID`, and `Registrations.ProgramID` references `TrainingPrograms.ProgramID`.

## Activity details and execution evidence

### Activity 1 – INSERT records

**File:** `Activity-01-Insert.sql`  
**Status:** <strong>Completed</strong>

**Objectives**
- Insert at least 10 students with different departments, cities, and CGPAs.
- Insert at least 4 training programmes with different fees and durations.
- Insert at least 12 registrations with different registration statuses.
- Verify the inserted records using `SELECT`.

**SQL concepts:** `INSERT INTO`, `VALUES`, multi-row insertion, `SELECT`.

**Execution screenshots**

<div align="center">

**Students table**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-01-Insert.sql_Students.png" width="850" alt="Activity 1 - Students output">

**TrainingPrograms table**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-01-Insert.sql_TrainingPrograms.png" width="850" alt="Activity 1 - TrainingPrograms output">

**Registrations table**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-01-Insert.sql_Registrations.png" width="850" alt="Activity 1 - Registrations output">

</div>

### Activity 2 – UPDATE records

**File:** `Activity-02-Update.sql`  
**Status:** <strong>Completed</strong>

**Operations performed**
1. Change the city of a selected student.
2. Update a selected student's CGPA.
3. Increase a selected training programme fee by 10%.
4. Change a registration status from `Registered` to `Completed`.
5. Update scores for registrations in a selected programme.
6. Update the status of registrations belonging to a selected programme.
7. Verify each update using `SELECT`.

**SQL concepts:** `UPDATE`, `SET`, `WHERE`, arithmetic expressions, conditional filtering.

**Execution screenshots**

<div align="center">

**Student city update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_1.png" width="850" alt="Activity 2 - Screenshot 1">

**Student CGPA update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_2.png" width="850" alt="Activity 2 - Screenshot 2">

**Training programme fee update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_3.png" width="850" alt="Activity 2 - Screenshot 3">

**Registration status update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_4.png" width="850" alt="Activity 2 - Screenshot 4">

**Registration score update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_5.png" width="850" alt="Activity 2 - Screenshot 5">

**Programme registration status update**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-02-Update_6.png" width="850" alt="Activity 2 - Screenshot 6">

</div>

### Activity 3 – DELETE records

**File:** `Activity-03-Delete.sql`  
**Status:** <strong>Completed</strong>

**Operations performed**
1. Delete a registration using its `RegistrationID`.
2. Delete registrations whose status is `Cancelled`.
3. Delete registrations belonging to a selected training programme.
4. Verify the deletion operations.
5. Attempt to delete a student who still has an associated registration and observe the foreign-key restriction.

**SQL concepts:** `DELETE FROM`, `WHERE`, `COUNT(*)`, referential integrity, foreign keys.

**Observation:** The student deletion attempt is expected to be rejected while matching registration rows still reference that student. The script records MySQL Error 1451 for the attempted parent-row deletion.

**Execution screenshots**

<div align="center">

**Verification of deleted registration**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-03-Delete_1.png" width="850" alt="Activity 3 - Screenshot 1">

**Remaining registrations after deletion**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-03-Delete_2.png" width="850" alt="Activity 3 - Screenshot 2">

**Student record verification**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-03-Delete_3.png" width="850" alt="Activity 3 - Screenshot 3">

</div>

### Activity 4 – INSERT using a subquery

**File:** `Activity-04-Insert-Subquery.sql`  
**Status:** <strong>Completed</strong>

**Operations performed**
1. Insert students whose CGPA is greater than or equal to `8.0` into `ScholarshipStudents` using `INSERT ... SELECT`.
2. Update a student's CGPA so that the student meets the eligibility condition.
3. Insert newly eligible students using another subquery.
4. Use `NOT EXISTS` to prevent duplicate `StudentID` values.
5. Display the final scholarship student records.

**SQL concepts:** `INSERT INTO ... SELECT`, subqueries, `WHERE`, `NOT EXISTS`, correlated subquery.

**Execution screenshots**

<div align="center">

**Scholarship-eligible students**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-04-Insert-Subquery_1.png" width="850" alt="Activity 4 - Screenshot 1">

**Updated student CGPA**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-04-Insert-Subquery_2.png" width="850" alt="Activity 4 - Screenshot 2">

**Scholarship records after the eligibility insert**

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-04-Insert-Subquery_4.png" width="850" alt="Activity 4 - Screenshot 4">

</div>

### Activity 5 – Transaction management: COMMIT

**File:** `Activity-05-Commit.sql`  
**Status:** <strong>Script present; screenshot available</strong>

**Objective:** Start a transaction, increase the fee of a selected training programme by 500, verify the change, commit it, and verify that the committed value remains.

**SQL concepts:** `START TRANSACTION`, `UPDATE`, `COMMIT`, `SELECT`.

**Screenshot currently available**

<div align="center">

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-05-Commit.png" width="850" alt="Activity 5 - COMMIT output">

</div>

**Verification note:** The current SQL script uses the correct `TrainingPrograms` table name throughout. The repository contains a COMMIT screenshot. Re-run the corrected script in your own MySQL environment if you need to independently reproduce the result.

## Activities 6–20: SQL scripts available

The SQL files for Activities 6–20 are included in the repository. They cover transaction rollback, data retrieval, arithmetic expressions, filtering operators, logical conditions, and the consolidated Placement Officer's Report. Their execution screenshots are not present in the supplied archive yet.

| Activity | Script | Topic / focus |
|---:|---|---|
| 6 | `Activity-06-Rollback.sql` | Demonstrates `ROLLBACK` and then `COMMIT`. |
| 7 | `Activity-07-Simple-Select.sql` | Basic `SELECT` statements. |
| 8 | `Activity-08-Arithmetic.sql` | Arithmetic expressions in queries. |
| 9 | `Activity-09-Distinct.sql` | Unique values using `DISTINCT`. |
| 10 | `Activity-10-Comparison.sql` | Comparison operators. |
| 11 | `Activity-11-Between.sql` | Range filtering using `BETWEEN`. |
| 12 | `Activity-12-In.sql` | Set membership using `IN`. |
| 13 | `Activity-13-All.sql` | `ALL` with subqueries. |
| 14 | `Activity-14-Like.sql` | Pattern matching using `LIKE`. |
| 15 | `Activity-15-Null.sql` | `IS NULL` and `IS NOT NULL`. |
| 16 | `Activity-16-And.sql` | Combining conditions with `AND`. |
| 17 | `Activity-17-Or.sql` | Combining conditions with `OR`. |
| 18 | `Activity-18-Not.sql` | Negating conditions with `NOT`. |
| 19 | `Activity-19-Combined-Queries.sql` | Combining logical operators and parentheses. |
| 20 | `Activity-20-Placement-Challenge.sql` | Consolidated Placement Officer's Report. |

After executing each script, add its screenshot(s) to `../Screenshots/DBMS-CO2-SQL-Lab_SS/` and update the evidence summary above.

## Important notes

- Run `Tables_CO2.sql` before the activity scripts if the four CO2 tables have not already been created.
- Run Activity 1 before the later activities because they depend on its sample records.
- Activities 2 and 3 modify and delete sample data. Re-run the setup and insertion scripts when a clean dataset is needed for a fresh demonstration.
- The `ScholarshipStudents.StudentID` column is a primary key. The `NOT EXISTS` condition in Activity 4 prevents duplicate student IDs from being inserted by the second insert statement.
- Activity 3's parent-student deletion test depends on the foreign-key relationship. With the current default restrictive behaviour, deleting a referenced student is rejected.
- Transaction activities require transactional tables such as InnoDB. Avoid DDL statements between a transaction's start and its `COMMIT` or `ROLLBACK`.
- The screenshots in this README are stored in `../Screenshots/DBMS-CO2-SQL-Lab_SS/`. Keep this relative folder structure when moving the README so that the images continue to render.

## Learning outcomes

After completing the lab, the student should be able to:

1. Insert, update, and delete records in relational tables.
2. Verify data manipulation using appropriate `SELECT` queries.
3. Understand how foreign-key constraints protect related records.
4. Populate a table using a `SELECT` subquery.
5. Prevent duplicate insertions using `NOT EXISTS`.
6. Manage transactions using `COMMIT` and `ROLLBACK`.
7. Retrieve and filter data using SQL operators and conditions.
8. Prepare a combined report using the SQL concepts covered in the lab.

## Conclusion

The repository contains all 20 planned CO2 SQL activity scripts. The available screenshots document Activities 1–5, including the COMMIT exercise. Activities 6–20 have scripts in place and need execution screenshots added to complete the evidence set.
