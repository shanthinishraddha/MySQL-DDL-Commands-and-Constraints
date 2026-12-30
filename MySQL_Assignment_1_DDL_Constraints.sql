CREATE DATABASE employee;
USE employee;

//Creating Departments table//

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

//Creating Location table //

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(30)
);

//Creating Employees table//
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);

SHOW TABLES;
DESCRIBE Departments;

DESCRIBE Locations;

DESCRIBE Employees;

//Adding email column//

ALTER TABLE Employees
ADD email VARCHAR(100);

//Modify designation column//

ALTER TABLE Employees
MODIFY designation VARCHAR(200);
//Drop age column //
ALTER TABLE Employees
DROP COLUMN age;

// Rename hire_date column //

ALTER TABLE Employees
Rename COLUMN hire_date to date_of_joining;

//Rename Departments table //

RENAME TABLE Departments TO Departments_Info;
//Rename Location table //
RENAME TABLE Location TO Locations;

SHOW TABLES;

TRUNCATE TABLE Employees;
SELECT * FROM Employees
//Drop Table//
DROP TABLE Employees;

SHOW TABLES;

// Drop Database//

DROP DATABASE employee;

SHOW databases;
CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(200),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES Locations(location_id)
);

DESCRIBE Employees;

SHOW CREATE TABLE Employees;

SHOW TABLES;

INSERT INTO Departments
(department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Operations');
INSERT INTO Locations
(location_name)
VALUES
('Chennai'),
('Bangalore'),
('Mumbai'),
('Hyderabad');

INSERT INTO Employees
(employee_id, employee_name, gender, age, designation,
salary, department_id, location_id)
VALUES
(101, 'Arun', 'M', 25, 'Data Analyst', 35000, 3, 1),
(102, 'Priya', 'F', 28, 'HR Executive', 30000, 1, 1),
(103, 'Kumar', 'M', 32, 'Finance Analyst', 45000, 2, 2),
(104, 'Divya', 'F', 26, 'Operations Executive', 32000, 4, 3),
(105, 'Rahul', 'M', 30, 'Data Analyst', 40000, 3, 4);

SELECT * FROM Departments;
SELECT * FROM Locations;

SELECT * FROM Employees;
SELECT * FROM Employees;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME = 'Employees'
AND REFERENCED_TABLE_NAME IS NOT NULL;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY,
    EXTRA,
    COLUMN_DEFAULT
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME IN ('Locations', 'Employees');
SHOW CREATE TABLE Employees;

ALTER TABLE Employees
ADD CONSTRAINT chk_employee_age
CHECK (age >= 18);

SHOW CREATE TABLE Employees;
INSERT INTO Employees
(employee_id, employee_name, gender, age)
VALUES
(110, 'shankar', 'M', 15);

SHOW CREATE TABLE Employees;
SELECT employee_id, employee_name, hire_date
FROM Employees
WHERE employee_id = 103;

ALTER TABLE Employees
DROP CHECK employees_chk_1;

ALTER TABLE Employees
MODIFY age INT NOT NULL;