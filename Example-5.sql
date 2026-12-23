-- Drop the table if it already exists
DROP TABLE IF EXISTS userr;

--Create the userr table
CREATE TABLE IF NOT EXISTS userr(
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL,
	age INT,
	city VARCHAR(50)
);

--Show all column in data output
SELECT * FROM userr;

--Insert 5 sample users into the userr table
INSERT INTO userr(username, email, age, city)
VALUES('Rajesh', 'rajesh@gmail.com', 35, 'Mumbai'),
	  ('Shubham', 'shubu@gmail.com', 28, 'Banglore'),
	  ('Sweta', 'sweta@gmail.com', 28, 'Hajipur'),
	  ('Ankit', 'ankit@gmail.com',30, 'Delhi'),
	  ('Sneha', 'sneha@gmail.com',22, 'Hyderabad');

--particular column show in display
SELECT user_id, username FROM userr;

--Update data
UPDATE userr
SET age=37
WHERE username='Rajesh';

-- Arrenge data in assending order
SELECT * FROM userr ORDER BY user_id ASC;

--Update city
UPDATE userr
SET city='Chennai'
WHERE age>=30;

--Update age & city
UPDATE userr
SET age=31, city='Kolkata'
WHERE username='Ankit';

--Update email 
UPDATE userr
SET email='ankit@yahoo.com'
WHERE username='Ankit';

--Update email 
UPDATE userr
SET email='rajesh@yahoo.com'
WHERE username='Rajesh';


-- Using Like commant in update data
UPDATE userr
SET age=age+1
WHERE email LIKE '%@gmail.com';










