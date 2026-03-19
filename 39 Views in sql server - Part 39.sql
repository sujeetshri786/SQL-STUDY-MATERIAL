use mahadev

--Views in sql server - Part 39

--What is a View?

--A view is nothing more than a saved SQL query. A view can also be considered as a virtual table.

--Let's understand views with an example. We will base all our examples on tblEmployee and tblDepartment tables. 

--SQL Script to create tblEmployee table:

CREATE TABLE tblEmployee
(
  Id int Primary Key,
  Name nvarchar(30),
  Salary int,
  Gender nvarchar(10),
  DepartmentId int
)

--SQL Script to create tblDepartment table: 

CREATE TABLE tblDepartment
(
 DeptId int Primary Key,
 DeptName nvarchar(20)
)

--Insert data into tblDepartment table

Insert into tblDepartment values (1,'IT')
Insert into tblDepartment values (2,'Payroll')
Insert into tblDepartment values (3,'HR')
Insert into tblDepartment values (4,'Admin')

--Insert data into tblEmployee table

Insert into tblEmployee values (1,'John', 5000, 'Male', 3)
Insert into tblEmployee values (2,'Mike', 3400, 'Male', 2)
Insert into tblEmployee values (3,'Pam', 6000, 'Female', 1)
Insert into tblEmployee values (4,'Todd', 4800, 'Male', 4)
Insert into tblEmployee values (5,'Sara', 3200, 'Female', 1)
Insert into tblEmployee values (6,'Ben', 4800, 'Male', 3)

--At this point Employees and Departments table should look like this.

--Employees Table:

Select * from tblEmployee

Id	Name	Salary	Gender	DepartmentId
1	John	5000	Male	3
2	Mike	3400	Male	2
3	Pam		6000	Female	1
4	Todd	4800	Male	4
5	Sara	3200	Female	1
6	Ben		4800	Male	3

--Departments Table:

Select * from tblDepartment

DeptId	DeptName
1		IT
2		Payroll
3		HR
4		Admin

--Now, let's write a Query which returns the output as shown below:

--To get the expected output, we need to join tblEmployees table with tblDepartments table. If you are new to joins, please click here to view the video on Joins in SQL Server. 

Select Id, Name, Salary, Gender, DeptName
from tblEmployee
join tblDepartment
on tblEmployee.DepartmentId = tblDepartment.DeptId

--output : 

Id	Name	Salary	Gender	DeptName
1	John	5000	Male	HR
2	Mike	3400	Male	Payroll
3	Pam		6000	Female	IT
4	Todd	4800	Male	Admin
5	Sara	3200	Female	IT
6	Ben		4800	Male	HR

--Now let's create a view, using the JOINS query, we have just written. 

Create View vWEmployeesByDepartment
as
Select Id, Name, Salary, Gender, DeptName
from tblEmployee
join tblDepartment
on tblEmployee.DepartmentId = tblDepartment.DeptId


--To select data from the view, SELECT statement can be used the way, we use it with a table.

SELECT * from vWEmployeesByDepartment

sp_helptext vWEmployeesByDepartment

--When this query is executed, the database engine actually retrieves the data from the underlying base tables, tblEmployees and tblDepartments. 
--View can be used as a mechanism to simlify the database schema for non IT user.
--The View itself, doesnot store any data by default. However, we can change this default behaviour, which we will talk about in a later session. 
--So, this is the reason, a view is considered, as just, a stored query or a virtual table.

--Advantages of using views:

--1. Views can be used to reduce the complexity of the database schema, for non IT users. The sample view, vWEmployeesByDepartment, 
--hides the complexity of joins. Non-IT users, finds it easy to query the view, rather than writing complex joins.

--2. Views can be used as a mechanism to implement row and column level security.

--Row Level Security:

--For example, I want an end user, to have access only to IT Department employees. If I grant him access to the underlying tblEmployees and tblDepartments tables, 
--he will be able to see, every department employees. To achieve this, I can create a view, which returns only IT Department employees, 
--and grant the user access to the view and not to the underlying table.

--View that returns only IT department employees:

Create View vWITDepartment_Employees
as
Select Id, Name, Salary, Gender, DeptName
from tblEmployee
join tblDepartment
on tblEmployee.DepartmentId = tblDepartment.DeptId
where tblDepartment.DeptName = 'IT'

SELECT * from vWITDepartment_Employees

sp_helptext vWITDepartment_Employees

--Column Level Security:

--Salary is confidential information and I want to prevent access to that column. To achieve this, we can create a view, 
--which excludes the Salary column, and then grant the end user access to this views, rather than the base tables.

--View that returns all columns except Salary column:

Create View vWEmployeesNonConfidentialData
as
Select Id, Name, Gender, DeptName
from tblEmployee
join tblDepartment
on tblEmployee.DepartmentId = tblDepartment.DeptId

SELECT * from vWEmployeesNonConfidentialData

sp_helptext vWEmployeesNonConfidentialData

--3. Views can be used to present only aggregated data and hide detailed data.

--View that returns summarized data, Total number of employees by Department.

Create View vWEmployeesCountByDepartment
as
Select DeptName, COUNT(Id) as TotalEmployees
from tblEmployee
join tblDepartment
on tblEmployee.DepartmentId = tblDepartment.DeptId
Group By DeptName

SELECT * from vWEmployeesCountByDepartment

sp_helptext vWEmployeesCountByDepartment

To look at view definition - sp_helptext vWName
To modify a view - ALTER VIEW statement 
To Drop a view - DROP VIEW vWName

DROP VIEW vWEmployeesCountByDepartment
DROP VIEW vWEmployeesNonConfidentialData
DROP VIEW vWITDepartment_Employees
DROP VIEW vWEmployeesByDepartment

Drop table tblEmployee
Drop table tblDepartment