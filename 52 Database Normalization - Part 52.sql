USE MAHADEV

--Database Normalization - Part 52

--What are the goals of database normalization?
--or
--Why do we normalize databases?
--or 
--What is database normalization?

--Database normalization is the process of organizing data to minimize data redundancy (data duplication), which in turn ensures data consistency.

--Let's understand with an example, how redundant data can cause data inconsistency. Consider Employees table below. 
--For every employee with in the same department, we are repeating, all the 3 columns (DeptName, DeptHead and DeptLocation). 
--Let's say for example, if there 50 thousand employees in the IT department, we would have unnecessarily repeated all the 3 department columns 
--(DeptName, DeptHead and DeptLocation) data 50 thousand times. The obvious problem with redundant data is the disk space wastage.

Create table Employee
(
	EmployeeName Varchar(50),
	Gender Varchar(10),
	Salary int,
	DeptName Varchar(50),
	DeptHead Varchar(50),
	DeptLocation Varchar(50)
)

Insert into Employee
Values
('Sam','Male',4500,'IT','John','London'),
('Pam','Female',2300,'HR','Mike','Sydney'),
('Simon','Male',1345,'IT','John','London'),
('Mary','Female',2567,'HR','Mike','Sydney'),
('Todd','Male',6890,'IT','John','London')

Select * from Employee

drop table Employee

--Another common problem, is that data can become inconsistent. For example, let's say, JOHN has resigned, 
--and we have a new department head (STEVE) for IT department. At present, there are 3 IT department rows in the table, 
--and we need to update all of them. Let's assume I updated only one row and forgot to update the other 2 rows, then obviously, the data becomes inconsistent.

Create table tblEmployee
(
	EmployeeName Varchar(50),
	Gender Varchar(10),
	Salary int,
	DeptName Varchar(50),
	DeptHead Varchar(50),
	DeptLocation Varchar(50)
)

Insert into tblEmployee
Values
('Sam','Male',4500,'IT','John','London'),
('Pam','Female',2300,'HR','Mike','Sydney'),
('Simon','Male',1345,'IT','Steve','London'),
('Mary','Female',2567,'HR','Mike','Sydney'),
('Todd','Male',6890,'IT','John','London')

Select * from tblEmployee

drop table tblEmployee


--Another problem, DML queries (Insert, update and delete), could become slow, as there could many records and columns to process.

--So, to reduce the data redundancy, we can divide this large badly organised table into two (Employees and Departments), 
--as shown below. Now, we have reduced redundant department data. So, if we have to update department head name, we only have one row to update, 
--even if there are 10 million employees in that department.

Create table tblDepartment
(
	DpID int,
	DeptName Varchar(50),
	DeptHead Varchar(50),
	DeptLocation Varchar(50)
)

Insert into tblDepartment
Values
(1,'IT','John','London'),
(2,'HR','Mike','Sydney')

Select * from tblDepartment

drop table tblDepartment


Create table tblEmployeeByDpID
(
	EmployeeID int,
	EmployeeName Varchar(50),
	Gender Varchar(10),
	Salary int,
	DpID int,
)

Insert into tblEmployeeByDpID
Values
(1,'Sam','Male',4500,1),
(2,'Pam','Female',2300,2),
(3,'Simon','Male',1345,1),
(4,'Mary','Female',2567,2),
(5,'Todd','Male',6890,1)

Select * from tblEmployeeByDpID

drop table tblEmployeeByDpID

--Normalized Departments Table

--Normalized Employees Table

--Database normalization is a step by step process. There are 6 normal forms, First Normal form (1NF) thru Sixth Normal Form (6NF). 
--Most databases are in third normal form (3NF). There are certain rules, that each normal form should follow.

--Now, let's explore the first normal form (1NF). A table is said to be in 1NF, if

--1. The data in each column should be atomic. No multiple values, sepearated by comma.
--2. The table does not contain any repeating column groups
--3. Identify each record uniquely using primary key.

--In the table below, data in Employee column is not atomic. It contains multiple employees seperated by comma. 
--From the data you can see that in the IT department, we have 3 employees - Sam, Mike, Shan. Now, let's say I want to change just, SHAN name. 
--It is not possible, we have to update the entire cell. Similary it is not possible to select or delete just one employee, as the data in the cell is not atomic.

Create table Department
(
	DeptName Varchar(50),
	Employee Varchar(50)
)

Insert into Department
Values
('IT','Sam,Mike,Shan'),
('HR','Pam')

Select * from Department

drop table Department


--The 2nd rule of the first normal form is that, the table should not contain any repeating column groups. 
--Consider the Employee table below. We have repeated the Employee column, from Employee1 to Employee3. 
--The problem with this design is that, if a department is going to have more than 3 employees, 
--then we have to change the table structure to add Employee4 column. Employee2 and Employee3 columns in the HR department are NULL, 
--as there is only employee in this department. The disk space is simply wasted.

Create table EmployeeByDepartment
(
	DeptName Varchar(50),
	Employee1 Varchar(50),
	Employee2 Varchar(50),
	Employee3 Varchar(50)
)

Insert into EmployeeByDepartment
Values
('IT','Sam','Mike','Shan'),
('HR','Pam',NULL ,NULL)

Select * from EmployeeByDepartment

drop table EmployeeByDepartment

--To eliminate the repeating column groups, we are dividing the table into 2. The repeating Employee columns are moved into a seperate table, 
--with a foreign key pointing to the primary key of the other table. We also, introduced primary key to uniquely identify each record.

Create table tblDepartment1
(
	DpID int,
	DeptName Varchar(50)
)

Insert into tblDepartment1
Values
(1,'IT'),
(2,'HR')

Select * from tblDepartment1

drop table tblDepartment1


Create table tblEmployee1
(
	DpID int,
	DeptName Varchar(50)
)

Insert into tblEmployee1
Values
(1,'Sam'),
(2,'Mike'),
(3,'Shan'),
(4,'Pam')

Select * from tblEmployee1

drop table tblEmployee1


Select * from [dbo].[Department]
Select * from [dbo].[Employee]
Select * from [dbo].[EmployeeByDepartment]
Select * from [dbo].[tblDepartment]
Select * from [dbo].[tblDepartment1]
Select * from [dbo].[tblEmployee]
Select * from [dbo].[tblEmployee1]
Select * from [dbo].[tblEmployeeByDpID]

drop table [dbo].[Department]
drop table [dbo].[Employee]
drop table [dbo].[EmployeeByDepartment]
drop table [dbo].[tblDepartment]
drop table [dbo].[tblDepartment1]
drop table [dbo].[tblEmployee]
drop table [dbo].[tblEmployee1]
drop table [dbo].[tblEmployeeByDpID]

