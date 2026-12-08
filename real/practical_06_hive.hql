-- Practical No. 06: Create managed and external table in Hive
-- Input dataset: /data/hive/employee/employee_hive.csv

CREATE DATABASE IF NOT EXISTS trainingdb;
USE trainingdb;
SHOW TABLES;

-- Managed Table
CREATE TABLE employee_managed (
    emp_id INT,
    name STRING,
    dept STRING,
    city STRING,
    salary INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA INPATH '/data/hive/employee/employee_hive.csv'
INTO TABLE employee_managed;

SELECT * FROM employee_managed;
SELECT * FROM employee_managed WHERE city = 'Pune';
SELECT dept, COUNT(*) AS emp_count FROM employee_managed GROUP BY dept;
SELECT dept, AVG(salary) AS avg_sal FROM employee_managed GROUP BY dept;

-- External Table
CREATE EXTERNAL TABLE employee_external (
    emp_id INT,
    name STRING,
    dept STRING,
    city STRING,
    salary INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/data/hive/employee';

SELECT * FROM employee_external;
SELECT name, city, salary FROM employee_external WHERE dept = 'IT';

DROP TABLE employee_external;
