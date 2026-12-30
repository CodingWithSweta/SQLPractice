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

--Use Logical Operators
--Retrieve employe salary greater than and equal to 60000 and age is 30 with using AND Operators
SELECT * FROM emp_data
WHERE age>=30 AND salary >=60000;

---Retrieve employe salary, age is greater than and equal to 90000 and 30 with using OR Operators
SELECT * FROM emp_data
WHERE age>=30 OR salary >=90000;

--Using NOT Operators
SELECT * FROM emp_data
WHERE NOT (department='IT');







