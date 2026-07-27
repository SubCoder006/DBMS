DROP TABLE IF EXISTS Dept1;
DROP TABLE IF EXISTS Dept2;


CREATE TABLE Dept1(
    empid INT,
    name VARCHAR(20),
    role VARCHAR(20)
);

INSERT INTO Dept1 VALUES
(1,'A','engineer'),
(2,'B','salesman'),
(3,'C','manager'),
(4,'D','salesman'),
(5,'E','engineer'),
(6,'F','marketing');

CREATE TABLE Dept2(
    empid INT,
    name VARCHAR(20),
    role VARCHAR(20)
);

INSERT INTO Dept2 VALUES
(3,'C','manager'),
(6,'F','marketing'),
(7,'G','salesman');

-- UNION
SELECT * FROM Dept1
UNION
SELECT * FROM Dept2;

-- UNION ALL - keeps duplicate row
SELECT * FROM Dept1
UNION ALL
SELECT * FROM Dept2;

-- INTERSECT
SELECT * FROM Dept1
INTERSECT
SELECT * FROM Dept2;

-- EXCEPT
SELECT * FROM Dept1
EXCEPT
SELECT * FROM Dept2;

-- REVERSE EXCEPT
SELECT * FROM Dept2
EXCEPT
SELECT * FROM Dept1;

-- select out all the employees who work for both the department
SELECT dept1.* from Dept1 INNER JOIN Dept2 USING(empid);

