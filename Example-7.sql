----- Alter column in SQL-----

-- Drop the table if it already exists
DROP TABLE IF EXISTS admins;

--Create the userr table
CREATE TABLE IF NOT EXISTS admins(
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL,
	age INT,
	city VARCHAR(50)
);

--Show all column in data output
SELECT * FROM admins;

--Insert 5 sample users into the userr table
INSERT INTO admins(username, email, age, city)
VALUES('Rajesh', 'rajesh@gmail.com', 35, 'Mumbai'),
	  ('Shubham', 'shubu@gmail.com', 28, 'Banglore'),
	  ('Sweta', 'sweta@gmail.com', 28, 'Hajipur'),
	  ('Ankit', 'ankit@gmail.com',30, 'Delhi'),
	  ('Sneha', 'sneha@gmail.com',22, 'Hyderabad');

--particular column show in display
SELECT user_id, username FROM admins;

--Update data
UPDATE admins
SET age=37
WHERE username='Rajesh';

-- Arrenge data in assending order
SELECT * FROM admins ORDER BY user_id ASC;

--Update city
UPDATE admins
SET city='Chennai'
WHERE age>=30;

--Update age & city
UPDATE admins
SET age=31, city='Kolkata'
WHERE username='Ankit';

--Update email 
UPDATE admins
SET email='ankit@yahoo.com'
WHERE username='Ankit';

--Update email 
UPDATE admins
SET email='rajesh@yahoo.com'
WHERE username='Rajesh';


-- Using Like commant in update data
UPDATE admins
SET age=age+1
WHERE email LIKE '%@gmail.com';

-- To rename the username column to full_name
ALTER TABLE admins
RENAME COLUMN username TO full_name;

-- To change the age column's data type from INT to SMALLINT
ALTER TABLE admins
ALTER COLUMN age TYPE SMALLINT;

SELECT * FROM admins;

--To add a NOT NULL CONSTRAINT to city column
ALTER TABLE admins
ALTER COLUMN city SET NOT NULL;

--Remove CONSTRAINT to age column
ALTER TABLE admins
DROP CONSTRAINT age;

--Adding CHECK CONSTRAINT to age column
ALTER TABLE admins
ADD CONSTRAINT age CHECK(age>=18);

INSERT INTO admins(full_name, email, age, city)
VALUES('Ram', 'ram@gmail.com', 19, 'Patna');

--To change the table name  from admins to Adminss
ALTER TABLE admins
RENAME TO Adminss;

SELECT * FROM Adminss;



