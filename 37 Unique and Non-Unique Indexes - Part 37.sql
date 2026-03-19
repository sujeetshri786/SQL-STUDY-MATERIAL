USE MAHADEV

--Unique and Non-Unique Indexes - Part 37

--Suggested SQL Server Videos before watching this video

--1. Part 9 - Unique Key Constraint
--2. Part 35 - Index basics
--3. Part 36 - Clustered and Nonclustered indexes

--Unique index is used to enforce uniqueness of key values in the index. Let's understand this with an example.

--Create the Employee table using the script below

CREATE TABLE [tblEmployee]
(
 [Id] int Primary Key,
 [FirstName] nvarchar(50),
 [LastName] nvarchar(50),
 [Salary] int,
 [Gender] nvarchar(10),
 [City] nvarchar(50)
)

--Since, we have marked Id column, as the Primary key for this table, a UNIQUE CLUSTERED INDEX gets created on the Id column, with Id as the index key. 

--We can verify this by executing the sp_helpindex system stored procedure as shown below.

Execute sp_helpindex tblEmployee

--Output:
index_name						index_description									index_keys
PK__tblEmplo__3214EC07D84C2503	clustered, unique, primary key located on PRIMARY	Id

DROP INDEX tblEmployee.PK__tblEmplo__3214EC07326F155D

Error : Cannot drop the index 'tblEmployee.PK__tblEmplo__3214EC07326F155D', because it does not exist or you do not have permission.

--Since, we now have a UNIQUE CLUSTERED INDEX on the Id column, any attempt to duplicate the key values, 
--will throw an error stating 'Violation of PRIMARY KEY constraint 'PK__tblEmplo__3214EC07236943A5'. Cannot insert duplicate key in object dbo.tblEmployee'

--Example: The following insert queries will fail

Insert into tblEmployee Values(1,'Mike', 'Sandoz',4500,'Male','New York')
Insert into tblEmployee Values(1,'John', 'Menco',2500,'Male','London')

Select * from tblEmployee

drop table tblEmployee

--Now let's try to drop the Unique Clustered index on the Id column. This will raise an error stating - 
--'An explicit DROP INDEX is not allowed on index tblEmployee.PK__tblEmplo__3214EC07236943A5. It is being used for PRIMARY KEY constraint enforcement.'

Drop index tblEmployee.PK__tblEmplo__3214EC07236943A5

--So this error message proves that, SQL server internally, uses the UNIQUE index to enforce the uniqueness of values and primary key.

--Expand keys folder in the object explorer window, and you can see a primary key constraint. 
--Now, expand the indexes folder and you should see a unique clustered index. 
--In the object explorer it just shows the 'CLUSTERED' word. To, confirm, this is infact an UNIQUE index, 
--right click and select properties. The properties window, shows the UNIQUE checkbox being selected.



--SQL Server allows us to delete this UNIQUE CLUSTERED INDEX from the object explorer. so, Right click on the index, 
--and select DELETE and finally, click OK. Along with the UNIQUE index, the primary key constraint is also deleted.

--Now, let's try to insert duplicate values for the ID column. The rows should be accepted, without any primary key violation error.

Insert into tblEmployee Values(1,'Mike', 'Sandoz',4500,'Male','New York')

Insert into tblEmployee Values(1,'John', 'Menco',2500,'Male','London')

--So, the UNIQUE index is used to enforce the uniqueness of values and primary key constraint.

--UNIQUENESS is a property of an Index, and both CLUSTERED and NON-CLUSTERED indexes can be UNIQUE.

--Creating a UNIQUE NON CLUSTERED index on the FirstName and LastName columns.

Create Unique NonClustered Index UIX_tblEmployee_FirstName_LastName
On tblEmployee(FirstName, LastName)

--This unique non clustered index, ensures that no 2 entires in the index has the same first and last names. 
--In Part 9, of this video series, we have learnt that, a Unique Constraint, can be used to enforce the uniqueness of values, 
--across one or more columns. There are no major differences between a unique constraint and a unique index. 

--In fact, when you add a unique constraint, a unique index gets created behind the scenes. To prove this, 
--let's add a unique constraint on the city column of the tblEmployee table.

ALTER TABLE tblEmployee 
ADD CONSTRAINT UQ_tblEmployee_City 
UNIQUE (City)

ALTER TABLE tblEmployee 
ADD CONSTRAINT UQ_tblEmployee_City 
UNIQUE CLUSTERED (City)

ALTER TABLE tblEmployee 
ADD CONSTRAINT UQ_tblEmployee_City 
UNIQUE NONCLUSTERED (City)

--At this point, we expect a unique constraint to be created. Refresh and Expand the constraints folder in the object explorer window. 
--The constraint is not present in this folder. Now, refresh and expand the 'indexes' folder. In the indexes folder, 
--you will see a UNIQUE NONCLUSTERED index with name UQ_tblEmployee_City.

--Also, executing EXECUTE SP_HELPCONSTRAINT tblEmployee, lists the constraint as a UNIQUE NONCLUSTERED index.

EXECUTE SP_HELPCONSTRAINT tblEmployee

--So creating a UNIQUE constraint, actually creates a UNIQUE index. So a UNIQUE index can be created explicitly, 
--using CREATE INDEX statement or indirectly using a UNIQUE constraint. So, when should you be creating a Unique constraint over a unique index.
--To make our intentions clear, create a unique constraint, when data integrity is the objective. This makes the objective of the index very clear. 
--In either cases, data is validated in the same manner, and the query optimizer does not differentiate between a unique index created by a unique 
--constraint or manually created.

--Note:

--1. By default, a PRIMARY KEY constraint, creates a unique clustered index, where as a UNIQUE constraint creates a unique nonclustered index. 
--These defaults can be changed if you wish to.

--2. A UNIQUE constraint or a UNIQUE index cannot be created on an existing table, if the table contains duplicate values in the key columns. 
--Obviously, to solve this,remove the key columns from the index definition or delete or update the duplicate values.

--3. By default, duplicate values are not allowed on key columns, when you have a unique index or constraint. For, example, 
--if I try to insert 10 rows, out of which 5 rows contain duplicates, then all the 10 rows are rejected. However, 
--if I want only the 5 duplicate rows to be rejected and accept the non-duplicate 5 rows, then I can use IGNORE_DUP_KEY option. 
--An example of using IGNORE_DUP_KEY option is shown below.

CREATE UNIQUE INDEX IX_tblEmployee_City
ON tblEmployee(ID)
WITH IGNORE_DUP_KEY