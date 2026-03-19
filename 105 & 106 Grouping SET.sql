

--Create Trigger Tr_DataBaseScopeTrigger
--ON Database
--FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
--AS 
--BEGIN
--	ROLLBACK
--	PRINT 'You cannot create, alteror drop a table'
--END

--Disable trigger Tr_DataBaseScopeTrigger on Database

--create table Employees
--(
--	ID int primary key,
--	Name nvarchar(50),
--	Gender nvarchar(10),
--	Salary int,
--	Country nvarchar(10)
--)
--GO
--insert into Employees Values (1,'Mark','Male',5000,'USA')
--insert into Employees Values (2,'John','Male',4500,'India')
--insert into Employees Values (3,'Pam','Female',5500,'USA')
--insert into Employees Values (4,'Sara','Female',4000,'India')
--insert into Employees Values (5,'Todd','Male',3500,'India')
--insert into Employees Values (6,'Mary','Female',5000,'UK')
--insert into Employees Values (7,'Ben','Male',6500,'UK')
--insert into Employees Values (8,'Elizabeth','Female',7000,'USA')
--insert into Employees Values (9,'Tum','Male',5500,'UK')
--insert into Employees Values (10,'Ron','Male',5000,'USA')
--GO

Select * from Employees
drop table Employees

Create database RSMT 
use RSMT

--------------------------------------------------
Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender

--------------------------------------------------
Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender

UNION All

Select Country, NULL, Sum(Salary) as TotalSalary
From Employees
Group by Country

UNION All

Select NULL, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Gender

UNION All

Select NULL, NULL, Sum(Salary) as TotalSalary
From Employees
--------------------------------------------------

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group BY 
	Grouping SETS
	(
		(Country, Gender),
		(Country),
		(Gender),
		()
	)
order by Grouping(Country),Grouping(Gender),Gender


---------------------------------------------------

Select Country,Sum(Salary) as TotalSalary
From Employees
Group by Country

UNION ALL

Select NULL,Sum(Salary) as TotalSalary
From Employees

--------------------------------------------------

Select Country,Sum(Salary) as TotalSalary
From Employees
Group by Grouping SETS
(
	(Country),
	()
)


Select Country,Sum(Salary) as TotalSalary
From Employees
Group by Country

--------------------------------------------------

Select Country,Sum(Salary) as TotalSalary
From Employees
Group by Rollup(Country)

Select Country,Sum(Salary) as TotalSalary
From Employees
Group by Country with Rollup

-------------------------------------------------

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by ROLLUP (Country, Gender)


Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender With ROLLUP

-------------------------------------------------

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender

UNION ALL

Select Country, NULL, Sum(Salary) as TotalSalary
From Employees
Group by Country

UNION ALL

Select NULL, NULL, Sum(Salary) as TotalSalary
From Employees

-----------------------------------------------
--CUBE

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by CUBE (Country, Gender)

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender WITH CUBE

----------

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by 
	Grouping SETS
		(
			(Country, Gender),
			(Country),
			(Gender),
			()
		)

------------

Select Country, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Country, Gender

UNION ALL

Select Country, NULL, Sum(Salary) as TotalSalary
From Employees
Group by Country

UNION ALL

Select NULL, Gender, Sum(Salary) as TotalSalary
From Employees
Group by Gender

UNION ALL

Select NULL, NULL, Sum(Salary) as TotalSalary
From Employees

----------------------------------------------------

Create Table Sales
(
	ID int primary key,
	Continent nvarchar(20),
	Country nvarchar(20),
	City nvarchar(20),
	SalesAmount int
)

insert into Sales values (1,'Asia','India','Banglore',1000)
insert into Sales values (2,'Asia','India','Chennai',2000)
insert into Sales values (3,'Asia','Japan','Tokyo',4000)
insert into Sales values (4,'Asia','Japan','Hiroshima',5000)
insert into Sales values (5,'Europe','United_Kingdom.','London',1000)
insert into Sales values (6,'Europe','United_Kingdom','Manchester',2000)
insert into Sales values (7,'Europe','United_Kingdom','Paris',4000)
insert into Sales values (8,'Europe','United_Kingdom','Cannes',5000)

Select * from Sales
--Drop table Sales

Select Continent, Country, City, Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Rollup(Continent, Country, City)

Select Continent, --Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Cube(Continent, Country, City)

----------------------------------------------------------------

Select Continent, Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Rollup(Continent)

Select Continent, Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Cube(Continent)

-----Grouping Function

Select Continent, Country, City, Sum(SalesAmount) as TotalSales,
	Grouping(Continent) as GP_Continent,
	Grouping(Country) as GP_Country,
	Grouping(City) as GP_City
From Sales
GROUP BY Rollup(Continent, Country, City)


Select
CASE When Grouping(Continent) = 1 Then 'ALL' ELSE ISNULL (Continent, 'UNKNOWN') End as Continent,
CASE When Grouping(Country) = 1 Then 'ALL' ELSE ISNULL (Country, 'UNKNOWN') End as Country,
CASE When Grouping(city) = 1 Then 'ALL' ELSE ISNULL (city, 'UNKNOWN') End as city,
Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Rollup(Continent, Country, City)

-----------------------------------------------------------------

Select
ISNULL(Continent,'ALL') as Continent,
ISNULL(Country,'ALL') as Country,
ISNULL(City,'ALL') as City,
Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Rollup(Continent, Country, City)

Select * from Sales
update Sales set city = 'Banglore' where Id = 1

------------------------------------------------------------------
Select
CASE When Grouping(Continent) = 1 Then 'ALL' ELSE ISNULL (Continent, 'UNKNOWN') End as Continent,
CASE When Grouping(Country) = 1 Then 'ALL' ELSE ISNULL (Country, 'UNKNOWN') End as Country,
CASE When Grouping(city) = 1 Then 'ALL' ELSE ISNULL (city, 'UNKNOWN') End as city,
Sum(SalesAmount) as TotalSales
From Sales
GROUP BY CUBE(Continent, Country, City)

------------------------------------------------------------------------
Select
CASE When Grouping(Continent) = 1 Then 'ALL' ELSE ISNULL (Continent, 'UNKNOWN') End as Continent,
CASE When Grouping(Country) = 1 Then 'ALL' ELSE ISNULL (Country, 'UNKNOWN') End as Country,
CASE When Grouping(city) = 1 Then 'ALL' ELSE ISNULL (city, 'UNKNOWN') End as city,
Sum(SalesAmount) as TotalSales
From Sales
GROUP BY CUBE(Continent, Country, City)

-----------------------------------------------------------------
Select
CASE When Grouping(Continent) = 1 Then 'ALL' ELSE ISNULL (Continent, 'UNKNOWN') End as Continent,
CASE When Grouping(Country) = 1 Then 'ALL' ELSE ISNULL (Country, 'UNKNOWN') End as Country,
CASE When Grouping(city) = 1 Then 'ALL' ELSE ISNULL (city, 'UNKNOWN') End as city,
Sum(SalesAmount) as TotalSales
From Sales
GROUP BY Grouping sets
(
	(Continent, Country, City),
	(Continent, Country),
	(Continent),
	()
)

---------------------------------------------------------------------------------------------------

Select Continent, Country, City, Sum(SalesAmount) as TotalSales,
	cast(Grouping(Continent) as nvarchar(1)) +
	cast(Grouping(Country) as nvarchar(1))  +
	cast(Grouping(City) as nvarchar(1)) as Grouping
From Sales
GROUP BY Rollup(Continent, Country, City)

--------

Select Continent, Country, City, Sum(SalesAmount) as TotalSales,
	cast(Grouping(Continent) as nvarchar(1)) +
	cast(Grouping(Country) as nvarchar(1))  +
	cast(Grouping(City) as nvarchar(1)) as Grouping,
	Grouping_ID(Continent,Country,City) as GPID
From Sales
GROUP BY Rollup(Continent, Country, City)

-----------

Select Continent, Country, City, Sum(SalesAmount) as TotalSales,
	Grouping_ID(Continent,Country,City) as GPID
From Sales
GROUP BY Rollup(Continent, Country, City)
order by GPID

------------

Select Continent, Country, City, Sum(SalesAmount) as TotalSales,
	Grouping_ID(Continent,Country,City) as GPID
From Sales
GROUP BY Rollup(Continent, Country, City)
HAVING Grouping_ID(Continent,Country,City)='1'


