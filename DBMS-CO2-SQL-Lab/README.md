# DBMS CO2 SQL Lab

**Scenario:** College Student Training and Placement Management System  
**Database:** `college_db`  
**Course:** MCA – DBMS Practical  
**Academic Year:** 2026–2027

This folder contains the SQL scripts and execution evidence for the DBMS CO2 lab activities. The work is organized around student records, training programmes, registrations, scholarship eligibility, and transaction management.

## Progress overview

<sub>Progress is based on the SQL files and screenshot evidence present in this repository archive. A screenshot alone does not override an issue found in the corresponding SQL script.</sub>

| Activity | Topic | Script available in repository | Status |
|---:|---|---|---|
| 1 | INSERT records | `Activity-01-Insert.sql` | <strong>Completed</strong> |
| 2 | UPDATE records | `Activity-02-Update.sql` | <strong>Completed</strong> |
| 3 | DELETE records and foreign-key behaviour | `Activity-03-Delete.sql` | <strong>Completed</strong> |
| 4 | INSERT using a subquery | `Activity-04-Insert-Subquery.sql` | <strong>Completed</strong> |
| 5 | Transaction management – COMMIT | `Activity-05-Commit.sql` | <strong>Pending correction and re-test</strong> |
| 6 | Transaction management – ROLLBACK | `Day-06-Rollback.sql` | <strong>Pending</strong> |
| 7 | Simple SELECT | `Day-07-Simple-Select.sql` | <strong>Pending</strong> |
| 8 | Arithmetic operators | `Day-08-Arithmetic.sql` | <strong>Pending</strong> |
| 9 | DISTINCT | `Day-09-Distinct.sql` | <strong>Pending</strong> |
| 10 | Comparison operators | `Day-10-Comparison.sql` | <strong>Pending</strong> |
| 11 | BETWEEN | `Day-11-Between.sql` | <strong>Pending</strong> |
| 12 | IN | `Day-12-In.sql` | <strong>Pending</strong> |
| 13 | ALL and subqueries | `Day-13-All.sql` | <strong>Pending</strong> |
| 14 | LIKE | `Day-14-Like.sql` | <strong>Pending</strong> |
| 15 | NULL conditions | `Day-15-Null.sql` | <strong>Pending</strong> |
| 16 | AND | `Day-16-And.sql` | <strong>Pending</strong> |
| 17 | OR | `Day-17-Or.sql` | <strong>Pending</strong> |
| 18 | NOT | `Day-18-Not.sql` | <strong>Pending</strong> |
| 19 | Combined logical operators | `Day-19-Combined-Queries.sql` | <strong>Pending</strong> |
| 20 | Placement Officer's Report | `Day-20-Placement-Challenge.sql` | <strong>Pending</strong> |

**Current progress:** Activities 1–4 have corresponding SQL scripts and execution screenshots. Activity 5 has a screenshot, but its SQL file contains a table-name typo that must be corrected and re-tested. Activities 6–20 are listed in the activity plan but their scripts and execution screenshots are not present in this repository archive yet.

## Repository contents

| File / folder | Purpose |
|---|---|
| `Tables_CO2.sql` | Creates the four CO2 tables and displays their structures. |
| `Activity-01-Insert.sql` | Inserts sample students, training programmes, and registrations. |
| `Activity-02-Update.sql` | Updates student, programme, and registration records. |
| `Activity-03-Delete.sql` | Deletes selected registrations and tests referential integrity. |
| `Activity-04-Insert-Subquery.sql` | Inserts scholarship-eligible students using `INSERT ... SELECT`. |
| `Activity-05-Commit.sql` | Demonstrates saving a fee update using `COMMIT`; correction pending. |
| `../Screenshots/DBMS-CO2-SQL-Lab_SS/` | Screenshots of SQL execution results for Activities 1–5. |

> **Filename note:** The first five scripts in the supplied repository use the names `Activity-01-...sql` through `Activity-05-...sql`. The activity plan below lists the planned `Day-...sql` names for Activities 6–20. Those future files have not yet been added. The README intentionally records the actual filenames rather than renaming or pretending that missing files exist.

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
**Status:** <strong>Pending correction and re-test</strong>

**Objective:** Start a transaction, increase the fee of a selected training programme by 500, verify the change, commit it, and verify that the committed value remains.

**SQL concepts:** `START TRANSACTION`, `UPDATE`, `COMMIT`, `SELECT`.

**Screenshot currently available**

<div align="center">

<img src="../Screenshots/DBMS-CO2-SQL-Lab_SS/Activity-05-Commit.png" width="850" alt="Activity 5 - COMMIT output">

</div>

**Pending fix:** In the current `Activity-05-Commit.sql` file, the first verification query refers to `TrainingProgramsv` instead of `TrainingPrograms`. Correct the table name, run the complete script again, and confirm that the transaction commits successfully. The screenshot is retained as existing evidence, but the activity remains pending until the corrected script is re-tested.

## Activities still pending

The following activities are part of the planned CO2 lab sequence but their SQL files and execution screenshots are not present in the supplied repository archive.

| Activity | Planned script filename | Work to complete |
|---:|---|---|
| 6 | `Day-06-Rollback.sql` | Demonstrate `ROLLBACK` and verify that uncommitted changes are undone. |
| 7 | `Day-07-Simple-Select.sql` | Practise basic `SELECT` statements. |
| 8 | `Day-08-Arithmetic.sql` | Use arithmetic operators in queries. |
| 9 | `Day-09-Distinct.sql` | Retrieve unique values using `DISTINCT`. |
| 10 | `Day-10-Comparison.sql` | Apply comparison operators. |
| 11 | `Day-11-Between.sql` | Filter values using `BETWEEN`. |
| 12 | `Day-12-In.sql` | Filter values using `IN`. |
| 13 | `Day-13-All.sql` | Use `ALL` with subqueries. |
| 14 | `Day-14-Like.sql` | Perform pattern matching using `LIKE`. |
| 15 | `Day-15-Null.sql` | Test `NULL` values using `IS NULL` and `IS NOT NULL`. |
| 16 | `Day-16-And.sql` | Combine conditions using `AND`. |
| 17 | `Day-17-Or.sql` | Combine conditions using `OR`. |
| 18 | `Day-18-Not.sql` | Negate conditions using `NOT`. |
| 19 | `Day-19-Combined-Queries.sql` | Combine logical operators in queries. |
| 20 | `Day-20-Placement-Challenge.sql` | Prepare the Placement Officer's Report using the required SQL queries. |

For each pending activity, add one SQL file containing the activity title, objective, commented SQL statements, and verification queries where appropriate. Add execution screenshots after running and checking the queries, then update the status in this README.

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

The completed work currently demonstrates record insertion, data updates, record deletion, referential integrity, insertion through subqueries, and the available COMMIT execution evidence. The COMMIT script needs a small table-name correction and a fresh test. Activities 6–20 remain pending and should be added with their SQL scripts and aligned execution screenshots as they are completed.
