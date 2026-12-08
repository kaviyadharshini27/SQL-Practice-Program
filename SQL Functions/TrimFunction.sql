CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

SELECT TRIM('   SQL   ') AS trimmed, LTRIM('  left') AS left_trim, RTRIM('right  ') AS right_trim;
