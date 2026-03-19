USE MAHADEV

--Scalar User Defined Functions in sql server - Part 30

--From Parts 22 to 29, we have learnt how to use many of the built-in system functions that are available in SQL Server. 
--In this session, we will turn our attention, to creating user defined functions. In short UDF.

--We will cover

--1. User Defined Functions in sql server
--2. Types of User Defined Functions
--3. Creating a Scalar User Defined Function
--4. Calling a Scalar User Defined Function
--5. Places where we can use Scalar User Defined Function
--6. Altering and Dropping a User Defined Function


--In SQL Server there are 3 types of User Defined functions

--1. Scalar functions
--2. Inline table-valued functions
--3. Multistatement table-valued functions

--Scalar functions may or may not have parameters, but always return a single (scalar) value. 
--The returned value can be of any data type, except text, ntext, image, cursor, and timestamp.

--Scaler inbuilt function ---- 
select square(3)
SELECT GETDATE()

--To create a function, we use the following syntax:

CREATE FUNCTION Function_Name(@Parameter1 DataType, @Parameter2 DataType,..@Parametern Datatype)
RETURNS Return_Datatype
AS
BEGIN
    Function Body
    Return Return_Datatype
END

--Let us now create a function which calculates and returns the age of a person. To compute the age we require, date of birth. So, 
--let's pass date of birth as a parameter. So, AGE() function returns an integer and accepts date parameter.

CREATE FUNCTION Age(@DOB Date)  
RETURNS INT  
AS  
BEGIN  
 DECLARE @Age INT  
 SET @Age = DATEDIFF(YEAR, @DOB, GETDATE()) - 
			CASE 
				WHEN (MONTH(@DOB) > MONTH(GETDATE())) OR 
				(MONTH(@DOB) = MONTH(GETDATE()) AND 
				DAY(@DOB) > DAY(GETDATE())) 
				THEN 1 
			ELSE 0 END  
 RETURN @Age  
END

SP_HELPTEXT Age

Drop function Age

SELECT DBO.AGE ('08/10/1989')

SELECT MAHADEV.DBO.AGE ('08/12/1994')

DECLARE @DOB DATE 
DECLARE @Age INT  
SET @DOB = '11/15/2023'
 SET @Age = DATEDIFF(YEAR, @DOB, GETDATE()) - 
			CASE 
				WHEN (MONTH(@DOB) > MONTH(GETDATE())) OR 
				(MONTH(@DOB) = MONTH(GETDATE()) AND 
				DAY(@DOB) > DAY(GETDATE())) 
				THEN 1 
			ELSE 0 
END  
SELECT @AGE

Select DATEDIFF(YEAR, '11/15/2023','09/17/2024')
Select DATEDIFF(MONTH, '11/15/2023','09/17/2024')
Select DATEDIFF(DAY, '11/15/2023','09/17/2024')
SELECT DAY('11/15/2023')
SELECT DAY('09/17/2024')
SELECT MONTH('11/15/2023')
SELECT MONTH('09/17/2024')
--11/08/2011  -------------  09/17/2024
Select DATEDIFF(MONTH, '11/30/2005','01/31/2006') -- returns 2
Select DATEDIFF(DAY, '11/30/2005','01/31/2006') -- returns 62

--When calling a scalar user-defined function, you must supply a two-part name, OwnerName.FunctionName. dbo stands for database owner.

Select dbo.Age('10/08/1982')

--You can also invoke it using the complete 3 part name, DatabaseName.OwnerName.FunctionName.

Select SampleDB.dbo.Age('10/08/1982')

--Consider the Employees table below.
 
 CREATE TABLE [tblEmployees]
(
ID INT PRIMARY KEY,
NAME VARCHAR(50),
DATEOFBIRTH [datetime]
)

INSERT INTO tblEmployees VALUES
(1, 'Sam', '1980-12-30 00:00:00.000'),
(2, 'Pam', '1982-09-01 12:02:36.260'),
(3, 'John', '1985-08-22 12:03:30.370'),
(4, 'Sara', '1979-11-29 12:59:30.670')

output:

ID	NAME	DATEOFBIRTH
1	Sam		1980-12-30 00:00:00.000
2	Pam		1982-09-01 12:02:36.260
3	John	1985-08-22 12:03:30.370
4	Sara	1979-11-29 12:59:30.670

SELECT * FROM tblEmployees

DROP TABLE tblEmployees

--Scalar user defined functions can be used in the Select clause as shown below.

Select Name, DateOfBirth, dbo.Age(DateOfBirth) as Age from tblEmployees
 

--Scalar user defined functions can be used in the Where clause, as shown below.

Select Name, DateOfBirth, dbo.Age(DateOfBirth) as Age 
from tblEmployees
Where dbo.Age(DateOfBirth) > 40
 


--A stored procedure also can accept DateOfBirth and return Age, but you cannot use stored procedures in a select or where clause. 
--This is just one difference between a function and a stored procedure. There are several other differences, which we will talk about in a later session.

CREATE PROC spCalculateAge
@DOB Date 
AS  
BEGIN  
 DECLARE @Age INT  
 SET @Age = DATEDIFF(YEAR, @DOB, GETDATE()) - 
			CASE 
				WHEN (MONTH(@DOB) > MONTH(GETDATE())) OR 
				(MONTH(@DOB) = MONTH(GETDATE()) AND 
				DAY(@DOB) > DAY(GETDATE())) 
				THEN 1 
			ELSE 0 END  
Select @Age  
END

exec spCalculateAge '1965-01-01'

Drop proc spCalculateAge

Select Name, DateOfBirth, dbo.spCalculateAge(DateOfBirth) as Age 
from tblEmployees

--To alter a function we use ALTER FUNCTION FuncationName statement and to delete it, we use DROP FUNCTION FuncationName.

ALTER FUNCTION FuncationName

DROP FUNCTION FuncationNam

--To view the text of the function use sp_helptext FunctionName

sp_helptext FunctionName

sp_helptext Age

select * from student where stu_dept = 'eee' and stu_mark = 47


declare @sql nvarchar(100)
declare @prems nvarchar(100)
set @sql = 'select * from student where stu_mark=@stu_mark and stu_dept = @stu_dept'
set @prems = '@stu_mark nvarchar(10),@stu_dept nvarchar(10)'

Execute sp_executesql @sql,@prems,@stu_mark='45',@stu_dept= 'cse


