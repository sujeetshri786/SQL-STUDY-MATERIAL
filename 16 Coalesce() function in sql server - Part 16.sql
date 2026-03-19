USE MAHADEV

--Coalesce() function in sql server - Part 16

--According to the MSDN Books online COALESCE() returns the first Non NULL value. Let's understand this with an example.

--Consider the Employees Table below. Not all employees have their First, Midde and Last Names filled. 
--Some of the employees has First name missing, some of them have Middle Name missing and some of them last name.

Create table Employees
(
     ID int primary key,
     FirstName nvarchar(50),
     MiddleName nvarchar(50),
	 LastName nvarchar(50)
)
Go

Insert into Employees values (1, 'Samm', NULL, NULL)
Insert into Employees values (2, NULL, 'Todd', 'Tanzan')
Insert into Employees values (3, NULL, NULL, 'Sara')
Insert into Employees values (4, 'Ben', 'Parker', NULL)
Insert into Employees values (5, 'James', 'Nick', 'Nancy')
Go

Select * from Employees

drop table Employees

delete from Employees

Truncate table Employees

--Now, let's write a query that returns the Name of the Employee. If an employee, has all the columns filled - First, Middle and Last Names, then we only want the first name.

--If the FirstName is NULL, and if Middle and Last Names are filled then, we only want the middle name. 
--For example, Employee row with Id = 1, has the FirstName filled, so we want to retrieve his FirstName "Sam". 
--Employee row with Id = 2, has Middle and Last names filled, but the First name is missing. 
--Here, we want to retrieve his middle name "Todd". In short, The output of the query should be as shown below.
 

--We are passing FirstName, MiddleName and LastName columns as parameters to the COALESCE() function. 

--The COALESCE() function returns the first non null value from the 3 columns.

SELECT Id, COALESCE(FirstName, MiddleName, LastName) AS Name
FROM Employees
