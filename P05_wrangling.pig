-- Practical 5: Data Wrangling using Pig (run: pig -x local P05_wrangling.pig)
emp = LOAD '/root/emp.csv' USING PigStorage(',')
      AS (id:int, name:chararray, dept:chararray, city:chararray, salary:int);
high_sal = FILTER emp BY salary > 50000;
by_dept = GROUP emp BY dept;
avg_sal = FOREACH by_dept GENERATE group, AVG(emp.salary);
DUMP high_sal;
DUMP avg_sal;
