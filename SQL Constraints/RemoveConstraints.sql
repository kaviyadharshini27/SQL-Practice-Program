CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS demo, parent;

CREATE TABLE demo (
    id INT,
    email VARCHAR(50),
    age INT,
    CONSTRAINT pk_demo PRIMARY KEY (id),
    CONSTRAINT uq_email UNIQUE (email),
    CONSTRAINT chk_age CHECK (age >= 18)
);
ALTER TABLE demo DROP PRIMARY KEY;
ALTER TABLE demo DROP INDEX uq_email;
ALTER TABLE demo DROP CHECK chk_age;
SHOW CREATE TABLE demo;
