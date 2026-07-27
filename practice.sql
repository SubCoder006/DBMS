-- 1. DDL (DATA DEFINITION LANGUAGE)
-- CREATE
-- ALTER TABLE
-- DROP
-- TRUNCATE
-- RENAME

-- 2. DRL/DQL (DATA RETRIEVAL LANGUAGE/DATA QUERY LANGUAGE)
-- SELECT

-- 3. DML (DATA MODIFICATION LANGUAGE)
-- INSERT
-- UPDATE
-- DELETE

-- 4. DCL (DATA CONTROL LANGUAGE)
-- GRANT
-- REVOKE

-- 5. TCL (TRANSACTION CONTROL LANGUAGE)
-- START TRANSACTION
-- COMMIT
-- ROLLBACK
-- SAVEPOINT

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS Worker;
DROP TABLE IF EXISTS Bonus;
DROP TABLE IF EXISTS Title;
DROP TABLE IF EXISTS Account;
DROP TABLE IF EXISTS Acc_details;
DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Customer;





CREATE TABLE Worker(
    WORKER_ID INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT(15),
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25)
);

INSERT INTO Worker (FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT)
VALUES
('Monika','Arora',100000,'2014-02-26 09:00:00','HR'),
('Niharika','Verma',80000,'2014-06-26 09:00:00','Admin'),
('Vishal','Singhal',300000,'2012-06-25 09:00:00','HR'),
('Amitabh','Singh',500000,'2014-02-23 09:00:00','Admin'),
('Vivek','Bhati',500000,'2014-11-24 09:00:00','Admin'),
('Vipul','Diwan',200000,'2024-02-26 09:00:00','Account'),
('Satish','Kumar',75000,'2014-05-21 09:00:00','Account'),
('Geeta','Chauhan',90000,'2014-04-20 09:00:00','Admin');

SELECT * FROM Worker;

CREATE TABLE Bonus(
    WORKER_REF_ID INT,
    BONUS_AMOUNT INT(10),
    BONUS_DATE DATETIME,
    FOREIGN KEY (WORKER_REF_ID)
    REFERENCES Worker(WORKER_ID)
    ON DELETE CASCADE
);

INSERT INTO Bonus
(WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
(001,5000,'2016-02-26'),
(002,3000,'2023-04-26'),
(003,3000,'2024-06-25'),
(004,3000,'2025-07-24'),
(005,3000,'2028-06-23');

SELECT * FROM Bonus;

CREATE TABLE Title(
    WORKER_REF_ID INT,
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME,
    FOREIGN KEY (WORKER_REF_ID)
    REFERENCES Worker(WORKER_ID)
    ON DELETE CASCADE
);

INSERT INTO Title 
(WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
(001,'Manager','2020-02-21 00:00:00'),
(002,'Executive','2020-08-21 00:00:00'),
(008,'Executive','2020-04-21 00:00:00'),
(005,'Manager','2020-08-21 00:00:00'),
(004,'Asst. Manager','2020-09-21 00:00:00'),
(006,'Executive','2020-09-29 00:00:00'),
(003,'Lead','2020-12-21 00:00:00'),
(007,'Lead','2020-11-21 00:00:00');

SELECT * FROM Title;

-- where
SELECT * FROM Worker WHERE SALARY > 100000;

SELECT * FROM Worker WHERE DEPARTMENT = 'HR';
-- between
SELECT * FROM Worker WHERE SALARY BETWEEN 100000 AND 300000;
-- or
SELECT * FROM Worker WHERE DEPARTMENT = 'Admin' OR DEPARTMENT = 'Account';
-- in
SELECT * FROM Worker WHERE DEPARTMENT IN ('Admin','Account');
-- not in
SELECT * FROM Worker WHERE DEPARTMENT NOT IN ('Admin','Account');
-- like
SELECT * FROM Worker WHERE FIRST_NAME LIKE '_i%';
-- order by
SELECT * FROM Worker ORDER BY SALARY ;
SELECT * FROM Worker ORDER BY SALARY DESC;
-- distinct
SELECT DISTINCT DEPARTMENT from Worker ;

-- group by
-- average aggregation
SELECT DEPARTMENT, AVG(SALARY) FROM  Worker GROUP BY DEPARTMENT;
-- count aggregation
SELECT DEPARTMENT, COUNT(DEPARTMENT) FROM  Worker GROUP BY DEPARTMENT;
-- min aggregation
SELECT DEPARTMENT, MIN(SALARY) FROM  Worker GROUP BY DEPARTMENT;
-- max aggregation
SELECT DEPARTMENT, MAX(SALARY) FROM  Worker GROUP BY DEPARTMENT;

-- having
SELECT DEPARTMENT,COUNT(DEPARTMENT) FROM Worker GROUP BY DEPARTMENT HAVING COUNT(DEPARTMENT) >=2;

-- constraints
-- 1. Primary Key - Not Null , unique
-- 2. Foreign Key - refer to Primary Key of other table
-- 3. Unique - no duplicates allowed like - Mobile No.,email address
-- 4. Check - data should follow some condition
-- 5. Default

CREATE TABLE Account(
    id INT PRIMARY KEY,
    name VARCHAR(50) UNIQUE,
    age INT CHECK(age>18),
    balance INT NOT NULL DEFAULT 0
);

INSERT INTO Account (id,name,age) VALUES
(1,'Akash',19),
(2,'Rupam',20),
(3,'Junaid',22);

-- Alter operations
-- ADD | MODIFY | CHANGE COLUMN | DROP COLUMN | RENAME |

ALTER TABLE Account ADD Interest FLOAT NOT NULL DEFAULT 0;
-- ALTER TABLE Account MODIFY Interest DOUBLE NOT NULL DEFAULT 0;
-- ALTER TABLE Account CHANGE COLUMN Interest Saving_interest FLOAT NOT NULL DEFAULT 0;
ALTER TABLE Account DROP COLUMN age;
ALTER TABLE Account RENAME TO Acc_details;

-- DESC Account;
PRAGMA TABLE_INFO(Acc_details);

SELECT * FROM Acc_details;


--- DML
CREATE TABLE Customer(
    id INT PRIMARY KEY,
    ename VARCHAR(50),
    Address VARCHAR(255),
    Gender char(2),
    City varchar(225),
    Pincode integer
);

insert into  Customer VALUES
(125,'Shayam singh','Ludhiana H.O','M','Ludhiana',141001),
(247,'Neel Shukla','Ashok Nagar','M','Jalandhar',144003),
(210,'Meena Singh','Dilbhar Nagar','F','Jalandhar',144002),
(477,'Rohan Arora','Park Street','M','Kolkata',714205);

select * from Customer;

insert into Customer(id,ename) values
(134,'Bob Felix'),
(1,'Ram Felix');


-- update set
update Customer set Address = 'Mumbai', Gender='M' where id = 134;
update Customer set Pincode = Pincode+1;

SELECT *  FROM Customer;

-- ON DELETE CASCADE and ON DELETE SET NULL
CREATE TABLE Order_Details (
    order_id INT PRIMARY KEY,
    delivery_date DATE,
    cust_id INT,
    FOREIGN KEY(cust_id) REFERENCES Customer(id) ON DELETE SET NULL
    -- FOREIGN KEY(cust_id) REFERENCES Customer(id) ON DELETE CASCADE
);

INSERT INTO Order_Details VALUES
(2,'2024-05-11',247),
(6,'2025-05-11',1);

SELECT * FROM Order_Details;
DELETE FROM Customer WHERE id = 1;

-- replace
INSERT INTO Customer VALUES
(1251,'Ram Kumar','Dilbagh Nagar','M','Jalandhar',NULL);
-- behave like replacement
REPLACE INTO Customer (id, City) VALUES
(1251,'Amritsar');
-- behave like insert
REPLACE INTO Customer (id, ename, City) VALUES
(1340,'Rajib Singh','Amritsar');

SELECT * FROM Customer;

