Use ITI;

CREATE VIEW S1
WITH ENCRYPTION
AS
SELECT S.St_Fname + ' ' + S.St_Lname AS F_Name, C.Crs_Name, SC.Grade 
FROM Student S
INNER JOIN Stud_Course SC ON S.St_Id = SC.St_Id
INNER JOIN Course C ON SC.Crs_Id = C.Crs_Id
WHERE SC.Grade > 50;

sp_helptext 'S1'

-------2---------

CREATE VIEW S2
WITH ENCRYPTION
AS
SELECT S.St_Fname + ' ' + S.St_Lname AS M_Name, T.Top_Name
FROM Student S
 JOIN Student M ON S.St_super = M.St_Id
INNER JOIN Stud_Course SC ON S.St_Id = SC.St_Id
INNER JOIN Course C ON SC.Crs_Id = C.Crs_Id
JOIN Topic T ON C.Top_Id = T.Top_Id

sp_helptext 'S2'


--------3---------
SELECT * FROM [ITI].[Company].[Department]

CREATE VIEW S3
WITH ENCRYPTION
AS
SELECT I.Ins_Name, D.Dept_Name 
FROM Instructor I
INNER JOIN [ITI].[Company].[Department] D  ON I.Dept_Id = D.Dept_Id
WHERE D.Dept_Name IN ('SD', 'Java');

sp_helptext 'S3'

-------4---------



CREATE VIEW V1
WITH ENCRYPTION
AS
SELECT * 
FROM Student 
WHERE St_Address IN ('Alex', 'Cairo');

sp_helptext 'V1'

--------5--------

Use Company_SD;


CREATE VIEW S5
WITH ENCRYPTION
AS
SELECT p.Pname, COUNT(Fname) AS N_Of_E
FROM Project p
INNER JOIN Works_for W ON P.Pnumber = W.Pno
INNER JOIN Employee E ON W.ESSn = E.SSN
GROUP BY P.Pname


sp_helptext 'S5'

-------6------

Use ITI;

SELECT * FROM [ITI].[Company].[Department]

CREATE CLUSTERED INDEX index_Hiredate
ON [ITI].[Company].[Department](manager_Hiredate);

------7------

CREATE UNIQUE INDEX S_Age
ON Student(St_Age);

-------8-----
Use Company_SD;

DECLARE Cursor1 CURSOR FOR
    SELECT E.SSN, E.Salary FROM Employee E
FOR UPDATE
DECLARE  @id INT, @S DECIMAL(10,2)
OPEN Cursor1
FETCH NEXT FROM Cursor1 INTO @id, @S

WHILE @@FETCH_STATUS = 0
BEGIN
IF @S < 3000
BEGIN
UPDATE Employee
SET Salary = Salary * 1.1
WHERE SSN = @id
END;
ELSE IF @S >=3000
BEGIN
UPDATE Employee
SET Salary = Salary * 1.2
WHERE SSN = @id
END;
FETCH NEXT FROM Cursor1 INTO @id, @S
END
CLOSE Cursor1
DEALLOCATE Cursor1;

-------9-----
Use ITI;


DECLARE d_cursor CURSOR FOR
SELECT D.Dept_Name, S.St_Fname + ' ' + S.St_Lname AS M_Name
FROM [ITI].[Company].[Department] D
INNER JOIN Student S ON D.Dept_Id = s.Dept_Id
 JOIN Student M ON S.St_super = M.St_Id

DECLARE @DName NVARCHAR(100), @MName NVARCHAR(100)

OPEN d_cursor

FETCH NEXT FROM d_cursor INTO @DName, @MName

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT  @DName + @MName
    FETCH NEXT FROM d_cursor INTO @DName, @MName
END

CLOSE d_cursor
DEALLOCATE d_cursor;

----------10--------
Use ITI;


DECLARE c1 CURSOR  
FOR 
SELECT st_fname FROM Student WHERE St_Fname is not null
FOR read only
DECLARE @all_name NVARCHAR(100)  ,@sname NVARCHAR(50)
OPEN c1
FETCH c1 INTO @sname
while  @@FETCH_STATUS=0
BEGIN 
SET @all_name =concat(@all_name ,',',@sname )

FETCH c1 INTO @sname
END
SELECT @all_name 
CLOSE c1 
DEALLOCATE c1


---------11--------

CREATE TABLE DT (
    UserID INT PRIMARY KEY,
    T_Amount INT
)

CREATE TABLE LT (
    UserID INT PRIMARY KEY,
    T_Amount INT
);

INSERT INTO DT (UserID, T_Amount) VALUES
(1, 1000),
(2, 2000),
(3, 1000);

INSERT INTO LT (UserID, T_Amount) VALUES
(1, 4000),
(4, 2000),
(2, 10000);

MERGE INTO LT l
USING DT AS d
ON l.UserID = d.UserID

WHEN MATCHED 
THEN UPDATE SET l.T_Amount = d.T_Amount
WHEN NOT MATCHED 
THEN INSERT VALUES (d.UserID, d.T_Amount);








