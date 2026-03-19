USE MAHADEV


--Inline table valued functions - Part 31

--In Part 30 of this video series we have seen how to create and call 'scalar user defined functions'. 
--In this part of the video series, we will learn about 'Inline Table Valued Functions'.

--From Part 30, We learnt that, a scalar function, returns a single value. on the other hand, an Inline Table Valued function, return a table. 

--Syntax for creating an inline table valued function

CREATE FUNCTION Function_Name(@Param1 DataType, @Param2 DataType..., @ParamN DataType)
RETURNS TABLE
AS
RETURN (Select_Statement)


--Consider this Employees table shown below, which we will be using for our example.
 
--Below, please find the SQL Query for creating the tblEmployees table.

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

--Create a function that returns EMPLOYEES by GENDER.

CREATE FUNCTION fn_EmployeesByGender(@Gender nvarchar(10))
RETURNS TABLE
AS
RETURN (Select Id, Name, DateOfBirth, Gender, DepartmentId
    from tblEmployees
    where Gender = @Gender)

drop function fn_EmployeesByGender

--If you look at the way we implemented this function, it is very similar to SCALAR function, with the following differences

--1. We specify TABLE as the return type, instead of any scalar data type
--2. The function body is not enclosed between BEGIN and END block. Inline table valued function body, cannot have BEGIN and END block.
--3. The structure of the table that gets returned, is determined by the SELECT statement with in the function.

--Calling the user defined function

Select * from fn_EmployeesByGender('Male')

Output:

Id	Name		DateOfBirth					Gender			DepartmentId
1	Sam			1980-12-30 00:00:00.000		Male			1
3	John		1985-08-22 12:03:30.370		Male			1
5	Todd		1978-11-29 12:59:30.670		Male			1

Select * from fn_EmployeesByGender('Male') where name = 'sam'

Id	Name		DateOfBirth					Gender	DepartmentId
1	Sam			1980-12-30 00:00:00.000		Male	1

--As the inline user defined function, is returning a table, issue the select statement against the function, as if you are selecting the data from a TABLE.

--Where can we use Inline Table Valued functions

--1. Inline Table Valued functions can be used to achieve the functionality of parameterized views. We will talk about views, in a later session.
--2. The table returned by the table valued function, can also be used in joins with other tables.

--Consider the Departments Table

CREATE TABLE tblDepartment
(
Id INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
DepartmentName NVARCHAR(50),
Location NVARCHAR(50),
DepartmentHead NVARCHAR(50)
);

INSERT INTO tblDepartment VALUES 
('IT', 'London', 'Rick'),
('Payroll', 'Delhi', 'Ron'),
('HR', 'Newyork', 'Christie'),
('Other Department', 'Sydney', 'Cyndrella')

Select * from tblDepartment

drop table tblDepartment

--Joining the Employees returned by the function, with the Departments table

Select Name, Gender, DepartmentName 
from fn_EmployeesByGender('Male') E
Join tblDepartment D on D.Id = E.DepartmentId

--Executing the above query should produce the following output
 
Name	Gender	DepartmentName
Sam		Male	IT
John	Male	IT
Todd	Male	IT

New to joins in sql server. Please check the videos below

Part 12 - Basic Joins
Part 13 - Advanced Joins
Part 14 - Self Joins

--can we update this function when we joining multiple tables and if yes will that result will give correct output


