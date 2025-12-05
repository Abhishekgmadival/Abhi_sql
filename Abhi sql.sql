CREATE DATABASE IF NOT EXISTS join_demo;
USE join_demo;

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  dept_id INT
);

CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50)
);

INSERT INTO employees (emp_id, name, dept_id) VALUES
  (1, 'Asha', 10),
  (2, 'Rahul', 20),
  (3, 'Maya', NULL),
  (4, 'Arun', 30);

INSERT INTO departments (dept_id, dept_name) VALUES
  (10, 'HR'),
  (20, 'Engineering'),
  (40, 'Marketing');

SELECT e.emp_id, e.name, d.dept_name
FROM employees e
INNER JOIN departments d
  ON e.dept_id = d.dept_id;
  
SELECT e.emp_id, e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
  ON e.dept_id = d.dept_id;

SELECT e.emp_id, e.name, d.dept_name
FROM employees e
RIGHT JOIN departments d
  ON e.dept_id = d.dept_id;


SELECT e.name, d.dept_name
FROM employees e
CROSS JOIN departments d;

SELECT e.emp_id, e.name, d.dept_name
FROM employees e
JOIN departments d USING (dept_id);

SELECT e.emp_id, e.name, d.dept_name, p.project_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN projects p ON e.emp_id = p.lead_emp_id;


SELECT d.dept_name, COUNT(e.emp_id) AS emp_count
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;






