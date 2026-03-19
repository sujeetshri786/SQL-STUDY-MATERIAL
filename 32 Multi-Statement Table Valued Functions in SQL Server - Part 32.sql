USE MAHADEV

--Multi-Statement Table Valued Functions in SQL Server - Part 32

--We have discussed about scalar functions in Part 29 and Inline Table Valued functions in Part 30. 
--In this video session, we will discuss about Multi-Statement Table Valued functions.
--Multi statement table valued functions are very similar to Inline Table valued functions, 
--with a few differences. Let's look at an example, and then note the differences. 

--Employees Table:

CREATE TABLE tblEmployees
(
Id INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
Name NVARCHAR(50),
DateOfBirth DATETIME,
Gender NVARCHAR(50),
DepartmentId INT
);

INSERT INTO tblEmployees VALUES
('Sam', '1980-12-30', 'Male', 1),
('Pam', '1982-09-01 12:02:36.260', 'Female', 2),
('John', '1985-08-22 12:03:30.370', 'Male', 1),
('Sara', '1979-11-29 12:59:30.670', 'Female', 3),
('Todd', '1978-11-29 12:59:30.670', 'Male', 1)

Select * from tblEmployees

drop table tblEmployees

 
--Let's write an Inline and multi-statement Table Valued functions that can return the output shown below.
 

--Inline Table Valued function(ILTVF):

Create Function fn_ILTVF_GetEmployees()
Returns Table
as
Return (Select Id, Name, Cast(DateOfBirth as Date) as DOB
       From tblEmployees)

Select * from dbo.fn_ILTVF_GetEmployees()

--Multi-statement Table Valued function(MSTVF):

Create Function fn_MSTVF_GetEmployees()
Returns @Table Table (Id int, Name nvarchar(20), DOB Date)
as
Begin
Insert into @Table
Select Id, Name, Cast(DateOfBirth as Date)
From tblEmployees
Return
End

Select * from dbo.fn_MSTVF_GetEmployees()

--Calling the Inline Table Valued Function:

Select * from fn_ILTVF_GetEmployees()

Drop function fn_ILTVF_GetEmployees

--Calling the Multi-statement Table Valued Function:

Select * from fn_MSTVF_GetEmployees()

Drop function fn_MSTVF_GetEmployees

--Now let's understand the differences between Inline Table Valued functions and Multi-statement Table Valued functions

--1. In an Inline Table Valued function, the RETURNS clause cannot contain the structure of the table, 
--the function returns. Where as, with the multi-statement table valued function, we specify the structure of the table that gets returned

--2. Inline Table Valued function cannot have BEGIN and END block, where as the multi-statement function can have.

--3. Inline Table valued functions are better for performance, than multi-statement table valued functions. 
--If the given task, can be achieved using an inline table valued function, always prefer to use them, over multi-statement table valued functions.

--4. It's possible to update the underlying table, using an inline table valued function, but not possible using multi-statement table valued function.

--Updating the underlying table using inline table valued function: 

--This query will change Sam to Sam1, in the underlying table tblEmployees. When you try do the same thing with the multi-statement table valued function, 
--you will get an error stating 'Object 'fn_MSTVF_GetEmployees' cannot be modified.'

Select * from fn_ILTVF_GetEmployees()

Update fn_ILTVF_GetEmployees() set Name='Sam1' Where Id = 1

Select * from fn_MSTVF_GetEmployees()

Update fn_MSTVF_GetEmployees() set Name='Sam' Where Id = 1

Error : 

Object 'fn_MSTVF_GetEmployees' cannot be modified.

--Reason for improved performance of an inline table valued function:

--Internally, SQL Server treats an inline table valued function much like it would a view and treats a multi-statement table valued function 
--similar to how it would a stored procedure.

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

is there any difference between procedure and view?performance wise which is best?


In addition to this, We can pass parameters to Procedure but we can not pass parameters to views


Use stored procedure over function for better Cache Plan.


calling view with where condition is same as calling procedure with parameters


Replied by Chiranjeet Ghosh : There is a huge difference between procedure and view
You can perform DML operations in procedures but the same thinf is noy possible with views


can i call stored procedure in to the function block


NO you can't


It would be great if you can help share these free resources


