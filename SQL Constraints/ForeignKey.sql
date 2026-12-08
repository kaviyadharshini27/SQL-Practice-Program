CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE parent (
    id INT PRIMARY KEY
);
CREATE TABLE demo (
    id INT PRIMARY KEY,
    parent_id INT,
    FOREIGN KEY (parent_id) REFERENCES parent(id) ON DELETE CASCADE
);
INSERT INTO parent VALUES (1);
INSERT INTO demo VALUES (10, 1);
-- INSERT INTO demo VALUES (11, 99);  -- error: parent 99 does not exist
SELECT * FROM demo;
