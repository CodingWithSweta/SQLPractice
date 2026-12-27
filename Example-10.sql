--Drop the table if it already exists
DROP TABLE IF EXISTS emp_data;

--Create the datas table
CREATE TABLE emp_data(
	employe_id INT PRIMARY KEY,
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR(20) NOT NULL,
	department VARCHAR(20),
	salary NUMERIC(10,2),
	joining_date DATE,
	age INT
);

SELECT * FROM emp_data;

--Import CSV File directly
--go to table - right click - select import export option - 
--general option - select file - format - csv, options - header ok and then click okay

--Q1. Retrieve the first_name, salary, and calculate a 10% bonus on the salary.
SELECT first_name, salary,(salary*0.10) AS Bonus
FROM emp_data;

--Q2. Calculate the Annual Salary and Salary Increment by 5% - show the monthly new salary as well
SELECT first_name, last_name, salary,
		(salary*12) AS Annual_salary,
		(salary*0.05) AS Increment_salary,
		(salary + salary*0.05) AS New_salary  --or,  (salary *1.05)
FROM emp_data;

















