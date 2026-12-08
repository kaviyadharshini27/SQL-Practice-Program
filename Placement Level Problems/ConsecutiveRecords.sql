CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

-- find numbers that appear at least three times in a row
CREATE TABLE demo (
    id INT PRIMARY KEY,
    num INT
);
INSERT INTO demo VALUES (1,1), (2,1), (3,1), (4,2), (5,1), (6,2), (7,2);
SELECT DISTINCT num AS consecutive_number
FROM (
    SELECT num,
        LEAD(num, 1) OVER (ORDER BY id) AS next_one,
        LEAD(num, 2) OVER (ORDER BY id) AS next_two
    FROM demo
) t
WHERE num = next_one AND num = next_two;
