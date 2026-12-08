CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE demo (
    id INT PRIMARY KEY,
    email VARCHAR(50) UNIQUE
);
INSERT INTO demo VALUES (1, 'a@mail.com');
-- INSERT INTO demo VALUES (2, 'a@mail.com');  -- error: duplicate email
SELECT * FROM demo;
