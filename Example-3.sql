--Create Table
CREATE TABLE employee2(
		employee_id INT PRIMARY KEY,
		name VARCHAR(100) NOT NULL,
		position VARCHAR(50),
		department VARCHAR(50),
		hire_date DATE,
		salary NUMERIC(10,2)
);

SELECT * FROM employee2;

--Inserting data in Table
INSERT INTO employee2(employee_id, name, position, department, hire_date, salary)
		VALUES(101,'Shubham Gupta','Data Analyst','Data Science', '2022-05-15',65000.00),
			  (102,'Priya Verma','Software Engineer','IT','2021-09-21',75000.00),
			  (103,'Rajendra Desai','HR Manager','Human Resources','2019-03-10',82000.00),
			  (104,'Snehal Patel','Marketing Specialist','Marketing','2020-11-25',58000.00),
			  (105,'Vikramjeet Singh','Sales Executive','Sales','2023-02-12',62000.00);

--delete specific row
DELETE FROM employee2
WHERE employee_id=105;

--Delete specific column
ALTER TABLE employee2
DROP COLUMN salary;

-- Table deleting employee2
DROP TABLE IF EXISTS employee2;


			  