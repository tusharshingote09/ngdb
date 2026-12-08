-- Practical 6: Managed and External Table in Hive
CREATE DATABASE IF NOT EXISTS trainingdb;
USE trainingdb;

CREATE TABLE employee_managed (
  id INT, name STRING, dept STRING, city STRING, salary INT
)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ',' STORED AS TEXTFILE;

LOAD DATA INPATH '/data/hive/employee/employee_hive.csv' INTO TABLE employee_managed;

CREATE EXTERNAL TABLE employee_external (
  id INT, name STRING, dept STRING, city STRING, salary INT
)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ',' STORED AS TEXTFILE
LOCATION '/data/hive/employee';

SELECT * FROM employee_managed;
SELECT * FROM employee_external;
