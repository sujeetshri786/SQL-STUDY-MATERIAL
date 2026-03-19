USE MAHADEV

Group By - Part 11

In SQL Server we have got lot of aggregate functions. Examples

1. Count()
2. Sum()
3. avg()
4. Min()
5. Max()

create table tblEmployee
(
id int identity(1,1) ,
name varchar(20),
gender varchar(20),
salary int,
city varchar(20)
)


insert into tblEmployee values ('tom','male',4000,'london')
insert into tblEmployee values ('pam','female',3000,'newyork')
insert into tblEmployee values ('john','male',3500,'london')
insert into tblEmployee values ('sam','male',4500,'london')
insert into tblEmployee values ('tod','male',2800,'sydney')
insert into tblEmployee values ('ben','male',7000,'newyork')
insert into tblEmployee values ('sara','female',4800,'sydney')
insert into tblEmployee values ('valarie','female',5500,'newyork')
insert into tblEmployee values ('james','male',6500,'london')
insert into tblEmployee values ('russel','male',8800,'london')

Select * from tblEmployee

drop table tblEmployee

delete from tblEmployee

Truncate table tblEmployee


Select SUM(Salary) as TotalSalary from tblEmployee
Select Min(Salary) as MinSalary from tblEmployee
Select Max(Salary) as MaxSalary from tblEmployee


--Group by clause is used to group a selected set of rows into a set of summary rows by the values of one or more columns or expressions. 
--It is always used in conjunction with one or more aggregate functions.
 
--I want an sql query, which gives total salaries paid by City. The output should be as shown below.
 
--Query for retrieving total salaries by city:

--We are applying SUM() aggregate function on Salary column, and grouping by city column. This effectively adds, all salaries of employees with in the same city.

Select City, SUM(Salary) as TotalSalary 
from tblEmployee
Group by City

Select City, Gender, SUM(Salary) as TotalSalary 
from tblEmployee
Group by City, Gender
order by City, Gender

Select Gender, City, SUM(Salary) as TotalSalary 
from tblEmployee
Group by Gender, City
order by Gender, City

--Note: If you omit, the group by clause and try to execute the query, you get an error - Column 'tblEmployee.City' is invalid in the select list because 
--it is not contained in either an aggregate function or the GROUP BY clause. 

--Now, I want an sql query, which gives total salaries by City, by gender. The output should be as shown below.

 

--Query for retrieving total salaries by city and by gender: 
--It's possible to group by multiple columns. In this query, we are grouping first by city and then by gender. 

Select City, Gender, SUM(Salary) as TotalSalary
from tblEmployee
group by City, Gender

--Now, I want an sql query, which gives total salaries and total number of employees by City, and by gender. The output should be as shown below.

 

--Query for retrieving total salaries and total number of employees by City, and by gender: The only difference here is that, we are using Count() aggregate function.

Select City, Gender, SUM(Salary) as TotalSalary,
COUNT(ID) as TotalEmployees
from tblEmployee
group by City, Gender

--Filtering Groups:

--WHERE clause is used to filter rows before aggregation, where as HAVING clause is used to filter groups after aggregations. The following 2 queries produce the same result.

--Filtering rows using WHERE clause, before aggrgations take place:

Select City, SUM(Salary) as TotalSalary
from tblEmployee
Where City = 'London'
group by City

--Filtering groups using HAVING clause, after all aggrgations take place:

Select City, SUM(Salary) as TotalSalary
from tblEmployee
group by City
Having City = 'London'

--From a performance standpoint, you cannot say that one method is less efficient than the other. Sql server optimizer analyzes each statement and 
--selects an efficient way of executing it. As a best practice, use the syntax that clearly describes the desired result. Try to eliminate rows that 
--you wouldn't need, as early as possible.

--It is also possible to combine WHERE and HAVING

Select City, SUM(Salary) as TotalSalary
from tblEmployee
Where Gender = 'Male'
group by City
Having City = 'London'

--Difference between WHERE and HAVING clause:

--1. WHERE clause can be used with - Select, Insert, and Update statements, where as HAVING clause can only be used with the Select statement.
--2. WHERE filters rows before aggregation (GROUPING), where as, HAVING filters groups, after the aggregations are performed.
--3. Aggregate functions cannot be used in the WHERE clause, unless it is in a sub query contained in a HAVING clause, whereas, aggregate functions can be used in Having clause


Select Count(*) from tblEmployee
Select Count(ID) from tblEmployee

Select Gender, City, SUM(Salary) as TotalSalary, Count(ID) as Total_Employee
from tblEmployee
Group by Gender, City
order by Gender, City


Select Gender, City, SUM(Salary) as TotalSalary, Count(ID) as Total_Employee
from tblEmployee
Where Gender = 'Male'
Group by Gender, City
order by Gender, City

Select Gender, City, SUM(Salary) as TotalSalary, Count(ID) as Total_Employee
from tblEmployee
Where Gender = 'Male'
Group by Gender, City
Having Gender = 'Male'
order by Gender, City


--Aggregate functions cannot be used in the WHERE clause, unless it is in a sub query contained in a HAVING clause, whereas, aggregate functions can be used in Having clause

Select Gender, City, SUM(Salary) as TotalSalary, Count(ID) as Total_Employee
from tblEmployee
Where Gender = 'Male'
Group by Gender, City
Having Sum(Salary) > '5000'
order by Gender, City


