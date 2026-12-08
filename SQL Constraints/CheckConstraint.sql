CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

-- CHECK is enforced from MySQL 8.0.16
CREATE TABLE demo (
    id INT PRIMARY KEY,
    age INT CHECK (age >= 18)
);
INSERT INTO demo VALUES (1, 20);
-- INSERT INTO demo VALUES (2, 15);  -- error: check violated
SELECT * FROM demo;
