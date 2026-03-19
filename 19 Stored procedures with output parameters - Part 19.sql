USE MAHADEV

--Stored procedures with output parameters - Part 19

--In this video, we will learn about, creating stored procedures with output parameters. Please watch Part 18 of this video series, before watching this video.

create table tblEmployee 
(
	Id int,
	Name varchar(50),
	Gender nvarchar(50),
	DepartmentId smallint
)

insert into tblEmployee
(
	Id,Name,Gender,DepartmentId)
values
	(1,'sam','male',1),
	(2,'Ram','male',1),
	(3,'sara','female',3),
	(4,'todd','male',2),
	(5,'john','male',3), 
	(6,'sara','female',2),
	(7,'james','male',1),
	(8,'Rob','male',2),
	(9,'steve','male',1),
	(10,'pam','female',2)

Select * from tblEmployee

drop table tblEmployee

--To create an SP with output parameter, we use the keywords OUT or OUTPUT. @EmployeeCount is an OUTPUT parameter. Notice, it is specified with OUTPUT keyword. 

Create Procedure spGetEmployeeCountByGender
@Gender nvarchar(20),
@EmployeeCount int Output
as
Begin
Select @EmployeeCount = COUNT(Id) from tblEmployee where Gender = @Gender
End

Alter Procedure spGetEmployeeCountByGender
@Gender nvarchar(20),
@EmployeeCount int Output
as
Begin
Select @EmployeeCount = COUNT(ID) from tblEmployee where Gender = @Gender
End

Drop proc spGetEmployeeCountByGender

--To execute this stored procedure with OUTPUT parameter

--1. First initialise a variable of the same datatype as that of the output parameter. We have declared @EmployeeTotal integer variable. 
--2. Then pass the @EmployeeTotal variable to the SP. You have to specify the OUTPUT keyword. If you don't specify the OUTPUT keyword, the variable will be NULL. 
--3. Execute

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender 'Female', @EmployeeTotal output
Print @EmployeeTotal
GO

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender 'male', @EmployeeTotal output
Print @EmployeeTotal
GO

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender 'male', @EmployeeTotal
Print @EmployeeTotal
GO

--If you don't specify the OUTPUT keyword, when executing the stored procedure, the @EmployeeTotal variable will be NULL. 
--Here, we have not specified OUTPUT keyword. When you execute, you will see '@EmployeeTotal is null' printed.

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender 'Female', @EmployeeTotal
if(@EmployeeTotal is null)
Print '@EmployeeTotal is null'
else
Print '@EmployeeTotal is not null'
GO

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender 'Female', @EmployeeTotal out
if(@EmployeeTotal is null)
Print '@EmployeeTotal is null'
else
Print '@EmployeeTotal is not null'
GO

--You can pass parameters in any order, when you use the parameter names. Here, we are first passing the OUTPUT parameter and then the input @Gender parameter.

Declare @EmployeeTotal int
Execute spGetEmployeeCountByGender @EmployeeCount = @EmployeeTotal OUT, @Gender = 'Male'
Print @EmployeeTotal

--The following system stored procedures, are extremely useful when working procedures.

--sp_help SP_Name : View the information about the stored procedure, like parameter names, their datatypes etc. 
--sp_help can be used with any database object, like tables, views, SP's, triggers etc. Alternatively, you can also press ALT+F1, when the name of the object is highlighted. 

sp_help spGetEmployeeCountByGender

sp_help tblEmployee

tblEmployee--Alt+F1

sp_helptext SP_Name : View the Text of the stored procedure

sp_helptext spGetEmployeeCountByGender


--sp_depends SP_Name : View the dependencies of the stored procedure. This system SP is very useful, 
--especially if you want to check, if there are any stored procedures that are referencing a table that you are abput to drop. 
--sp_depends can also be used with other database objects like table etc.

sp_depends spGetEmployeeCountByGender
go
sp_depends tblEmployee
go

--Note: All parameter and variable names in SQL server, need to have the @symbol.

Select * from sys.tables
Select * from sys.schemas
Select * from sys.columns

SELECT s.name as schema_name, t.name as table_name, c.* FROM sys.columns AS c
INNER JOIN sys.tables AS t ON t.object_id = c.object_id
INNER JOIN sys.schemas AS s ON s.schema_id = t.schema_id
WHERE t.name = 'tblEmployee' AND s.name = 'dbo';

SELECT * from sys.databases


