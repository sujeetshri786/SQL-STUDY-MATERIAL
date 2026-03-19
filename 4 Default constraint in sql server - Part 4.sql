----Default constraint in sql server - Part 4

use MAHADEV

--Default constraint in sql server - Part 4

--In Part 3 of this video series, we have seen how to create tables (tblPerson and tblGender) and enforce primary and foreign key constraints. Please watch Part 3, 
--before continuing with this session.

--In this video, we will learn adding a Default Constraint. A column default can be specified using Default constraint. The default constraint is used to insert a default 
--value into a column. The default value will be added to all new records, if no other value is specified, including NULL.

--Altering an existing column to add a default constraint:

USE SalesDB
GO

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
GENDERID INT 
)

INSERT INTO tblPerson VALUES
(1,'John','j@j.com',1),
(2,'Mary','m@m.com',2),
(3,'Simon','s@s.com',1),
(4,'Sam','sam@sam.com',1),
(5,'May','may@may.com',2),
(6,'Kenny','k@k.com',3)

INSERT INTO tblPerson (ID,NAME,EMAIL) VALUES
(7,'Rich','r@r.com')


SELECT * FROM tblPerson

DROP TABLE tblPerson

ALTER TABLE

ALTER TABLE { TABLE_NAME }
ADD CONSTRAINT { CONSTRAINT_NAME }
DEFAULT { DEFAULT_VALUE } FOR { EXISTING_COLUMN_NAME }

--Adding a new column, with default value, to an existing table:

ALTER TABLE { TABLE_NAME } 
ADD { COLUMN_NAME } { DATA_TYPE } { NULL | NOT NULL } 
CONSTRAINT { CONSTRAINT_NAME } DEFAULT { DEFAULT_VALUE }

--The following command will add a default constraint, DF_tblPerson_GenderId.

ALTER TABLE tblPerson
ADD CONSTRAINT DF_tblPerson_GenderId
DEFAULT 3 FOR GenderId

INSERT INTO tblPerson (ID,NAME,EMAIL) VALUES
(8,'Mike','Mike@r.com')

SELECT * FROM tblPerson

INSERT INTO tblPerson (ID,NAME,EMAIL,GenderID) VALUES
(9,'Sara','s@r.com',1)

INSERT INTO tblPerson (ID,NAME,EMAIL,GenderID) VALUES
(10,'Johney','j@r.com',NULL)


ALTER TABLE tblPerson 
DROP CONSTRAINT DF_tblPerson_GenderId;

--The insert statement below does not provide a value for GenderId column, so the default of 1 will be inserted for this record.

Insert into tblPerson(ID,Name,Email) values(8,'tom','t@t.com')

--On the other hand, the following insert statement will insert NULL, instead of using the default.

Insert into tblPerson(ID,Name,Email,GenderId) values (9,'Dan','d@d.com',NULL)
Insert into tblPerson(ID,Name,Email,GenderId) values (10,'TOK','T@K.com',1)

--To drop a constraint

ALTER TABLE { TABLE_NAME } 
DROP CONSTRAINT { CONSTRAINT_NAME }

--In the next session, we will learn about cascading referential integrity

Alter table tblperson 
add Status nVarchar(20) NOT NULL
constraint tblperson_Status_DF default 'Unknown'

update tblPerson set Status = 'Active' Where ID  = '1'

INSERT INTO tblPerson (ID,NAME,EMAIL) VALUES
(11,'Tara','t@r.com')