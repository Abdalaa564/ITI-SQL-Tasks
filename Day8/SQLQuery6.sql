alter proc newDept @dname nvarchar(20) output ,@id int output
as
insert into Department (Dept_Name,Dept_Manager) values (@dname,@id)
select @id=@@IDENTITY
select @dname= Dept_Location from Department where Dept_Id=@id

declare @x int =1,@name nvarchar(20)='newloc'
execute newDept @name output ,@x output 
select @x ,@name


insert into ss
exec getst

select * from ss

go

create proc getalldata @col nvarchar(20),@table nvarchar(20)
with encryption 
as
execute ('select   '+ @col+'    from   '+ @table)

----batch--
---script-- 
--transaction--
create table parent ( pid int primary key)
create table child ( cid int foreign key references parent(pid)
)
insert into parent values(1),(2),(3),(4)

insert into child values (1)

insert into child values (2)

insert into child values (5)
select * from child 


begin try 
begin transaction
insert into child values (3)

insert into child values (4)

insert into child values (5)

commit
end try
begin catch 
  begin transaction
  select 'error'
   rollback
end catch




delete from child
begin transaction 

insert into child values (3)

insert into child values (4)

insert into child values (5)
commit


begin transaction 

insert into child values (3)

insert into child values (4)

insert into child values (5)
rollback
go
alter trigger hr.t1 
on hr.student
after delete  
as
select 'data deleted succ'
select * from deleted
select * from inserted  


delete from hr.Student where st_id=600

alter trigger hr.t2 
on hr.student
after update  
as
select  concat (' table st update at ' , getdate() )
select * from deleted 
--select * from inserted  


update hr.Student
set St_Age-=1
where st_id=4


alter trigger t5 
on student
instead of  insert  
as
select 'no insert'

insert into student (st_id) values (1000)

alter table student disable trigger t5

alter table student enable trigger t5

create trigger tcourse
on course
after update
as
if update(crs_name)
select 'course name updated '


update Course
set Crs_Duration=100
where Crs_Id=160


alter trigger hr.ts
on  hr.st11
after delete 
as
select ' no delete '

delete from hr.st11

create trigger tc1
on course 
instead of insert
as
declare @cname nvarchar(20)
select @cname = i.crs_name from inserted i
if @cname='a'
select 'invalid data'
else
insert into course
select * from inserted

insert into course (crs_id,crs_name) values (5000,'aaa')

alter trigger tcoursed
on course
for delete
as
if format(getdate(),'ddddd')='monday'
begin
begin transaction 
rollback

end


delete from course where crs_id=9000

create trigger tc
on course
after update 
as
if update(crs_name)
begin
declare @old nvarchar(50),@new nvarchar(50)
select @old=crs_name from deleted 
select @new=crs_name from inserted
insert into audit 
values (suser_name(),getdate(),@old,@new)
end

