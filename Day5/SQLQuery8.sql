USE ITI;

SELECT COALESCE(St_Fname + ' ' + St_Lname, 'aa') AS St_Name
FROM Student
WHERE St_Age IS NOT NULL;

------2--------
SELECT DISTINCT Ins_Name
FROM Instructor

SELECT Ins_Name
FROM Instructor
GROUP BY Ins_Name;

-------3----------

SELECT S.St_Id, ISNULL(S.St_Fname, 'a') + ' ' + ISNULL(S.St_Lname, 'b') AS St_Full_Name, ISNULL(D.Dept_Name,'Dept_Name')
FROM Student S
INNER JOIN Department D ON D.Dept_Id = S. Dept_Id

-------4------------

SELECT I.Ins_Name FROM Instructor I

SELECT I.Ins_Name, ISNULL(D.Dept_Name, 'No Department')
FROM Instructor I
LEFT JOIN Department D ON D.Dept_Id = I. Dept_Id

----------5--------
SELECT Grade
FROM Stud_Course  --36 Grade

SELECT S.St_Id, ISNULL(S.St_Fname, 'a') + ' ' + ISNULL(S.St_Lname, 'b') AS St_Full_Name, ISNULL(C.Crs_Name,'Crs_Name')
FROM Student S
INNER JOIN Stud_Course SC ON S.St_Id = SC.St_Id
INNER JOIN Course C ON SC.Crs_Id = C.Crs_Id    --36 Grade
WHERE SC.Grade IS NOT NULL;  -- مش عامل فارق

---------6-------
SELECT Crs_Name  FROM Course  --12 Course
SELECT Top_Name  FROM Topic -- 5 Top_Name


SELECT COUNT(C.Crs_Name), T.Top_Name 
FROM Course C
INNER JOIN Topic T ON T.Top_Id = C.Top_Id
GROUP BY T.Top_Name;

---------7---------
SELECT Salary FROM Instructor; -- NULL

SELECT MAX(Salary), MIN(Salary) -- NULL, NULL
FROM Instructor;

--------8----------

SELECT Ins_Name, Salary -- NULL
FROM Instructor
WHERE Salary < (SELECT AVG(Salary) 
FROM Instructor)


--------9---------

SELECT D.Dept_Name
FROM Department D
INNER JOIN Instructor I ON D.Dept_Id = I.Dept_Id
WHERE Salary < (SELECT MIN(Salary) 
FROM Instructor) -- مفيييييششش

-------10----------

SELECT TOP (2) Salary, Ins_Name
FROM Instructor
ORDER BY Salary DESC;


SELECT Ins_Name, Salary
FROM (
SELECT Ins_Name, Salary, ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RN
FROM Instructor) AS T
WHERE RN <= 2;



----------11-------------


SELECT Ins_Name, COALESCE(CONVERT(VARCHAR(20),Salary)  , 'Bonus') AS S_Bonus
FROM Instructor;

---------12----------

SELECT AVG(Salary)
FROM Instructor;

--------13---------

SELECT St_Fname FROM Student  --14
SELECT Ins_Name FROM Instructor --15

SELECT S.St_Fname , (Sup.St_Fname + ' ' + Sup.St_Lname) AS St_Name
FROM Student S
INNER JOIN Student Sup 
    ON S.St_super = Sup.St_Id;

------14----------

SELECT *
FROM (
SELECT Ins_Name, Dept_Id, Salary, ROW_NUMBER() OVER (PARTITION BY Dept_Id ORDER BY Salary DESC) AS RN
FROM Instructor) AS T
WHERE RN <= 2;

-------15-------
SELECT Dept_Name FROM Department

SELECT  A.St_Name, A.Dept_Id, A.Dept_Name, A.Dept_Desc
FROM (
SELECT St_Fname + ' ' + St_Lname AS St_Name, S.Dept_Id, Dept_Name, Dept_Desc
, DENSE_RANK() OVER (PARTITION BY D.Dept_Name ORDER BY NEWID()
) AS RN
FROM Student S
INNER JOIN Department D ON S.Dept_Id = D.Dept_Id) AS A

WHERE RN = 1;

---------------------Part-2---------------------
Use AdventureWorks2012


SELECT SalesOrderID, ShipDate
FROM Sales.SalesOrderHeader
WHERE ShipDate >= '2002-07-28' AND ShipDate <= '2014-07-29';
--WHERE ShipDate BETWEEN '2002-07-28' AND '2014-07-29';

------------2-----------

SELECT ProductID, Name
FROM Production.Product
WHERE StandardCost < 110.00;

----------3--------

SELECT ProductID, Name
FROM Production.Product
WHERE Weight IS NULL;

--------4------------

SELECT ProductID, Name, Color
FROM Production.Product
WHERE Color IN ('Silver', 'Black', 'Red');

----------5--------


SELECT *
FROM Production.Product
WHERE Name LIKE 'B%';

----------6---------

UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3;


SELECT ProductDescriptionID, Description
FROM Production.ProductDescription
WHERE Description LIKE '%\_%' ESCAPE '\';

------------7-----------

SELECT OrderDate, SUM(TotalDue) AS TotalSum
FROM Sales.SalesOrderHeader
WHERE OrderDate BETWEEN '2001-07-01' AND '2014-07-31'
GROUP BY OrderDate

-------8---------

SELECT DISTINCT HireDate
FROM HumanResources.Employee;

--------9-------

SELECT AVG(DISTINCT ISNULL(ListPrice, 000))
FROM Production.Product;

--------10-------

SELECT 'The' + Name + 'is only' + CONVERT(VARCHAR(10), ListPrice  ) AS P_Info
FROM Production.Product
WHERE ListPrice BETWEEN 100 AND 120
ORDER BY ListPrice;

------11--------

SELECT *
INTO store_Archive
FROM Sales.Store;


SELECT *
INTO store_Archive2
FROM Sales.Store
WHERE 1 = 0;



------12-------

SELECT FORMAT(GETDATE(), 'dd/MM/yyyy')
UNION
SELECT FORMAT(GETDATE(), 'yyyy-MM-dd');



