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

--Use Between,Like and IN Operators
--Q1. Retrieve employees whose salary is between 40000 and 60000 use Bitween Operator
SELECT first_name, last_name, salary
FROM emp_data
WHERE salary BETWEEN 40000 AND 60000;

--Q2. Find employes first_name start with 'S' use LIKE Operator 
SELECT first_name FROM emp_data
WHERE first_name LIKE 'S%';

--Q3. Find employes first_name end with 'a' use LIKE Operator 
SELECT first_name FROM emp_data
WHERE first_name LIKE '%a';


--Q4. Retrieve employes who belong to eigher the 'Finance' or 'Marketing' department using IN operators
SELECT first_name, last_name, department
FROM emp_data
WHERE department IN ('Finance','Marketing');







