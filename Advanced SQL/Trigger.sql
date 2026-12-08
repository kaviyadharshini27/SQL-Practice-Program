CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

-- Sample data
DROP TABLE IF EXISTS projects, work_projects, employees, departments;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    dept_id INT,
    job_role VARCHAR(30),
    salary DECIMAL(10,2),
    manager_id INT,
    join_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    emp_id INT
);

INSERT INTO departments VALUES
    (1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales'), (5, 'Marketing');

INSERT INTO employees VALUES
    (1,  'Arun',   'arun@mail.com',   1,    'Manager',    90000, NULL, '2020-01-15'),
    (2,  'Anu',    'anu@mail.com',    1,    'Developer',  65000, 1,    '2021-03-10'),
    (3,  'Ravi',   'ravi@mail.com',   1,    'Developer',  52000, 1,    '2022-07-01'),
    (4,  'Meena',  'meena@mail.com',  1,    'Tester',     45000, 1,    '2023-02-20'),
    (5,  'Kavin',  'kavin@mail.com',  1,    'Developer',  75000, 1,    CURDATE() - INTERVAL 10 DAY),
    (6,  'Divya',  'divya@mail.com',  1,    'Tester',     40000, 1,    CURDATE() - INTERVAL 20 DAY),
    (7,  'Priya',  'priya@mail.com',  2,    'Recruiter',  42000, 1,    '2021-11-05'),
    (8,  'Suresh', 'suresh@mail.com', 3,    'Accountant', 58000, 1,    '2019-08-12'),
    (9,  'Latha',  'latha@mail.com',  3,    'Accountant', 61000, 8,    '2022-04-18'),
    (10, 'Vijay',  'vijay@mail.com',  4,    'Executive',  35000, 1,    '2024-06-25'),
    (11, 'Deepa',  'deepa@mail.com',  NULL, 'Intern',     15000, NULL, CURDATE() - INTERVAL 5 DAY),
    (12, 'Vijay',  'vijay@mail.com',  4,    'Executive',  35000, 1,    '2024-06-25');

INSERT INTO projects VALUES
    (101, 'Website', 2), (102, 'Mobile App', 3), (103, 'Audit', 8);

-- Query
DROP TABLE IF EXISTS salary_log;
CREATE TABLE salary_log (
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //
CREATE TRIGGER after_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_log (emp_id, old_salary, new_salary)
        VALUES (OLD.emp_id, OLD.salary, NEW.salary);
    END IF;
END //
DELIMITER ;
UPDATE employees SET salary = 70000 WHERE emp_id = 2;
SELECT * FROM salary_log;
