--------UPDATE DATA WITH TOOLBAR---------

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


-- Arrenge data in assending order
SELECT * FROM admins ORDER BY user_id ASC;

-- Delete data in Rows
DELETE FROM admins 
WHERE user_id=6;

