alter proc stuedt  @sid int =5
as 
select *  from student where st_id = @sid


 exec   stuedt 

 alter  proc instStud   @id int ,@fname varchar(20) 

 as
 if not exists (select st_id from Student where St_Id = @id)
 insert into student (St_Id,St_Fname) values (@id ,@fname)
 else 
 select 'Duplicate Key'

 inststud 101,'ali'


 alter proc SumData (@x int , @y int=8)
 as
 select @x + @y

 SumData  3

 
 create proc DiffData (@x int , @y int=8)
 as
 select @x - @y

 DiffData 10

  DiffData 10  , 3


  DiffData  @y=10 , @x=5


 select * from new_student

  insert into new_student
   exec   stuedt


   create proc Getdata  @id int 
   as
   declare @age int 
   select @age= st_age from Student where st_id =@id
   return @age 

   declare @x int 
   exec @x  =  Getdata 8
   select @x 


    alter proc Getdata  @id int 
   as
   declare @fname varchar(20) 
   select @fname= st_fname from Student where st_id =@id
   return @fname 

   declare @x nvarchar(20) 
   exec @x  =  Getdata 8
   select @x 
   --- return ---> int --- o/p value for execution 

   /*
   I/P param
   O/P param 
   I/O param
   */

   alter proc Getdata  @id int output ,@fname varchar(20) output
   as
    
   select @fname= st_fname, @id =St_Age  from Student where st_id =@id


    declare @x nvarchar(20) ,@y int=8
   exec  Getdata @y output  ,  @x output 
   select @x  FName ,@y  Age
    

	create proc getAllData ( @col varchar(50), @table varchar(20)) with encryption
	as 
	exec ('select ' + @col + '   from   ' + @table )


	sp_helptext 'getAllData'

	getAllData  '*','instructor'

	------------------------------------------------------------
	create trigger t1 
	on student
	after insert  
	as 
	 select '  Inserted succ'

	  insert into student (St_Id,St_Fname) values (200 ,'ahmed')

	  create trigger t2 
	  on student 
	  instead of delete 
	  as 
	   select ' Not Access'

alter table student  disable trigger t2
alter table student  enable trigger t2


	 
	 delete from student where st_id=100

	 select *  from student where st_id = 100



	   create trigger iti. t3 
	   on iti.new_student
	   for update 
	   as 
	   select ' you have updated  you data'

	   update iti.new_student 
	   set st_fname = 'ali'
	   where st_id =5

	   alter trigger  iti.t33 
	   on iti.new_student
	   for delete 
	   as 
	   select ' deleted succ by ' + SUSER_NAME ()  

	   delete from iti.new_student where st_id=5


	   alter trigger iti. t3 
	   on iti.new_student
	   for update 
	   as
	   if update (st_fname)
	   select ' you have updated  student first name data'

	   update iti.new_student 
	   set st_fname = 'ali'
	   where st_id =5

	     update iti.new_student 
	   set st_lname = 'ali'
	   where st_id =5


	   alter trigger iti. t3 
	   on iti.new_student
	   for update 
	   as 
	   declare @old int ,@new int
	   select @new=st_age  from inserted 
	   select  @old=st_age from deleted
	   insert into staudit values (@old ,@new, suser_name(),getdate())

	   select * from iti.new_student 
	   where st_id =8

	   update iti.new_student 
	   set st_age = 100
	   where st_id =8

	   create table staudit
	       (
		   oldAge int ,
		   newAge int ,
		   _user varchar (100) ,
		   _date  date  )
		   

		   select * from staudit

		   alter trigger t10 
		   on topic 
		   instead of insert 
		   as 
		   if format(getdate(),'dddd') = 'wednesday'
		   select 'no insert '
		   else 
		   insert into topic 
		   select * from inserted 


		   alter trigger t10 
		   on topic 
		   after insert 
		   as 
		   if format(getdate(),'dddd') = 'friday'
		   begin
		   select 'no insert '
		   rollback
		   end
		   
insert into topic values (101, 'c++')
select * from topic 

