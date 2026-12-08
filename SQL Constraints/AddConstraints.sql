CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE demo (
    id INT,
    email VARCHAR(50),
    age INT
);
ALTER TABLE demo ADD CONSTRAINT pk_demo PRIMARY KEY (id);
ALTER TABLE demo ADD CONSTRAINT uq_email UNIQUE (email);
ALTER TABLE demo ADD CONSTRAINT chk_age CHECK (age >= 18);
SHOW CREATE TABLE demo;
