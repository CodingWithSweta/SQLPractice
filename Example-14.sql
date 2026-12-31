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

--Use Other operators

-- new column email
ALTER TABLE emp_data
ADD COLUMN email VARCHAR(100);

--Q1. Find employes where the email column IS NULL (if applicable).
SELECT first_name, last_name, email
FROM emp_data
WHERE email IS NULL;

--Q2. List employes sorted by salary in DESCENDING order.
SELECT first_name, last_name, salary
FROM emp_data
ORDER BY salary DESC;

--Q3. Retrieve the top 5 highest paid employes.
SELECT first_name, last_name, salary
FROM emp_data
ORDER BY salary DESC
LIMIT 5;

--Q4. Retrieve a list of unique departments.
SELECT DISTINCT department
FROM emp_data;









