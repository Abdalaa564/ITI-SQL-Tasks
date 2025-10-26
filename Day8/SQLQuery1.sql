USE ITI;

DROP PROCEDURE GetStbyD;
------

CREATE PROC GetStbyD
AS
BEGIN
    SELECT COUNT(s.St_Id), d.Dept_Name 
    FROM [ITI].[Company].[Department] d
    JOIN Student s ON d.Dept_Id = s.Dept_Id
    GROUP BY d.Dept_Name
END;

DECLARE @t TABLE(x INT, y VARCHAR(20))
INSERT INTO @t
EXECUTE GetStbyD
SELECT * FROM @t;

-- SELECT COUNT(*) FROM @t

------2---------
USE Company_SD;

SELECT * FROM Project
DROP PROCEDURE GetEmp;
-------

CREATE PROC GetEmp
AS
BEGIN
DECLARE @Emp INT
    SELECT @Emp=COUNT(*)--, P.Pname 
    FROM Employee E
    INNER JOIN Works_for W ON E.SSN = W.ESSN
    INNER JOIN Project P ON W.PNO = P.Pnumber
	WHERE Pname= 'Al Rabwah'
    --GROUP BY P.Pname 
IF @Emp >= 3
    select 'The number of employees in the project p1 is 3 or more'
 IF @Emp < 3 --ELSE IF @Emp < 3
BEGIN
    select 'The following employees work for the project p1'
END
END
-- SELECT @Emp = EXECUTE GetStbyD



EXECUTE GetEmp

-----------------3---------

USE Company_SD;

SELECT * FROM Works_for
DROP PROCEDURE GetOldEmp;
-------

CREATE PROC GetOldEmp @OldEmp INT, @NewEmp INT, @PEmpName INT
AS
--DECLARE @Emp INT;
BEGIN
    UPDATE Works_for
    SET ESSN = @NewEmp
    WHERE ESSN = @OldEmp  AND PNO = @PEmpName;
END;


EXEC GetOldEmp @OldEmp = 112233, @NewEmp = 11223344, @PEmpName = 100;

---------------4-----------

ALTER TABLE Project
ADD Budget DECIMAL(10,2);

CREATE TABLE AuditTable  (
    ProjectNo  INT,
    UserName NVARCHAR(200),
    ModifiedDate DATETIME,
    Budget_Old DECIMAL(10,2),
    Budget_New DECIMAL(10,2)
);


create trigger tc
on Project
after update 
as
if update(Budget)
begin
declare @old DECIMAL(10,2),@new DECIMAL(10,2), @pno INT
select @old=Budget, @pno = Pnumber from deleted 
select @new=Budget, @pno = Pnumber from inserted
insert into AuditTable 
values (@pno, suser_name(),getdate(),@old,@new)
end


UPDATE Project
SET Budget = 100000
WHERE Pnumber = 1;

SELECT * FROM AuditTable;


--------5---------

create trigger t10 
on Departments 
after insert 
as 
--if format(getdate(),'dddd') = 'friday'
begin
select 'Print a message for user to tell him that he can’t insert a new record in that table'
rollback
end

INSERT INTO [Company_SD].[dbo].[Departments] (Dname, Dnum, MGRSSN, [MGRStart Date])
VALUES ('AAAA', 7, 1111, GETDATE());


-----------6--------
DROP trigger t10;

create trigger t10 
on [Employee] 
after insert 
as 
IF DATENAME(MONTH, GETDATE()) = 'March'
begin
select 'Print a message for user to tell him that he can’t insert a new record in that table'
rollback
end

INSERT INTO [Company_SD].[dbo].[Employee] ([Fname],[Lname],[SSN],[Bdate],[Address],[Sex],[Salary],[Superssn])
VALUES ('AAAA', 'BBBB', 'CCC', 1111, '2000-13-1', 'Bins', 'M', 900000, NULL);


---------7--------
ALTER TABLE Project
ADD Budget DECIMAL(10,2);

CREATE TABLE AuditTable  (
    ProjectNo  INT,
    UserName NVARCHAR(200),
    ModifiedDate DATETIME,
    Budget_Old DECIMAL(10,2),
    Budget_New DECIMAL(10,2)
);


CREATE TABLE Student_Audit  
(  
    ServerUserName NVARCHAR(200),
    NDate DATETIME,
    Note NVARCHAR(500)
);

USE ITI;

CREATE TRIGGER t3
ON Student
AFTER INSERT
AS
BEGIN
    DECLARE @UserName NVARCHAR(100), @Date DATETIME, @Id INT, @Note NVARCHAR(500)

    SET @UserName = SUSER_SNAME()
    SET @Date = GETDATE()
    SET @Note = @UserName

    SELECT @Id = St_Id FROM inserted


    INSERT INTO Student_Audit (ServerUserName, NDate, Note)
    VALUES (@UserName, @Date, @Note)
END;

INSERT INTO [dbo].[Student] (St_Id, St_Fname, St_Lname, St_Address, St_Age, Dept_Id, St_super)
VALUES 
(1, 'AA', 'DD', 'Bins', 22, 10, 3),
(2, 'SS', 'FF', 'Beni', 21, 10, 1);

SELECT * FROM Student_Audit;

-----------
SELECT * FROM Student;
DROP TRIGGER t4;

CREATE TRIGGER t4
ON Student
instead of delete
AS
BEGIN
    DECLARE @UserName NVARCHAR(100), @Date DATETIME, @Id INT, @Note NVARCHAR(500)

    SET @UserName = SUSER_SNAME()
    SET @Date = GETDATE()
    SET @Note = @UserName



    INSERT INTO Student_Audit (ServerUserName, NDate, Note)
    SELECT @UserName, @Date, @UserName + ' tried to delete Row with Key ' + CAST(St_Id AS NVARCHAR(20)) FROM deleted
END;

DELETE FROM Student WHERE St_Id = 1;
SELECT * FROM Student_Audit;
