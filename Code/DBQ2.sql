#Part 1
SELECT pnames
FROM Parts, Catalog
WHERE Parts.pid=Catalog.pid AND Catalog.sid!=null;

#Part 2
SELECT Suppliers.sid
FROM Suppliers, Catalog, Parts
WHERE Catalog.sid=Suppliers.sid AND Catalog.pid=Parts.pid AND Parts.color="red" 
INTERSECT
SELECT Suppliers.sid
FROM Suppliers, Catalog, Parts
WHERE Catalog.sid=Suppliers.sid AND Catalog.pid=Parts.pid AND Parts.color="green";

#Part 3
SELECT Suppliers.sid
FROM Suppliers, Catalog, Parts
WHERE Catalog.sid=Suppliers.sid AND Catalog.pid=Parts.pid AND (Parts.color="red" OR Parts.color="green";
