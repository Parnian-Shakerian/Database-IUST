-- Part 1
CREATE TABLE Emp ( 
    eid INTEGER, 
    ename CHAR(10), 
    age INTEGER,
    salary REAL,
    PRIMARY KEY (eid),
    CHECK ( salary >= 10000 )
)

-- Part 2
CREATE TABLE Dept ( 
    did INTEGER, 
    dname CHAR(10), 
    manager_id INTEGER,
    PRIMARY KEY (did),
    CHECK ( NOT EXISTS(
        SELECT * FROM Emp, Dept
        WHERE Emp.eid=Dept.manager_id AND Emp.age<30
    ) )
)

-- Part 3
CREATE ASSERTION AGE_CONSTRAINT
CHECK ( NOT EXISTS(
    SELECT * FROM Emp, Dept
    WHERE Emp.eid=Dept.manager_id AND Emp.age<30
))
-- Creating assertion is better as it helps the readability of the code and the errors