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

--Import CSV File 
COPY
emp_data(employe_id, first_name, last_name, department, salary, joining_date, age)
FROM '‪C:\Users\rajgu\Documents\employe_data.csv'
DELIMITER ','
CSV HEADER;







