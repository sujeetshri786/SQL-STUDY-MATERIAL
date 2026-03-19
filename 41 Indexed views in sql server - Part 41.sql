use mahadev

--Indexed views in sql server - Part 41

--Suggested SQL Server Videos before watching this Video

--1. Part 39 - Views in sql server
--2. Part 40 - Updateable views in sql server

--In Part 39, we have covered the basics of views and in Part 40, we have seen, how to update the underlying base tables thru a view. 
--In this video session, we will learn about INDEXED VIEWS.

--What is an Indexed View or What happens when you create an Index on a view?


--A standard or Non-indexed view, is just a stored SQL query. When, we try to retrieve data from the view, 
--the data is actually retrieved from the underlying base tables. So, a view is just a virtual table it does not store any data, by default.

--However, when you create an index, on a view, the view gets materialized. This means, the view is now, capable of storing data. In SQL server, 
--we call them Indexed views and in Oracle, Materialized views.

--Let's now, look at an example of creating an Indexed view. For the purpose of this video, we will be using tblProduct and tblProductSales tables.

--Script to create table tblProduct

Create Table tblProduct
(
 ProductId int primary key,
 Name nvarchar(20),
 UnitPrice int
)

--Script to pouplate tblProduct, with sample data

Insert into tblProduct Values(1, 'Books', 20)
Insert into tblProduct Values(2, 'Pens', 14)
Insert into tblProduct Values(3, 'Pencils', 11)
Insert into tblProduct Values(4, 'Clips', 10)

--Script to create table tblProductSales

Create Table tblProductSales
(
 ProductId int,
 QuantitySold int
)

--Script to pouplate tblProductSales, with sample data

Insert into tblProductSales values(1, 10)
Insert into tblProductSales values(3, 23)
Insert into tblProductSales values(4, 21)
Insert into tblProductSales values(2, 12)
Insert into tblProductSales values(1, 13)
Insert into tblProductSales values(3, 12)
Insert into tblProductSales values(4, 13)
Insert into tblProductSales values(1, 11)
Insert into tblProductSales values(2, 12)
Insert into tblProductSales values(1, 14)

--tblProduct Table

Select * from tblProduct

Drop table tblProduct

ProductId	Name		UnitPrice
1			Books		20
2			Pens		14
3			Pencils		11
4			Clips		10

--tblProductSales Table

Select * from tblProductSales

Drop table tblProductSales

ProductId	QuantitySold
1			10
3			23
4			21
2			12
1			13
3			12
4			13
1			11
2			12
1			14

--Create a view which returns Total Sales and Total Transactions by Product. The output should be, as shown below.

--Script to create view vWTotalSalesByProduct

Create view vWTotalSalesByProduct
with SchemaBinding
as
Select Name, 
SUM(ISNULL((QuantitySold * UnitPrice), 0)) as TotalSales, 
COUNT_BIG(*) as TotalTransactions
from dbo.tblProductSales
join dbo.tblProduct
on dbo.tblProduct.ProductId = dbo.tblProductSales.ProductId
group by Name

sp_helptext vWTotalSalesByProduct

Select * from vWTotalSalesByProduct

Drop view vWTotalSalesByProduct

--If you want to create an Index, on a view, the following rules should be followed by the view. For the complete list of all rules, please check MSDN.

https://learn.microsoft.com/en-us/previous-versions/sql/sql-server-2008-r2/ms191432(v=sql.105)?redirectedfrom=MSDN

--1. The view should be created with SchemaBinding option

--2. If an Aggregate function in the SELECT LIST, references an expression, and if there is a possibility for that expression to become NULL, 
--then, a replacement value should be specified. In this example, we are using, ISNULL() function, to replace NULL values with ZERO.

--3. If GROUP BY is specified, the view select list must contain a COUNT_BIG(*) expression

--4. The base tables in the view, should be referenced with 2 part name. In this example, tblProduct and tblProductSales are referenced using 
--dbo.tblProduct and dbo.tblProductSales respectively.

--Now, let's create an Index on the view:

--The first index that you create on a view, must be a unique clustered index. After the unique clustered index has been created, you can create additional nonclustered indexes.

Create Unique Clustered Index UIX_vWTotalSalesByProduct_Name
on vWTotalSalesByProduct(Name)

Drop Index 

--Since, we now have an index on the view, the view gets materialized. The data is stored in the view. So when we execute Select * from vWTotalSalesByProduct, 
--the data is retrurned from the view itself, rather than retrieving data from the underlying base tables.

Select * from vWTotalSalesByProduct

Name	TotalSales	TotalTransactions
Books		960				4
Clips		340				2
Pencils		385				2
Pens		336				2

--Indexed views, can significantly improve the performance of queries that involves JOINS and Aggeregations. 
--The cost of maintaining an indexed view is much higher than the cost of maintaining a table index.

--Indexed views are ideal for scenarios, where the underlying data is not frequently changed. Indexed views are more often used in OLAP systems, 
--because the data is mainly used for reporting and analysis purposes. Indexed views, may not be suitable for OLTP systems, as the data is frequently addedd and changed.

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
create VIEW idx_vw_productwisesales
WITH SCHEMABINDING
AS
SELECT name, sum(isnull((quantitysold*unitprice),0)) AS [total sale],
count_big(*) as [total trasation] FROM dbo.product
JOIN dbo.productsales
ON dbo.product.productid=dbo.productsales.productid
GROUP BY name

create UNIQUE CLUSTERED INDEX unclusidx_vw_productwisesales ON idx_vw_productwisesales(name)

indexed view is created but when i use
sp_helpindex unclusidx_vw_productwisesales

it showing error
Msg 15009, Level 16, State 1, Procedure sp_helpindex, Line 38
The object 'unclusidx_vw_productwisesales' does not exist in database 'sql_db' or is invalid for this operation.

but the indexed view is created in my db
can anyone help me out