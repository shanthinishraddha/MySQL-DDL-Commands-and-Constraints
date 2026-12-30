📌 Project Overview

This project demonstrates practical knowledge of MySQL Data Definition Language (DDL) commands and database constraints using MySQL Workbench.

The objective is to design, create, modify, and manage relational database structures while maintaining data integrity through appropriate SQL constraints.

The assignment covers database creation, table management, structural modifications, constraint implementation, and validation.

🛠️ Technologies & Tools

Database: MySQL

IDE: MySQL Workbench

Language: SQL



🗂️ Database Design

Database Name: employee

The database consists of three relational tables:

Table Name

Description

Departments

Stores department information

Locations

Stores location information

Employees

Stores employee details and relationships

1️⃣ DDL Commands Implemented

The following SQL commands were executed:

Command

Implementation

CREATE

Created database and tables

ALTER

Added, modified, dropped and renamed columns

RENAME

Renamed existing tables

TRUNCATE

Removed all records while retaining table structure

DROP

Deleted tables and database

Practical Operations

Created the employee database.

Created Departments, Location and Employees tables.

Added an email column to Employees.

Modified the designation column.

Dropped the age column during the initial DDL exercise.

Renamed hire_date to date_of_joining.

Renamed Departments to Departments_Info.

Renamed Location to Locations.

Truncated the Employees table.

Dropped the Employees table and employee database.

2️⃣ SQL Constraints Implemented

Recreated the database with the required constraints.

Constraint

Application

PRIMARY KEY

Unique identification of records

NOT NULL

Prevents missing mandatory values

UNIQUE

Prevents duplicate department and location names

AUTO_INCREMENT

Automatically generates location IDs

CHECK

Ensures employee age is 18 or above

DEFAULT

Automatically assigns the current date

FOREIGN KEY

Establishes relationships between tables

ENUM

Restricts gender values to M or F

3️⃣ Table-Level Implementation

Departments

department_id – PRIMARY KEY

department_name – NOT NULL, UNIQUE

Locations

location_id – PRIMARY KEY, AUTO_INCREMENT

location_name – NOT NULL, UNIQUE

Employees

employee_id – PRIMARY KEY

employee_name – NOT NULL

gender – ENUM('M','F')

age – NOT NULL, CHECK (age >= 18)

hire_date – DEFAULT CURRENT_DATE

department_id – FOREIGN KEY

location_id – FOREIGN KEY

4️⃣ Relationship Mapping

The Employees table is connected to the Departments and Locations tables through foreign keys.

Employees.department_id
        ↓
Departments.department_id

Employees.location_id
        ↓
Locations.location_id

These relationships maintain referential integrity across the database.

5️⃣ Validation & Testing

The following validation activities were performed:

Verified table structures using DESCRIBE.

Verified constraints using SHOW CREATE TABLE.

Checked foreign key relationships.

Tested CHECK constraint by attempting to insert an employee below 18.

Verified DEFAULT date functionality by inserting an employee without specifying hire_date.

Expected validation: Invalid age values are rejected, and the current date is automatically assigned when hire_date is omitted.

📸 Project Evidence

Screenshots are included to demonstrate:

Database and table creation.

ALTER, RENAME, TRUNCATE and DROP operations.

Table structures and constraints.

Foreign key relationships.

CHECK constraint validation.

DEFAULT date validation.



🎯 Key Learning Outcomes

Through this project, I gained practical experience in:

Designing relational database structures.

Executing essential DDL commands.

Modifying database schemas.

Implementing SQL constraints.

Establishing primary and foreign key relationships.

Maintaining data integrity.

Testing and validating database rules.

👩‍💻 Project Information

Project: MySQL Assignment 1 – DDL Commands & Constraints
Tool: MySQL Workbench
Repository: MySQL-DDL-Commands-and-Constraints
