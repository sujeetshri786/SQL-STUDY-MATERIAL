-------unpivot in sql server 119

--sql server convert columns to rows in a table
--sql server transpose columns to rows
--unpivot in sql server example
--sql server unpivot example

--In this video we will discuss UNPIVOT operator in SQL Server. 


--PIVOT operator turns ROWS into COLUMNS, where as UNPIVOT turns COLUMNS into ROWS.

--We dicussed PIVOT operator in Part 54 of SQL Server tutorial. Please watch Part 54 before proceeding.

--http://csharp-video-tutorials.blogspo...

--Let us understand UNPIVOT with an example. We will use the following tblProductSales table in this demo.

--SQL Script to create tblProductSales table 

Create Table tblProductSales
(
 SalesAgent nvarchar(50),
 India int,
 US int,
 UK int
)
Go

Insert into tblProductSales values ('David', 960, 520, 360)
Insert into tblProductSales values ('John', 970, 540, 800)
Go

Select * from tblProductSales

drop table tblProductSales

--Write a query to turn COLUMNS into ROWS. 

SELECT SalesAgent, Country, SalesAmount 
FROM tblProductSales
UNPIVOT
(
       SalesAmount
       FOR Country IN (India, US ,UK)
) AS UnpivotExample



SELECT SALESAGENT, XYZ,ABC
FROM TBLPRODUCTSALES
UNPIVOT
(
	ABC 
	FOR XYZ IN (INDIA, UK, US)
)  UNPIVOTTABLE