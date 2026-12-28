--Drop the table if it already exists
DROP TABLE IF EXISTS datas;

--Create the datas table
CREATE TABLE datas(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	department VARCHAR(50),
	salary DECIMAL(10,2) CHECK(salary>0),
	joining_date DATE NOT NULL,
	age INT CHECK(age>=18)
);

SELECT * FROM datas;

--Insert data into datas table
INSERT INTO datas(first_name, last_name, department, salary, joining_date, age)
VALUES
	('Amit','Sharma','IT',60000.00, '2020/02/12', 29),
	('Rajesh', 'Kumar', 'Finance', 50000.50, '2026/05/26', 32),
	('Neha', 'Patel', 'HR', 70000.80, '2025/12/15', 26),
	('Ravi', 'Singh', 'IT', 55000.00, '2023/07/01', 29),
	('Anjali', 'Verma', 'Operations', 67000.30, '26/02/28', 30);

--Q1.Retrive all employees' first_name and their department
SELECT
	FIRST_NAME,
	DEPARTMENT
FROM
	DATAS;

--Q2.Update the salary of all employees in the 'IT' department by increasing it by 10% .
UPDATE datas
SET salary=salary+(salary*0.1)
WHERE department = 'IT';

--Q3.Delete all employees who are older than 34 years.
DELETE FROM datas
WHERE age>=34;

--Q4.Add a new column 'email' to the 'datas' table .
ALTER TABLE datas
ADD COLUMN email VARCHAR(100);

--Q5.Rename the 'department' column to 'dept_name' .
ALTER TABLE datas
RENAME COLUMN department TO dept_name;

SELECT * FROM employees_data;

--Q6.Retrive the name of employees who joined after january 1, 2021.
SELECT first_name, last_name, joining_date FROM datas
WHERE joining_date>'2021/01/01';

--Q7.Change the data type of the 'salary' column to INTEGER.
ALTER TABLE datas
ALTER COLUMN salary TYPE INTEGER USING salary::INTEGER;

--Q8.List all employees with their age and salary in descending order of salary.
SELECT first_name, age,salary FROM datas
ORDER BY salary DESC;

--Q9.Insert a new employee with the following details.
---------('Raj', 'Singh', 'marketing', 65000, '2022/09/15', 31)
INSERT INTO datas(first_name, last_name, dept_name, salary, joining_date, age)
VALUES
	('Raj', 'Singh', 'marketing', 65000, '2022/09/15', 31);

--Q10.Update age of employee +1 to every employee.
UPDATE datas
SET age=age+1;

--Update table name 'datas' to 'employeedata'.
ALTER TABLE datas
RENAME TO employees_data;


SELECT * FROM employees_data;