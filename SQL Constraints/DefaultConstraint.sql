CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE demo (
    id INT PRIMARY KEY,
    city VARCHAR(50) DEFAULT 'Chennai'
);
INSERT INTO demo (id) VALUES (1);
SELECT * FROM demo;
