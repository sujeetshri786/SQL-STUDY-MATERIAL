use mahadev

--Check constraint in SQL Server - Part 6

--CHECK constraint is used to limit the range of the values, that can be entered for a column.

--Let's say, we have an integer AGE column, in a table. The AGE in general cannot be less than ZERO and at the same time cannot be greater than 150. But,
--since AGE is an integer column it can accept negative values and values much greater than 150.

--So, to limit the values, that can be added, we can use CHECK constraint. In SQL Server, CHECK constraint can be created graphically, or using a query.

--The following check constraint, limits the age between ZERO and 150.

create table tblGender
(
ID INT NOT NULL PRIMARY KEY,
GENDER NVARCHAR(50) NOT NULL
)

INSERT INTO tblGender VALUES 
(1,'Male'),
(2,'Female'),
(3,'Unknown')

SELECT * FROM tblGender

DROP TABLE tblGender

create table tblPerson
(
ID INT NOT NULL PRIMARY KEY,
NAME VARCHAR(50) NOT NULL,
EMAIL VARCHAR(50) NOT NULL,
GENDERID INT,
AGE INT
)

INSERT INTO tblPerson VALUES
(1,'John','j@j.com',1,NULL),
(2,'Mary','m@m.com',2,NULL),
(3,'Simon','s@s.com',1,NULL),
(4,'Sam','sam@sam.com',1,NULL),
(5,'May','may@may.com',2,NULL),
(6,'Kenny','k@k.com',3,NULL)

INSERT INTO tblPerson (ID,NAME,EMAIL,GENDERID,AGE) VALUES
(3,'TARA','T@r.com',2,897)

INSERT INTO tblPerson (ID,NAME,EMAIL,GENDERID,AGE) VALUES
(4,'Sara','s@s.com',2,10)

INSERT INTO tblPerson (ID,NAME,EMAIL,GENDERID,AGE) VALUES
(5,'Sara','s@r.com',2,NULL)

INSERT INTO tblPerson (ID,NAME,EMAIL,GENDERID,AGE) VALUES
(6,'kira','k@r.com',2,970)

Error : The INSERT statement conflicted with the CHECK constraint "CK_tblPerson_Age". The conflict occurred in database "MAHADEV", table "dbo.tblPerson", column 'AGE'.

SELECT * FROM tblPerson

DROP TABLE tblPerson

ALTER TABLE tblPerson
ADD CONSTRAINT CK_tblPerson_Age CHECK (Age > 0 AND Age < 150)

Delete tblperson where id  = 4

--The general formula for adding check constraint in SQL Server:

ALTER TABLE { TABLE_NAME }
ADD CONSTRAINT { CONSTRAINT_NAME } CHECK ( BOOLEAN_EXPRESSION )


--If the BOOLEAN_EXPRESSION returns true, then the CHECK constraint allows the value, otherwise it doesn't. Since, AGE is a nullable column, 
--it's possible to pass null for this column, when inserting a row. When you pass NULL for the AGE column, the boolean expression evaluates to UNKNOWN, and allows the value.


--To drop the CHECK constraint:

ALTER TABLE tblPerson
DROP CONSTRAINT CK_tblPerson_Age
