use MAHADEV

--Unique key constraint - Part 9

--We use UNIQUE constraint to enforce uniqueness of a column i.e the column shouldn't allow any duplicate values. 
--We can add a Unique constraint thru the designer or using a query.

--To add a unique constraint using SQL server management studio designer:

--1. Right-click on the table and select Design
--2. Right-click on the column, and select Indexes/Keys...
--3. Click Add
--4. For Columns, select the column name you want to be unique.
--5. For Type, choose Unique Key.
--6. Click Close, Save the table.

create table tblPerson
(
ID INT NOT NULL PRIMARY KEY,
NAME VARCHAR(50) NOT NULL,
EMAIL VARCHAR(50) NOT NULL,
GENDERID INT ,
AGE INT
)

INSERT INTO tblPerson VALUES
(1,'John','j@j.com',1,25),
(2,'Mary','m@m.com',2,43),
(3,'Simon','s@s.com',1,30),
(4,'Sam','sam@sam.com',1,28),
(5,'May','may@may.com',2,55),
(6,'Kenny','k@k.com',3,45)

SELECT * FROM tblPerson

DROP TABLE tblPerson

INSERT INTO tblPerson VALUES
(7,'Amit','j@j.com',1,25)

--Error
--Violation of UNIQUE KEY constraint 'UQ_tblPerson_Email'. Cannot insert duplicate key in object 'dbo.tblPerson'. 
--The duplicate key value is (j@j.com).

--To create the unique key using a query:

Alter Table Table_Name
Add Constraint Constraint_Name Unique(Column_Name)

Alter Table tblPerson
Add Constraint UQ_tblPerson_Email Unique(EMAIL)

--Both primary key and unique key are used to enforce, the uniqueness of a column. So, when do you choose one over the other?
--A table can have, only one primary key. If you want to enforce uniqueness on 2 or more columns, then we use unique key constraint.

--What is the difference between Primary key constraint and Unique key constraint? This question is asked very frequently in interviews.

--1. A table can have only one primary key, but more than one unique key
--2. Primary key does not allow nulls, where as unique key allows one null

--To drop the constraint

1. Right click the constraint and delete.

Or

--2. Using a query

Alter Table tblPerson
Drop COnstraint UQ_tblPerson_Email
