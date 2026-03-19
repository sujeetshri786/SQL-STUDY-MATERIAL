use mahadev
--sql server window function example
--window function sql server example
--sql server rows range clause
--sql server rows between 1 preceding and 1 following

--In this video we will discuss window functions in SQL Server

--In SQL Server we have different categories of window functions
--Aggregate functions - AVG, SUM, COUNT, MIN, MAX etc..
--Ranking functions - RANK, DENSE_RANK, ROW_NUMBER etc..
--Analytic functions - LEAD, LAG, FIRST_VALUE, LAST_VALUE etc...

--OVER Clause defines the partitioning and ordering of a rows (i.e a window) for the above functions to operate on. Hence these functions are called window functions. The OVER clause accepts the following three arguments to define a window for these functions to operate on.
--ORDER BY : Defines the logical order of the rows
--PARTITION BY : Divides the query result set into partitions. The window function is applied to each partition separately.
--ROWSor RANGE clause : Further limits the rows within the partition by specifying start and end points within the partition.

--The default for ROWS or RANGE clause is
RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW

--Let us understand the use of ROWS or RANGE clause with an example. 

--Compute average salary and display it against every employee

--We might think the following query would do the job.


Create Table Employees
(
 Id int primary key,
 Name nvarchar(50),
 Gender nvarchar(10),
 Salary int
)
Go

Insert Into Employees Values (1, 'Mark', 'Male', 1000)
Insert Into Employees Values (2, 'John', 'Male', 2000)
Insert Into Employees Values (3, 'Pam', 'Female', 3000)
Insert Into Employees Values (4, 'Sara', 'Female', 4000)
Insert Into Employees Values (5, 'Todd', 'Male', 5000)
Insert Into Employees Values (6, 'Mary', 'Female', 6000)
Insert Into Employees Values (7, 'Ben', 'Male', 7000)
Insert Into Employees Values (8, 'Jodi', 'Female', 8000)
Insert Into Employees Values (9, 'Tom', 'Male', 9000)
Insert Into Employees Values (10, 'Ron', 'Male', 9500)
Go

select * from Employees
drop table Employees


SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary) AS Average
FROM Employees

SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary) AS Average,
	Count(Salary) OVER(ORDER BY Salary) AS [Count],
	Sum(Salary) OVER(ORDER BY Salary) AS [Sum]
FROM Employees


SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary rows between unbounded preceding and unbounded following) AS Average,
	Count(Salary) OVER(ORDER BY Salary rows between unbounded preceding and unbounded following) AS [Count],
	Sum(Salary) OVER(ORDER BY Salary rows between unbounded preceding and unbounded following) AS [Sum]
FROM Employees

SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(partition by gender ORDER BY Salary rows between unbounded preceding and unbounded following) AS Average,
	Count(Salary) OVER(partition by gender ORDER BY Salary rows between unbounded preceding and unbounded following) AS [Count],
	Sum(Salary) OVER(partition by gender ORDER BY Salary rows between unbounded preceding and unbounded following) AS [Sum]
FROM Employees

--As you can see from the result, the above query does not produce the overall salary average. It produces the average of the current row and the rows preceeding the current row. This is because, the default value of ROWS or RANGE clause (RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) is applied.

--To fix this, provide an explicit value for ROWS or RANGE clause as shown below. ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING tells the window function to operate on the set of rows starting from the first row in the partition to the last row in the partition.

SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Average
FROM Employees


SELECT Name, Gender, Salary, 
	AVG(Salary) OVER(ORDER BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Average
FROM Employees

SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary rows between 1 preceding and 1 following) AS Average,--1 or 2 or more row preceding and following
	Count(Salary) OVER(ORDER BY Salary rows between 1 preceding and 1 following) AS [Count],
	Sum(Salary) OVER(ORDER BY Salary rows between 1  preceding and 1 following) AS [Sum]
FROM Employees

--The same result can also be achieved by using RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING

--Well, what is the difference between ROWS and RANGE
--We will discuss this in a later video

--The following query can be used if you want to compute the average salary of 
--1. The current row
--2. One row PRECEDING the current row and 
--3. One row FOLLOWING the current row

SELECT Name, Gender, Salary, 
    AVG(Salary) OVER(ORDER BY Salary ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS Average
FROM Employees
