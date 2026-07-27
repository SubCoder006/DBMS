DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Client;


CREATE TABLE Employee(
    id INTEGER PRIMARY KEY,
    fname VARCHAR(50),
    lname VARCHAR(50),
    age INT,
    emailID VARCHAR(50),
    phoneNo VARCHAR(15),
    city VARCHAR(50)
);


CREATE TABLE Client(
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    emailID VARCHAR(50),
    phoneNo VARCHAR(15),
    city VARCHAR(50),
    empID INT,
    FOREIGN KEY(empID) REFERENCES Employee(id)
);


CREATE TABLE Project(
    id INTEGER PRIMARY KEY,
    empID INT,
    name VARCHAR(50),
    startdate DATE,
    clientID INT,
    FOREIGN KEY(empID) REFERENCES Employee(id),
    FOREIGN KEY(clientID) REFERENCES Client(id)
);

INSERT INTO Employee VALUES
(1,'Aman','Proto',32,'aman@gmail.com','898','Delhi'),
(2,'Yagya','Narayan',44,'yagya@gmail.com','222','Palam'),
(3,'Rahul','BD',22,'rahul@gmail.com','444','Kolkata'),
(4,'Jatin','Hermit',31,'jatin@gmail.com','666','Raipur'),
(5,'PK','Pandey',21,'pk@gmail.com','555','Jaipur'),
(6,'John','Smith',30,'john@gmail.com','777','Mumbai');

INSERT INTO Client VALUES
(1,'Mac','Rogers',47,'mac@hotmail.com','333','Kolkata',3),
(2,'Max','Poirier',27,'max@gmail.com','222','Kolkata',3),
(3,'Peter','Jain',24,'peter@abc.com','111','Delhi',1),
(4,'Sushant','Aggarwal',23,'sushant@yahoo.com','45454','Hyderabad',5),
(5,'Pratap','Singh',36,'p@xyz.com','777','Mumbai',2),
(6,'David','Lee',40,'david@gmail.com','999','Pune',NULL);

INSERT INTO Project VALUES
(1,1,'A','2021-04-21',3),
(2,2,'B','2021-03-12',1),
(3,3,'C','2021-01-16',5),
(4,3,'D','2021-04-27',2),
(5,5,'E','2021-05-01',4),
(6,6,'F','2021-06-01',NULL);

-- INNER JOIN
-- enlist all the empoyee ID's, aes along with the project allocated to them
select e.id,e.fname,e.lname,p.id,p.name from Employee as e
INNER JOIN Project as p ON e.id = p.empID;

-- fetch out all the employee IDs and their contract details who  have been working
-- from jaipur with the clients name working in Hyderabad

select e.id,e.emailID,e.phoneNo,c.first_name,c.last_name from Employee as e 
INNER JOIN Client as c ON e.id = c.empID;

-- LEFT JOIN
-- Fetch out each project allocated to each employee
SELECT * from Employee as e 
LEFT JOIN Project as p ON e.id = p.empID;

--  RIGHT JOIN
-- List out all the projects along with the employee's name and their respective allocated email ID
SELECT p.id,p.name,e.fname,e.lname,e.emailID FROM Employee e 
RIGHT JOIN Project as p ON e.id = p.empID;

-- CROSS JOIN 
-- List out all the combinations possible for the employee's name and projects that can exist
SELECT e.id,e.fname, e.lname, p.id, p.name FROM Employee as e 
CROSS JOIN Project as p ON e.id = p.empID;


-- INNER JOIN without JOIN
SELECT e.id,e.fname,e.lname,e.emailID,p.name from Employee as e,
Project as p WHERE e.id = p.empID;

-- LEFT JOIN without JOIN
select * from Employee as e,
Project as p WHERE e.id = p.empID;

