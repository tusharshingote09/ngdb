-- Practical 1: DDL, DML and TCL in RDBMS
CREATE DATABASE IF NOT EXISTS emp_db;
USE emp_db;

CREATE TABLE emp (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(20),
  salary INT
);
ALTER TABLE emp ADD city VARCHAR(20);

INSERT INTO emp (name, salary, city) VALUES ('Asha', 50000, 'Pune');
SELECT * FROM emp;
UPDATE emp SET salary = 55000 WHERE id = 1;
DELETE FROM emp WHERE id = 1;

START TRANSACTION;
INSERT INTO emp (name, salary, city) VALUES ('Ravi', 45000, 'Mumbai');
ROLLBACK;
COMMIT;
