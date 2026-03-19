use MAHADEV

--Select statement - Part 10

--Basic select statement syntax

SELECT Column_List
FROM Table_Name

--If you want to select all the columns, you can also use *. For better performance use the column list, instead of using *.

SELECT *
FROM Table_Name

create table tblPerson
(
ID INT NOT NULL PRIMARY KEY,
NAME VARCHAR(50) NOT NULL,
EMAIL VARCHAR(50) NOT NULL,
GENDERID INT ,
AGE INT,
CITY VARCHAR(50)
)

INSERT INTO tblPerson VALUES
(1,'John','j@j.com',1,25,'LONDON'),
(2,'Mary','m#m.com',2,43,'PARIS'),
(3,'Simon','s@s.com',1,30,'Mumbai'),
(4,'Sam','sam#sam.com',1,28,'NEWYORK'),
(5,'May','may@may.com',2,55,'SINGAPOR'),
(6,'Kenny','k@k.com',3,45,'Mumbai'),
(7,'Amit','j@j.com',1,25,'LONDON')

INSERT INTO tblPerson VALUES
(7,'Amit','j@j.com',1,25,'LONDON')

SELECT * FROM tblPerson

DROP TABLE tblPerson

--To Select distinct rows use DISTINCT keyword

SELECT DISTINCT Column_List
FROM Table_Name

SELECT DISTINCT NAME,CITY FROM TBLPERSON

--Example: Select distinct city from tblPerson

--Filtering rows with WHERE clause

SELECT Column_List
FROM Table_Name
WHERE Filter_Condition

--Example: 
Select Name, Email, City from tblPerson where City = 'London'

Select Name, Email, City from tblPerson where City <> 'London'

Select Name, Email, City from tblPerson where City != 'London'

Select * from tblPerson where Age  = 25 or Age  = 55 or Age  = 43

Select * from tblPerson where Age in (25,55,43)

Select * from tblPerson where Age Between 45 and 55

Select * from tblPerson where city like 'L%'

Select * from tblPerson where Email like '%@%'

Select * from tblPerson where Email not like '%@%'

Select * from tblPerson where Email like '_@_.com'

Select * from tblPerson where Name like '[MST]%'

Select * from tblPerson where Name like '[^MST]%'

Select * from tblperson where city = 'London' or city = 'Mumbai' and age >30

Select * from tblperson order by NAME

Select * from tblperson order by NAME desc

Select * from tblperson order by NAME desc, age asc

Select top 2 * from tblperson

Select top 50 percent * from tblperson

Select top 1 * from tblperson order by Age desc

--Note: Text values, should be present in single quotes, but not required for numeric values.

--Different operators that can be used in a where clause
