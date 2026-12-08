-- Practical No. 05: Data wrangling using Apache Pig
-- Input dataset: /root/emp.csv

employees = LOAD '/root/emp.csv'
    USING PigStorage(',')
    AS (emp_id:int, name:chararray, dept:chararray, city:chararray, salary:int);

DUMP employees;

-- a) Employees with salary > 50000
high_salary = FILTER employees BY salary > 50000;
DUMP high_salary;

-- b) Average salary by department
grp_dept = GROUP employees BY dept;
avg_salary = FOREACH grp_dept GENERATE group AS dept, AVG(employees.salary) AS avg_sal;
DUMP avg_salary;

-- c) Count employees by city
grp_city = GROUP employees BY city;
city_counts = FOREACH grp_city GENERATE group AS city, COUNT(employees) AS emp_count;
DUMP city_counts;

-- d) Projection: employee names and salaries
names_salaries = FOREACH employees GENERATE name, salary;
DUMP names_salaries;

-- e) Employees living in Pune
pune_emps = FILTER employees BY city == 'Pune';
DUMP pune_emps;
