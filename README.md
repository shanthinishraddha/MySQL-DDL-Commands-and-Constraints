Project Overview

This assignment demonstrates the use of Data Definition Language (DDL) commands and SQL constraints in MySQL Workbench.

The project focuses on creating databases and tables, modifying table structures, renaming tables, truncating records, dropping database objects, and implementing different types of constraints.

Tools Used

MySQL

MySQL Workbench

Database Name

employee

Tables Created

Departments

Locations

Employees

Part 1: DDL Commands

The following DDL commands were performed:

1. CREATE

Created the employee database.

Created the Departments, Location, and Employees tables.

Defined the required columns and data types.

2. ALTER

Added an email column to Employees.

Modified the designation column size.

Dropped the age column.

Renamed hire_date to date_of_joining.

3. RENAME

Renamed Departments to Departments_Info.

Renamed Location to Locations.

4. TRUNCATE

Removed all records from the Employees table while retaining its structure.

5. DROP

Dropped the Employees table.

Dropped the employee database.

Part 2: Database Recreation and Constraints

Recreated the employee database and its tables with the required constraints.

Departments Table

department_id – PRIMARY KEY

department_name – NOT NULL and UNIQUE

Locations Table

location_id – PRIMARY KEY and AUTO_INCREMENT

location_name – NOT NULL and UNIQUE

Employees Table

employee_id – PRIMARY KEY

employee_name – NOT NULL

gender – ENUM('M','F')

age – NOT NULL and CHECK (age >= 18)

hire_date – DEFAULT CURRENT_DATE

department_id – FOREIGN KEY

location_id – FOREIGN KEY

Constraints Implemented

Constraint

Purpose

PRIMARY KEY

Uniquely identifies each record

NOT NULL

Prevents NULL values

UNIQUE

Prevents duplicate values

AUTO_INCREMENT

Automatically generates IDs

CHECK

Validates age is 18 or above

DEFAULT

Automatically assigns the current date

FOREIGN KEY

Establishes relationships between tables

ENUM

Restricts gender values to M or F

Foreign Key Relationships

Employees.department_id → Departments.department_id

Employees.location_id → Locations.location_id

Verification and Testing

The following checks were performed:

Verified table structures using DESCRIBE.

Verified constraints using SHOW CREATE TABLE.

Checked foreign key relationships.

Tested the CHECK constraint by attempting to insert an employee below 18.

Verified the default hire date by inserting a record without specifying the date.

Project Deliverables

MySQL SQL script (.sql)

Screenshots of SQL commands and successful execution.

Screenshots of table structures and constraints.

Conclusion

This assignment provided practical experience with MySQL DDL commands and constraints. It demonstrated how to create and manage database structures, maintain data integrity, and establish relationships between tables.
