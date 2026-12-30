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

--Use Comparison Operators
-- retrieve employe name age 30
SELECT * FROM emp_data
WHERE age=30;

--match all except 30
SELECT first_name,age FROM emp_data
WHERE age!=30;

--salary greater than 50000
SELECT first_name,salary,age FROM emp_data
WHERE salary>=50000;


--salary less than 50000
SELECT first_name,salary,age FROM emp_data
WHERE salary<=50000;









