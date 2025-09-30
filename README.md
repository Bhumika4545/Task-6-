# SQL Subqueries Project

I made this project to practice and understand SQL subqueries.
It includes examples of scalar subqueries, correlated subqueries, `IN`, `EXISTS`, and derived tables.
Each query is connected with a common interview question (Q1–Q10) so it is easier to learn and revise.

---

## Files

* `subqueries.sql` → Contains database setup, sample data, and all 10 questions with answers
* `README.md` → This file (my notes)

---

## Database Design

* **Employees** → Employee details with department and salary
* **Departments** → Department names with location

---

## What I Learned

* How to use scalar, correlated, and nested subqueries
* How `IN`, `EXISTS`, and `=` can be used with subqueries
* Subqueries can be used in `WHERE`, `HAVING`, and also in `FROM` (as derived tables)
* Performance note: joins are usually faster than correlated subqueries

---

## Questions Covered

1. What is a subquery?
2. Difference between subquery and join?
3. What is a correlated subquery?
4. Can subqueries return multiple rows?
5. How does `EXISTS` work?
6. How is performance affected by subqueries?
7. What is a scalar subquery?
8. Where can we use subqueries?
9. Can a subquery be in `FROM` clause?
10. What is a derived table?

---

## How to Run

1. Open MySQL Workbench or terminal
2. Run `subqueries.sql`
3. Each question is written as a comment (Q1 to Q10) with the query below it

---

This project helped me in advanced SQL query practice and also in preparing for interview questions.
