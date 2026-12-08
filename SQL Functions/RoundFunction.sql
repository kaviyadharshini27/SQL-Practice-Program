CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

SELECT ROUND(123.4567, 2) AS two_places, ROUND(123.5) AS whole, ROUND(1234, -2) AS hundreds;
