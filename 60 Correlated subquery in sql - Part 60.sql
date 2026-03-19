USE MAHADEV

--Correlated subquery in sql - Part 60

--Suggested Videos

--Part 57 - Transactions
--Part 58 - Transaction Acid Tests
--Part 59 - Subqueries

Create Table tblProducts
(
 [Id] int identity primary key,
 [Name] nvarchar(50),
 [Description] nvarchar(250)
)

Create Table tblProductSales
(
 Id int primary key identity,
 ProductId int foreign key references tblProducts(Id),
 UnitPrice int,
 QuantitySold int
)

Insert into tblProducts values ('TV', '52 inch black color LCD TV')
Insert into tblProducts values ('Laptop', 'Very thin black color acer laptop')
Insert into tblProducts values ('Desktop', 'HP high performance desktop')

Insert into tblProductSales values(3, 450, 5)
Insert into tblProductSales values(2, 250, 7)
Insert into tblProductSales values(3, 450, 4)
Insert into tblProductSales values(3, 450, 9)

Select * from tblProducts
Select * from tblProductSales

Drop table tblProducts
Drop table tblProductSales

--In this video we will discuss about Corelated Subqueries

--In Part 59, we discussed about 2 examples that uses subqueries. Please watch Part 59, before proceeding with this video. 
--We will be using the same tables and queries from Part 59.

--In the example below, sub query is executed first and only once. The sub query results are then used by the outer query. 
--A non-corelated subquery can be executed independently of the outer query.

Select [Id], [Name], [Description]
from tblProducts
where Id not in (Select Distinct ProductId from tblProductSales)

--If the subquery depends on the outer query for its values, then that sub query is called as a correlated subquery. 
--In the where clause of the subquery below, "ProductId" column get it's value from tblProducts table that is present in the outer query. 
--So, here the subquery is dependent on the outer query for it's value, hence this subquery is a correlated subquery. 
--Correlated subqueries get executed, once for every row that is selected by the outer query. Corelated subquery, cannot be executed independently of the outer query.

Select [Name],
(Select SUM(QuantitySold) from tblProductSales where ProductId = tblProducts.Id) as TotalQuantity
from tblProducts
order by Name