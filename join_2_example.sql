CREATE TABLE departments (
    dept_id TEXT PRIMARY KEY,
    dept_name VARCHAR NOT NULL
)

INSERT INTO departments (dept_id, dept_name)
VALUES
('HR', 'Human Resources'),
('IT', 'Information Technology'),
('FIN', 'Finance'),
('MKT', 'Marketing')

select * from departments

drop table departments


CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR NOT NULL,
    salary INT,
    dept_id TEXT REFERENCES departments(dept_id)
)

INSERT INTO employees (emp_name, salary, dept_id)
VALUES
('Aarav Mehta', 40000, 'IT'),
('Riya Sharma', 35000, 'HR'),
('Kunal Singh', 45000, 'FIN'),
('Sneha Patil', 42000, 'MKT'),
('Devansh Joshi', 38000, 'IT');


select * from employee

drop table employee


SELECT e.emp_name, e.salary, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

