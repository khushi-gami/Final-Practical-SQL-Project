# 🎓 Student Management System – SQL Project

## 📌 Project Overview

The **Student Management System** is a database management project developed using **MySQL**. The purpose of this project is to store, manage, and analyze student-related information, including student details, departments, faculty, courses, enrollments, attendance, and academic grades.

This project demonstrates practical SQL concepts and database operations that are useful for managing educational institution data and performing data analysis.

## 🎯 Project Objectives

- Create and manage a relational database using MySQL.
- Store student, faculty, department, and course information.
- Perform CRUD operations (Create, Read, Update, Delete).
- Retrieve and filter data using SQL queries.
- Analyze student attendance and academic performance.
- Understand relationships between multiple tables.
- Practice SQL joins, subqueries, aggregate functions, and window functions.
- Generate meaningful insights from student data.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Database Tool:** MySQL Workbench
- **Query Language:** SQL

## 🗄️ Database Structure

**Database Name:** `students`

The project contains the following 7 tables:

| Table Name | Description |
|---|---|
| `departments` | Stores department information. |
| `students` | Stores student personal and admission details. |
| `faculty` | Stores faculty information. |
| `courses` | Stores available courses and assigned faculty. |
| `enrollments` | Stores student course enrollment records. |
| `attendance` | Stores student attendance records. |
| `grades` | Stores student marks and grades. |

## 🔗 Table Relationships

The database uses **Primary Keys (PK)** and **Foreign Keys (FK)** to establish relationships between tables.

- `students.department_id` → `departments.department_id`
- `faculty.department_id` → `departments.department_id`
- `courses.faculty_id` → `faculty.faculty_id`
- `enrollments.student_id` → `students.student_id`
- `enrollments.course_id` → `courses.course_id`
- `attendance.student_id` → `students.student_id`
- `attendance.course_id` → `courses.course_id`
- `grades.student_id` → `students.student_id`
- `grades.course_id` → `courses.course_id`

## 📚 SQL Concepts Covered

This project covers the following SQL topics through practical queries:

### 1. Database and Table Creation
- CREATE DATABASE
- USE
- CREATE TABLE
- Data Types
- Primary Key
- Foreign Key

### 2. Data Insertion and CRUD Operations
- INSERT
- SELECT
- UPDATE
- DELETE

### 3. SQL Clauses
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- LIMIT

### 4. SQL Operators
- AND
- OR
- Comparison Operators
- IN
- NULL Conditions

### 5. Sorting and Grouping
- Sorting records in ascending and descending order.
- Grouping students by department.
- Calculating average marks by course.

### 6. Aggregate Functions
- SUM()
- AVG()
- MAX()
- MIN()
- COUNT()

### 7. Keys and Constraints
- Primary Key
- Foreign Key
- UNIQUE Constraint

### 8. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN implementation using UNION

### 9. Subqueries
- Nested Subqueries
- IN Operator with Subqueries
- Aggregate Functions inside Subqueries

### 10. Date and Time Functions
- MONTH()
- CURDATE()
- TIMESTAMPDIFF()
- DATE_FORMAT()

### 11. String Manipulation Functions
- UPPER()
- TRIM()
- IFNULL()

### 12. Window Functions
- RANK()
- SUM() OVER()
- COUNT() OVER()
- PARTITION BY
- ORDER BY inside Window Functions

### 13. CASE Expressions
- Conditional Logic using CASE
- WHEN
- THEN
- ELSE
- END

## 📊 Project Analysis Examples

The SQL queries are designed to perform practical analysis, such as:

- Retrieve students belonging to a particular department.
- Display students according to their marks.
- Calculate attendance percentages.
- Find students with low attendance.
- Identify faculty members who are not assigned any courses.
- Calculate average and highest marks for each course.
- Find students scoring above the average marks.
- Calculate student rankings based on marks.
- Calculate cumulative attendance percentages.
- Calculate running enrollment totals.
- Categorize student performance based on marks.

## 📁 Project Sections

The SQL script is organized into the following sections:

1. Database and Table Creation
2. Insert Sample Data
3. Read Data
4. CRUD Operations
5. SQL Clauses
6. SQL Operators
7. Sorting and Grouping
8. Aggregate Functions
9. Primary and Foreign Key Relationships
10. SQL Joins
11. Subqueries
12. Date and Time Functions
13. String Manipulation Functions
14. Window Functions
15. CASE Expressions

## 🎓 Learning Outcomes

By completing this project, I practiced:

- Creating relational databases and tables.
- Understanding relationships between tables.
- Writing SQL queries to retrieve and manipulate data.
- Using different types of joins to combine multiple tables.
- Applying aggregate functions for data analysis.
- Writing subqueries to solve complex problems.
- Using date and string functions.
- Applying window functions for analytical calculations.
- Using CASE expressions for conditional analysis.
- Developing practical problem-solving skills using SQL.
