   # DBMS CO2 SQL Lab

   **Scenario:** College Student Training and Placement Management System  
   **Database:** `college_db`

   ## Script files

   | File name | Activity / Topic |
   |---|---|
   | `Day-01-Insert.sql` | Activity 1 - INSERT records |
   | `Day-02-Update.sql` | Activity 2 - UPDATE records |
   | `Day-03-Delete.sql` | Activity 3 - DELETE records |
   | `Day-04-Insert-Subquery.sql` | Activity 4 - INSERT using subquery |
   | `Day-05-Commit.sql` | Activity 5 - COMMIT |
   | `Day-06-Rollback.sql` | Activity 6 - ROLLBACK |
   | `Day-07-Simple-Select.sql` | Activity 7 - Simple SELECT |
   | `Day-08-Arithmetic.sql` | Activity 8 - Arithmetic operators |
   | `Day-09-Distinct.sql` | Activity 9 - DISTINCT |
   | `Day-10-Comparison.sql` | Activity 10 - Comparison operators |
   | `Day-11-Between.sql` | Activity 11 - BETWEEN |
   | `Day-12-In.sql` | Activity 12 - IN |
   | `Day-13-All.sql` | Activity 13 - ALL and subqueries |
   | `Day-14-Like.sql` | Activity 14 - LIKE |
   | `Day-15-Null.sql` | Activity 15 - NULL conditions |
   | `Day-16-And.sql` | Activity 16 - AND |
   | `Day-17-Or.sql` | Activity 17 - OR |
   | `Day-18-Not.sql` | Activity 18 - NOT |
   | `Day-19-Combined-Queries.sql` | Activity 19 - Combined logical operators |
   | `Day-20-Placement-Challenge.sql` | Activity 20 - Placement Officer's Report |

   ## Before running

   1. Create or select the `college_db` database.
   2. Ensure the four CO1 tables exist with the columns used in these scripts:
      - `Students`
      - `TrainingPrograms`
      - `Registrations`
      - `ScholarshipStudents`
   3. Ensure the foreign keys and data types match your CO1 schema.
   4. Run `Day-01-Insert.sql` first. The later scripts use the sample IDs inserted there.
   5. Run the remaining files in order, noting that UPDATE and DELETE activities change the data used by later exercises.

   ## Important notes

   - The scripts assume `StudentID`, `ProgramID` and `RegistrationID` can be supplied explicitly. If those columns are `AUTO_INCREMENT`, explicit values are still allowed unless your schema or SQL mode prevents them.
   - `ScholarshipStudents.StudentID` should be unique or a primary key. The subquery scripts use `NOT EXISTS` to avoid duplicate student IDs when rerun.
   - Activity 3 includes a student deletion test. Its result depends on the foreign-key rule configured in CO1 (`RESTRICT`/`NO ACTION` or `CASCADE`). Run it deliberately.
   - Activities 5 and 6 require a transactional table engine such as InnoDB. Do not run DDL between the update and `ROLLBACK`.
   - The Activity 1 sample data is designed to include multiple departments, cities, CGPAs, fees and registration statuses (`Registered`, `Completed`, `Cancelled`).
   - The PDF specifies one SQL file per activity and asks each file to include the activity title, objective, SQL statements, explanatory comments and verification queries where applicable.
