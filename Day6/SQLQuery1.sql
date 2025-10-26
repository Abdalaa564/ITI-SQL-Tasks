
Use ITI;

CREATE FUNCTION getmonth(@inputdate DATE)
RETURNS NVARCHAR(20)
AS
BEGIN 
DECLARE @Month NVARCHAR(20)

SET @Month=DATENAME(MONTH,@inputdate)
RETURN @Month
END 


select dbo.getmonth('1/13/2000')
select dbo.getmonth('8/23/2025')

---------2--------

CREATE FUNCTION getnumber(@inputstart INT, @inputend INT)
RETURNS @R TABLE (Number INT)
AS
BEGIN
DECLARE @C INT;
SET @C = @inputstart;
WHILE @C <= @inputend 
BEGIN
INSERT INTO @R VALUES (@C);
SET @C = @C + 1;
END
RETURN
END


SELECT * FROM dbo.getnumber(1, 13);

--------3-------

CREATE FUNCTION dbo.Get_St_D(@St_Id INT)
RETURNS TABLE
AS
RETURN (
    SELECT D.Dept_Name, (S.St_Fname + ' ' + S.St_Lname) AS FName
    FROM Student S
    INNER JOIN Department D ON S.Dept_Id = D.Dept_Id
    WHERE S.St_Id = @St_Id
);

SELECT * FROM dbo.Get_St_D(7);

--------------4----------

CREATE FUNCTION dbo.Get_Check_St_D(@St_Id INT)
RETURNS VARCHAR(200)
AS
BEGIN
DECLARE @Fname VARCHAR(100), @Lname VARCHAR(100), @Result VARCHAR(100)

SELECT @Fname = St_Fname, @Lname = St_Lname
FROM Student
WHERE St_Id = @St_Id

IF @Fname IS NULL AND @Lname IS NULL
SET @Result = 'First name & last name are null'
ELSE IF @Fname IS NULL
SET @Result = 'first name is null'
ELSE IF @Lname IS NULL
SET @Result = 'last name is null'
ELSE
SET @Result = 'First name & last name are not null'


RETURN @Result;
END

SELECT dbo.Get_Check_St_D(1) 
SELECT dbo.Get_Check_St_D(2) 
SELECT dbo.Get_Check_St_D(3) 

-------5--------

CREATE FUNCTION dbo.Get_Ma_Info(@mid INT)
RETURNS TABLE
AS
RETURN (
SELECT D.Dept_Name, D.Manager_hiredate , I.Ins_Name AS MAngerName
FROM Department D
INNER JOIN Instructor I ON D.Dept_Manager = I.Ins_Id
WHERE I.Ins_Id=@mid

)

SELECT * FROM dbo.Get_Ma_Info(1);

--------6--------

CREATE FUNCTION dbo.Get_F_L_F_Name(@Format nvarchar(20))
RETURNS @t TABLE ( Ename nvarchar(20))

AS
BEGIN
IF @Format ='first'
INSERT INTO @t
SELECT st_fname FROM Student
ELSE IF @Format ='last'
INSERT INTO @t
SELECT  St_Lname FROM Student
ELSE IF @Format ='full'
INSERT INTO @t
SELECT concat(st_fname,'  ',St_Lname ) full_Name FROM Student
ELSE
INSERT INTO @t
SELECT 'No data'
RETURN
END

SELECT * FROM dbo.Get_F_L_F_Name('first')
SELECT * FROM dbo.Get_F_L_F_Name('last')
SELECT * FROM Get_F_L_F_Name('full')
SELECT * FROM Get_F_L_F_Name('abdalaa') 

--------7------

SELECT St_Id,  SUBSTRING(St_Fname, 1, LEN(St_Fname) - 1)
FROM Student

-------8--------

DELETE SC
FROM Stud_Course SC JOIN Student S
ON SC.St_Id = S.St_Id
JOIN Department D ON S.Dept_Id = D.Dept_Id
WHERE D.Dept_Name = 'SD'; 

------9-------

CREATE SCHEMA Company;
ALTER SCHEMA Company TRANSFER dbo.Department

CREATE SCHEMA Human_Resource
ALTER SCHEMA Human_Resource TRANSFER  dbo.Employee  

-----10-----

SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_NAME = 'Employee';

------11-------
USE Company_SD;

CREATE SYNONYM Emp FOR HumanResource.Employee
SELECT * FROM Employee
SELECT * FROM HumanResource.Employee;
SELECT * FROM Emp;
SELECT * FROM [Human Resource].Emp


----------------Part2--------------------

CREATE DATABASE Part2;

USE Part2;

CREATE TABLE Course (
    CID INT IDENTITY(1,1) PRIMARY KEY, --AUTO_INCREMENT 
    CName NVARCHAR(100) NOT NULL,
    Duration INT NOT NULL UNIQUE
)


CREATE TABLE Instructor (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    FName NVARCHAR(100) NOT NULL,
    LName NVARCHAR(100) NOT NULL,
    BD DATE NOT NULL,
    OverTime DECIMAL(10,2) NOT NULL UNIQUE,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary BETWEEN 1000 AND 5000) DEFAULT 3000,
    HireDate DATE NOT NULL DEFAULT GETDATE(),
    Address NVARCHAR(200) CHECK (Address IN ('Cairo', 'Alex')),

    NetSalary AS (Salary + OverTime),
    Age AS (YEAR(GETDATE()) - YEAR(BD))
)


CREATE TABLE Lab (
    LID INT IDENTITY(1,1) PRIMARY KEY,
    Location NVARCHAR(100),
    Capacity INT CHECK(Capacity < 20),
    CID INT,

    FOREIGN KEY (CID) REFERENCES Course(CID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
)

CREATE TABLE Teach (
    ID INT NOT NULL,
    CID INT NOT NULL,

    PRIMARY KEY (ID, CID),

    FOREIGN KEY (ID) REFERENCES Instructor(ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (CID) REFERENCES Course(CID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
)











