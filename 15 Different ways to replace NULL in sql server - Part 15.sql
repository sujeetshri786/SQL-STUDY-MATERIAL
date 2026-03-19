USE MAHADEV

--Different ways to replace NULL in sql server - Part 15

--In this video session, we will learn about different ways to replace NULL values in SQL Server. Please watch Part 14, before continuing.

--Consider the Employees table below. 

Create table tblEmployee
(
     EmployeeID int primary key,
     Name nvarchar(50),
     ManagerID int,
)
Go

Insert into tblEmployee values (1, 'Mike', 3)
Insert into tblEmployee values (2, 'Rob', 1)
Insert into tblEmployee values (3, 'Todd', NULL)
Insert into tblEmployee values (4, 'Ben', 1)
Insert into tblEmployee values (5, 'Sam', 1)
Go

Select * from tblEmployee

drop table tblEmployee

delete from tblEmployee

Truncate table tblEmployee

--In Part 14, we have learnt writing a LEFT OUTER SELF JOIN query, which produced the following output.
 


--In the output, MANAGER column, for Todd's rows is NULL. I want to replace the NULL value, with 'No Manager'

--Replacing NULL value using ISNULL() function: We are passing 2 parameters to IsNULL() function. If M.Name returns NULL, then 'No Manager' 
--string is used as the replacement value.

SELECT E.Name as Employee, ISNULL(M.Name,'No Manager') as Manager
FROM tblEmployee E
LEFT JOIN tblEmployee M
ON E.ManagerID = M.EmployeeID

--Replacing NULL value using CASE Statement:

--Syntax : CASE WHEN Expression THEN '' ELSE '' END

SELECT E.Name as Employee, CASE WHEN M.Name IS NULL THEN 'No Manager' 
ELSE M.Name END as Manager
FROM tblEmployee E
LEFT JOIN tblEmployee M
ON E.ManagerID = M.EmployeeID

--Replacing NULL value using COALESCE() function: COALESCE() function, returns the first NON NULL value.

SELECT E.Name as Employee, COALESCE(M.Name, 'No Manager') as Manager
FROM tblEmployee E
LEFT JOIN tblEmployee M
ON E.ManagerID = M.EmployeeID

--We will discuss about COALESCE() function in detail, in the next session


Select ISNULL(NULL, 'No Manager')
Select ISNULL(NULL, 'No Manager') as Managaer
Select ISNULL('Sujeet', 'No Manager') as Managaer
Select Coalesce('Sujeet', 'No Manager') as Managaer