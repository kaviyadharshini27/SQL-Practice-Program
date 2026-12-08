CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;
DROP TABLE IF EXISTS students;
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
DESCRIBE students;
