MySQL JOINs Demo Project

This project demonstrates how to use different types of JOINs in MySQL with step-by-step examples using sample tables such as employees, departments, and projects. It is designed for beginners to easily understand how table relationships work in real databases.

Features Covered

INNER JOIN
LEFT JOIN
RIGHT JOIN
FULL OUTER JOIN (using UNION)
CROSS JOIN
Multiple Table JOINs
JOIN with Aggregation (GROUP BY)
Error Handling (Missing Table Issue)

Technologies Used
MySQL 8+

SQL
MySQL Workbench / phpMyAdmin

Database Structure
Employees Table
emp_id – Integer, Primary Key
name – Varchar(50)
dept_id – Integer

Departments Table
dept_id – Integer, Primary Key
dept_name – Varchar(50)

Projects Table
project_id – Integer, Primary Key
project_name – Varchar(100)
lead_emp_id – Integer

Sample Data
Employees

1 – Asha – 10
2 – Rahul – 20
3 – Maya – NULL
4 – Arun – 30

Departments

10 – HR
20 – Engineering
40 – Marketing

Projects

101 – Website Development – 1
102 – Mobile App – 2
103 – AI System – 4

Example JOIN Query Used
SELECT e.emp_id, e.name, d.dept_name, p.project_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN projects p ON e.emp_id = p.lead_emp_id;

Common Error and Solution

Error:
Table 'join_demo.projects' doesn’t exist


Solution:
Create the missing projects table before running the JOIN query.

How to Run This Project
1)Install MySQL
2)Create database named join_demo
3)Create employees, departments, and projects tables
4)Insert sample data
5)Run the JOIN queries

Output-
This project displays how employee details are combined with department and project information using different JOIN operations.

License-
This project is open source and free to use for learning and educational purposes.

Author-
Abhishek G
Fresher | Data Analyst Enthusiast | SQL Learner
