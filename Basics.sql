-- SQLite
-- drop table if exists --
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS manager;
DROP TABLE IF EXISTS student;


-- create table -- 
CREATE TABLE department(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO department
VALUES 
(101,'App Dev'),
(102,'Software Engineer'),
(103,'Product Manager'),
(104,'Planning Manager'),
(105,'Technical Assitant'),
(108,'Senior Software Assitant'),
(109,'Senior Technical Assitant');

CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY(dept_id)
    REFERENCES department(dept_id)
);

-- insert data --
INSERT INTO employee
VALUES
(1,'Alice',23,50000,101),
(2,'Bob',25,60000,102),
(3,'Charlie',24,55000,106),
(4,'Ajanta',23,58000,103),
(5,'Ravi',25,70000,102),
(6,'Sundar',NULL,60000,104),
(7,'Tushar',23,45000,107),
(8,'Amar',NULL,60000,103),
(9,'Mani',NULL,80000,107),
(10,'Jindal',25,45000,106),
(11,'Rahul',NULL,60000,103),
(12,'Lakhan',24,70000,105);

CREATE TABLE manager(
    manager_id INT PRIMARY KEY,
    manager_name VARCHAR(50)
);

INSERT INTO manager
VALUES
(1,'Moshin Abdul Mollah'),
(2,'Avijit Sen Gupta');

INSERT INTO employee(emp_id,name)
VALUES (13,'David');

-- view data --
SELECT * FROM employee;

SELECT name, salary FROM employee;

-- where --
SELECT * FROM employee 
WHERE salary > 50000;

SELECT * FROM employee
WHERE age > 22 OR dept_id = 101;

SELECT * FROM employee
WHERE age > 22 AND salary > 50000;

SELECT * FROM employee
WHERE NOT dept_id = 101;

-- distinct --
SELECT DISTINCT dept_id
FROM employee
LIMIT 4;

-- order by -- 
SELECT * FROM employee
ORDER BY salary;

SELECT * FROM employee
ORDER BY salary DESC;

-- limit --
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 3;

-- update --
UPDATE employee
SET salary = 70000
WHERE emp_id = 13;

UPDATE employee
SET dept_id = 103
WHERE emp_id = 13;

-- delete -- 
DELETE FROM employee
WHERE emp_id = 3;

-- delete all rows --
-- DELETE FROM employee; --

-- alter table --
ALTER TABLE employee
ADD city VARCHAR(30);

ALTER TABLE employee 
DROP COLUMN city;

ALTER TABLE employee
RENAME COLUMN emp_id TO employee_id;

-- DROP TABLE employee; --

-- aggregate functions --
SELECT AVG(salary),SUM(salary)
FROM employee;

SELECT MAX(salary),MIN(salary)
FROM employee;

SELECT COUNT(*)
FROM employee;

-- group by --
SELECT dept_id,AVG(salary)
from employee
GROUP BY dept_id;

-- having --
SELECT dept_id,AVG(salary)
FROM employee
WHERE age > 22
GROUP BY dept_id
HAVING AVG(salary) >= 55000;

-- like --
SELECT *
FROM employee
WHERE name LIKE 'A%';

SELECT *
FROM employee
WHERE name LIKE '%v';

SELECT *
FROM employee
WHERE name LIKE '%ar%';

SELECT *
FROM employee
WHERE name LIKE '_____';

-- between -- 
SELECT *
FROM employee
WHERE salary BETWEEN 60000 and 70000;

-- in --
SELECT *
FROM employee
WHERE dept_id IN (101,102);

-- is null --
SELECT * FROM employee
WHERE age IS NULL;

SELECT * FROM employee
WHERE age IS NOT NULL;

-- aliases --
SELECT name AS EmpName,
salary AS Income
FROM employee;

-- inner join --
SELECT e.name,
d.dept_name
FROM employee e
INNER JOIN department d
ON e.dept_id = d.dept_id;

-- left join -- 
SELECT e.name,
d.dept_name
FROM employee e
LEFT JOIN department d
ON e.dept_id = d.dept_id;

-- right join --
SELECT e.name,
d.dept_name
FROM employee e
RIGHT JOIN department d
ON e.dept_id = d.dept_id;

-- full outer join -- 
SELECT e.name,
d.dept_name
FROM Employee e
FULL OUTER JOIN Department d
ON e.dept_id = d.dept_id;

-- union --
SELECT name
FROM employee
UNION
SELECT manager_name
from manager;

-- keep duplicates -- 
SELECT name
FROM employee
UNION ALL
SELECT manager_name
from manager;

-- subquery --
SELECT * FROM employee
WHERE salary > (
SELECT AVG(salary)
FROM employee
);

-- exists --
SELECT * FROM department d
WHERE EXISTS (
SELECT *
FROM employee e
WHERE e.dept_id = d.dept_id
);

-- not exists --
SELECT * FROM department d
WHERE NOT EXISTS (
SELECT *
FROM employee e
WHERE e.dept_id = d.dept_id
);

-- constraints --
CREATE TABLE student(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK(age>=18),
    email VARCHAR(100) UNIQUE,
    dept INT DEFAULT 1
);

INSERT INTO student
VALUES
(1,'Subayan',20,'subayanghosh@gmail.com',3),
(2,'Avighna',18,'avighnaghosh@gmail.com',6),
(3,'Debjit',21,'debjitgoshal@gmail.com',4);

INSERT INTO student(id,name,age,email)
VALUES(4,'Raj',19,'rajmukherjee@gmail.com');

SELECT * 
FROM student;