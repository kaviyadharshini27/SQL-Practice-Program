CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE demo (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);
INSERT INTO demo VALUES (1, 'Anu');
-- INSERT INTO demo VALUES (1, 'Ravi');  -- error: duplicate primary key
SELECT * FROM demo;
