use Company_SD;


SELECT D.Dependent_name, D.Sex 
FROM Dependent D
JOIN Employee E ON D.ESSN = E.SSN
WHERE D.Sex = 'F'  AND E.Sex = 'F'
UNION 
SELECT D.Dependent_name, D.Sex 
FROM Dependent D
JOIN Employee E ON D.ESSN = E.SSN
WHERE D.Sex = 'M'  AND E.Sex = 'M'

----------2--------------

SELECT P.Pname, SUM(W.Hours)
FROM Project P
JOIN Works_for W ON W.Pno = P.Pnumber
GROUP BY P.Pname;

----------3------------

SELECT D.Dnum, D.Dname, D.MGRSSN, MIN(E.SSN)
FROM Departments D
JOIN Employee E ON D.Dnum = E.Dno
GROUP BY D.Dnum, D.Dname, D.MGRSSN;        

------------4-------------

SELECT D.Dname, MIN(E.Salary)AS MIN_S, MAX(E.Salary)AS MAX_S, AVG(E.Salary)AS AVG_S
FROM Departments D
JOIN Employee E ON D.Dnum = E.Dno
GROUP BY D.Dname;

------------5----------

SELECT E.Fname + ' ' + E.Lname AS Man
FROM Employee E
JOIN Departments D ON E.SSN = D.MGRSSN
LEFT JOIN Dependent Dep ON E.SSN = Dep.ESSN
WHERE Dep.ESSN IS NULL;

------------6----------

SELECT D.Dname, D.Dnum, COUNT(E.SSN)
FROM Departments D 
JOIN Employee E ON D.MGRSSN = E.SSN
GROUP BY D.Dnum, D.Dname
HAVING AVG(E.Salary) < 
(
SELECT AVG(Salary) FROM Employee
);

------------7-------------


SELECT E.Fname + ' ' + E.Lname AS Man , D.Dnum, P.Pname
FROM Employee E
JOIN Departments D ON E.SSN = D.MGRSSN
JOIN Project P ON D.Dnum = P.Dnum
JOIN Works_for W ON P.Pnumber = W.Pno
ORDER BY  D.Dnum, E.Lname, E.Fname;

-----------8----------

SELECT MAX(Salary)
FROM Employee;

SELECT MAX(Salary)
FROM Employee
WHERE Salary < (SELECT MAX(Salary) FROM Employee);

--------9-----------

SELECT E.Fname + ' ' + E.Lname AS Man 
FROM Employee E
INTERSECT
SELECT D.Dependent_name 
FROM Dependent D

-------10----------
SELECT DISTINCT E.SSN, E.Fname + ' ' + E.Lname AS Man 
FROM Employee E
JOIN Dependent Dep ON E.SSN = Dep.ESSN


SELECT  E.SSN, E.Fname + ' ' + E.Lname AS Man
FROM Employee E
WHERE EXISTS (
    SELECT DISTINCT E.SSN
    FROM Dependent D
    WHERE D.ESSN = E.SSN
);

--------11--------

INSERT INTO Departments (Dname, Dnum, MGRSSN, [MGRStart Date])
VALUES ('DEPT IT', 100, 112233, '2006-11-01');

---------12-----------

UPDATE Departments
SET MGRSSN = 968574, [MGRStart Date] = '2025-8-20'
WHERE Dnum = 100;


SELECT * FROM Departments WHERE Dnum = 20;
SELECT * FROM Employee WHERE SSN = 102672;
UPDATE Departments
SET MGRSSN = 102672, [MGRStart Date] = '2025-8-20'
WHERE Dnum = 20;




INSERT INTO Employee (Fname, Lname, SSN, Bdate, Address, Sex, Salary, Superssn, Dno)
VALUES ('Omar', 'Ali', 102660, '1995-05-12', 'Cairo', 'Male', 5000, NULL, 20);

SELECT * FROM Employee WHERE SSN = 102660;
SELECT * FROM Employee WHERE Superssn = 102672;
UPDATE Employee
SET Superssn = 102672
WHERE SSN = 102660;

----------13-----------

SELECT * FROM Dependent WHERE ESSN = 223344;

DELETE FROM Dependent
WHERE ESSN = 223344;

SELECT * FROM Departments WHERE Dnum = 223344;
SELECT * FROM Departments WHERE Dnum = 102672;

UPDATE Departments
SET MGRSSN = 102672
WHERE MGRSSN = 223344;


UPDATE Employee
SET Superssn = 102672
WHERE Superssn = 223344;


DELETE FROM Works_for
WHERE ESSN = 223344;


DELETE FROM Employee
WHERE SSN = 223344;

---------14-----------

UPDATE Employee
SET Salary = Salary * 1.3

WHERE SSN IN 
(
    SELECT W.ESSN
    FROM Works_for W
    JOIN Project P ON W.Pno = P.Pnumber
    WHERE P.Pname = 'Al Rabwah'
);
