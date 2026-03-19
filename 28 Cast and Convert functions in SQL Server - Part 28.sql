USE MAHADEV

--Cast and Convert functions in SQL Server - Part 28

--To convert one data type to another, CAST and CONVERT functions can be used. 

--Syntax of CAST and CONVERT functions from MSDN:

CAST ( expression AS data_type [ ( length ) ] )
CONVERT ( data_type [ ( length ) ] , expression [ , style ] )

--From the syntax, it is clear that CONVERT() function has an optional style parameter, where as CAST() function lacks this capability.


--Consider the tblEmployees Table below
 
CREATE TABLE [tblEmployees]
(
ID INT PRIMARY KEY,
NAME VARCHAR(50),
DATEOFBIRTH [datetime]
)

INSERT INTO tblEmployees VALUES
(1, 'Sam', '1980-12-30 00:00:00.000'),
(2, 'Pam', '1982-09-01 12:02:36.260'),
(3, 'John', '1985-08-22 12:03:30.370'),
(4, 'Sara', '1979-11-29 12:59:30.670')

--output:

ID	NAME	DATEOFBIRTH
1	Sam		1980-12-30 00:00:00.000
2	Pam		1982-09-01 12:02:36.260
3	John	1985-08-22 12:03:30.370
4	Sara	1979-11-29 12:59:30.670

SELECT * FROM tblEmployees

DROP TABLE tblEmployees

--The following 2 queries convert, DateOfBirth's DateTime datatype to NVARCHAR. The first query uses the CAST() function, 
--and the second one uses CONVERT() function. The output is exactly the same for both the queries as shown below.

Select Id, Name, DateOfBirth, CAST(DateofBirth as nvarchar) as ConvertedDOB
from tblEmployees

Id	Name			DateOfBirth					ConvertedDOB
1	Sam				1980-12-30 00:00:00.000		Dec 30 1980 12:00AM
2	Pam				1982-09-01 12:02:36.260		Sep  1 1982 12:02PM
3	John			1985-08-22 12:03:30.370		Aug 22 1985 12:03PM
4	Sara			1979-11-29 12:59:30.670		Nov 29 1979 12:59PM

Select Id, Name, DateOfBirth, CAST(DateofBirth as nvarchar(5)) as ConvertedDOB
from tblEmployees

Id	Name	DateOfBirth					ConvertedDOB
1	Sam		1980-12-30 00:00:00.000		Dec 3
2	Pam		1982-09-01 12:02:36.260		Sep  
3	John	1985-08-22 12:03:30.370		Aug 2
4	Sara	1979-11-29 12:59:30.670		Nov 2

Select Id, Name, DateOfBirth, Convert(nvarchar, DateOfBirth) as ConvertedDOB
from tblEmployees

--Output:

Id	Name	DateOfBirth					ConvertedDOB
1	Sam		1980-12-30 00:00:00.000		Dec 30 1980 12:00AM
2	Pam		1982-09-01 12:02:36.260		Sep  1 1982 12:02PM
3	John	1985-08-22 12:03:30.370		Aug 22 1985 12:03PM
4	Sara	1979-11-29 12:59:30.670		Nov 29 1979 12:59PM
 

--Now, let's use the style parameter of the CONVERT() function, to format the Date as we would like it. In the query below, 
--we are using 103 as the argument for style parameter, which formats the date as dd/mm/yyyy.

Select Id, Name, DateOfBirth, Convert(nvarchar, DateOfBirth, 103) as ConvertedDOB
from tblEmployees

--Output:
 
Id	Name	DateOfBirth					ConvertedDOB
1	Sam		1980-12-30 00:00:00.000		30/12/1980
2	Pam		1982-09-01 12:02:36.260		01/09/1982
3	John	1985-08-22 12:03:30.370		22/08/1985
4	Sara	1979-11-29 12:59:30.670		29/11/1979

--The following table lists a few of the common DateTime styles:

Style			DateFormat
101				mm/dd/yyyy
102				yy.mm.dd 
103				dd/mm/yyyy 
104				dd.mm.yy 
105				dd-mm-yy
 
Select Id, Name, DateOfBirth, Convert(nvarchar, DateOfBirth, 102) as ConvertedDOB
from tblEmployees


Id	Name	DateOfBirth					ConvertedDOB
1	Sam		1980-12-30 00:00:00.000		1980.12.30
2	Pam		1982-09-01 12:02:36.260		1982.09.01
3	John	1985-08-22 12:03:30.370		1985.08.22
4	Sara	1979-11-29 12:59:30.670		1979.11.29

--For complete list of all the Date and Time Styles, please check MSDN.

To get just the date part, from DateTime

SELECT CONVERT(VARCHAR(10),GETDATE(),101)
SELECT CONVERT(VARCHAR(10),GETDATE(),102)
SELECT CONVERT(VARCHAR(10),GETDATE(),103)
SELECT CONVERT(VARCHAR(10),GETDATE(),104)
SELECT CONVERT(VARCHAR(10),GETDATE(),105)

--In SQL Server 2008, Date datatype is introduced, so you can also use

SELECT CAST(GETDATE() as DATE)
SELECT CONVERT(DATE, GETDATE())

--Note: To control the formatting of the Date part, DateTime has to be converted to NVARCHAR using the styles provided. 
--When converting to DATE data type, the CONVERT() function will ignore the style parameter.

--Now, let's write a query which produces the following output:
 


--In this query, we are using CAST() function, to convert Id (int) to nvarchar, so it can be appended with the NAME column. 
--If you remove the CAST() function, you will get an error stating - 'Conversion failed when converting the nvarchar value 'Sam - ' to data type int.'

Select Id, Name, Name + ' - ' + CAST(Id AS NVARCHAR) AS [Name-Id]
FROM tblEmployees

--output:

Id	Name		Name-Id
1	Sam			Sam - 1
2	Pam			Pam - 2
3	John		John - 3
4	Sara		Sara - 4

--Now let's look at a practical example of using CAST function. Consider the registrations table below.


CREATE TABLE [tblRegistrations]
(
ID INT PRIMARY KEY,
NAME VARCHAR(50),
EMAIL VARCHAR(50),
RegisteredDate [datetime]
)

INSERT INTO tblRegistrations VALUES
(1, 'John', 'j@j.com', '2012-08-24 11:04:30.230'),
(2, 'Sam', 's@s.com	' , '2012-08-25 14:04:29.780'),
(3, 'Todd', 't@t.com' , '2012-08-25 15:04:29.780'),
(4, 'Mary', 'm@m.com' , '2012-08-24 15:04:30.730'),
(5, 'Sunil', 'sunil@s.com' , '2012-08-24 15:05:30.330'),
(6, 'Mike', 'mike@m.com' , '2012-08-26 15:05:30.330')
 

Select * from tblRegistrations

drop table tblRegistrations


Id				Name			Email			RegisteredDate
1				John			j@j.com			2012-08-24 11:04:30.230
2				Sam				s@s.com			2012-08-25 14:04:29.780
3				Todd			t@t.com			2012-08-25 15:04:29.780
4				Mary			m@m.com			2012-08-24 15:04:30.730
5				Sunil			sunil@s.com		2012-08-24 15:05:30.330
6				Mike			mike@m.com		2012-08-26 15:05:30.330

--Write a query which returns the total number of registrations by day
 

--Query:

Select RegisteredDate as RegistrationDate,
COUNT(Id) as TotalRegistrations
From tblRegistrations
Group By RegisteredDate

RegistrationDate			TotalRegistrations
2012-08-24 11:04:30.230		1
2012-08-24 15:04:30.730		1
2012-08-24 15:05:30.330		1
2012-08-25 14:04:29.780		1
2012-08-25 15:04:29.780		1
2012-08-26 15:05:30.330		1


Select CAST(RegisteredDate as DATE) as RegistrationDate,
COUNT(Id) as TotalRegistrations
From tblRegistrations
Group By CAST(RegisteredDate as DATE)

RegistrationDate	TotalRegistrations
2012-08-24			3
2012-08-25			2
2012-08-26			1

--The following are the differences between the 2 functions.

--1. Cast is based on ANSI standard and Convert is specific to SQL Server. So, if portability is a concern and if you want to use the script with other database applications, 
--use Cast(). 

--2. Convert provides more flexibility than Cast. For example, it's possible to control how you want DateTime datatypes to be converted using styles with convert function.

--The general guideline is to use CAST(), unless you want to take advantage of the style functionality in CONVERT()

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Can anyone advise how to show my graph in chronological by month.
Below is my query

select CAST(DATENAME(Month, '2006/' + Convert(varchar(2), datepart(mm,WP_DATE_ISSUE)) + '/1') AS varchar(15)), count(*) as "Total",
COUNT(CASE WHEN SpecificLocation = 'Level 1' THEN 1
ELSE NULL
END) AS "Pending for Level 1",
COUNT(CASE WHEN SpecificLocation = 'Level 2' THEN 1
ELSE NULL
END) AS "Pending for Level 2",
COUNT(CASE WHEN SpecificLocation = 'Level 3' THEN 1
ELSE NULL
END) AS "Pending for Level 3",
COUNT(CASE WHEN SpecificLocation = 'Approved' THEN 1
ELSE NULL
END) AS "Approved",
COUNT(CASE WHEN SpecificLocation = 'Rejected' THEN 1
ELSE NULL
END) AS "Rejected"
from FWPERMIT
group by CAST(DATENAME(mm, '2006/' + Convert(varchar(2), datepart(mm,WP_DATE_ISSUE)) + '/1') AS varchar(15))



------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Without century (yy) 1				With century (yyyy)								Standard											Input/output 3
-										0 or 100 1, 2			Default for datetime and smalldatetime							mon dd yyyy hh:miAM (or PM)
1											101											U.S.											1 = mm/dd/yy 101 = mm/dd/yyyy
2											102											ANSI											2 = yy.mm.dd 102 = yyyy.mm.dd
3	103	British/French	3 = dd/mm/yy
103 = dd/mm/yyyy
4	104	German	4 = dd.mm.yy
104 = dd.mm.yyyy
5	105	Italian	5 = dd-mm-yy
105 = dd-mm-yyyy
6	106 1	-	6 = dd mon yy
106 = dd mon yyyy
7	107 1	-	7 = Mon dd, yy
107 = Mon dd, yyyy
8 or 24	108	-	hh:mi:ss
-	9 or 109 1, 2	Default + milliseconds	mon dd yyyy hh:mi:ss:mmmAM (or PM)
10	110	USA	10 = mm-dd-yy
110 = mm-dd-yyyy
11	111	JAPAN	11 = yy/mm/dd
111 = yyyy/mm/dd
12	112	ISO	12 = yymmdd
112 = yyyymmdd
-	13 or 113 1, 2	Europe default + milliseconds	dd mon yyyy hh:mi:ss:mmm (24-hour)
14	114	-	hh:mi:ss:mmm (24-hour)
-	20 or 120 2	ODBC canonical	yyyy-mm-dd hh:mi:ss (24-hour)
-	21 or 25 or 121 2	ODBC canonical (with milliseconds) default for time, date, datetime2, and datetimeoffset	yyyy-mm-dd hh:mi:ss.mmm (24-hour)
22	-	U.S.	mm/dd/yy hh:mi:ss AM (or PM)
-	23	ISO8601	yyyy-mm-dd
-	126 4	ISO8601	yyyy-mm-ddThh:mi:ss.mmm (no spaces) 6
-	127 8, 9	ISO8601 with time zone Z	yyyy-MM-ddThh:mm:ss.fffZ (no spaces) 6
-	130 1, 2	Hijri 5	dd mon yyyy hh:mi:ss:mmmAM 7
-	131 2	Hijri 5	dd/mm/yyyy hh:mi:ss:mmmAM


1	select convert(varchar, getdate(), 1)	mm/dd/yy	12/30/22
2	select convert(varchar, getdate(), 2)	yy.mm.dd	22.12.30
3	select convert(varchar, getdate(), 3)	dd/mm/yy	30/12/22
4	select convert(varchar, getdate(), 4)	dd.mm.yy	30.12.22
5	select convert(varchar, getdate(), 5)	dd-mm-yy	30-12-22
6	select convert(varchar, getdate(), 6)	dd-Mon-yy	30 Dec 22
7	select convert(varchar, getdate(), 7)	Mon dd, yy	Dec 30, 22
10	select convert(varchar, getdate(), 10)	mm-dd-yy	12-30-22
11	select convert(varchar, getdate(), 11)	yy/mm/dd	22/12/30
12	select convert(varchar, getdate(), 12)	yymmdd	221230
23	select convert(varchar, getdate(), 23)	yyyy-mm-dd	2022-12-30
31	select convert(varchar, getdate(), 31)	yyyy-dd-mm	2022-30-12
32	select convert(varchar, getdate(), 32)	mm-dd-yyyy	12-30-2022
33	select convert(varchar, getdate(), 33)	mm-yyyy-dd	12-2022-30
34	select convert(varchar, getdate(), 34)	dd-mm-yyyy	30-12-2022
35	select convert(varchar, getdate(), 35)	dd-yyyy-mm	30-2022-12
101	select convert(varchar, getdate(), 101)	mm/dd/yyyy	12/30/2022
102	select convert(varchar, getdate(), 102)	yyyy.mm.dd	2022.12.30
103	select convert(varchar, getdate(), 103)	dd/mm/yyyy	30/12/2022
104	select convert(varchar, getdate(), 104)	dd.mm.yyyy	30.12.2022
105	select convert(varchar, getdate(), 105)	dd-mm-yyyy	30-12-2022
106	select convert(varchar, getdate(), 106)	dd Mon yyyy	30 Dec 2022
107	select convert(varchar, getdate(), 107)	Mon dd, yyyy	Dec 30, 2022
110	select convert(varchar, getdate(), 110)	mm-dd-yyyy	12-30-2022
111	select convert(varchar, getdate(), 111)	yyyy/mm/dd	2022/12/30
112	select convert(varchar, getdate(), 112)	yyyymmdd	20221230
 	 	 	 
TIME ONLY FORMATS
8	select convert(varchar, getdate(), 8)	hh:mm:ss	00:38:54
14	select convert(varchar, getdate(), 14)	hh:mm:ss:nnn	00:38:54:840
24	select convert(varchar, getdate(), 24)	hh:mm:ss	00:38:54
108	select convert(varchar, getdate(), 108)	hh:mm:ss	00:38:54
114	select convert(varchar, getdate(), 114)	hh:mm:ss:nnn	00:38:54:840
 	 	 	 
DATE & TIME FORMATS
0	select convert(varchar, getdate(), 0)	Mon dd yyyy hh:mm AM/PM	Dec 30 2022 12:38AM
9	select convert(varchar, getdate(), 9)	Mon dd yyyy hh:mm:ss:nnn AM/PM	Dec 30 2022 12:38:54:840AM
13	select convert(varchar, getdate(), 13)	dd Mon yyyy hh:mm:ss:nnn AM/PM	30 Dec 2022 00:38:54:840AM
20	select convert(varchar, getdate(), 20)	yyyy-mm-dd hh:mm:ss	2022-12-30 00:38:54
21	select convert(varchar, getdate(), 21)	yyyy-mm-dd hh:mm:ss:nnn	2022-12-30 00:38:54.840
22	select convert(varchar, getdate(), 22)	mm/dd/yy hh:mm:ss AM/PM	12/30/22 12:38:54 AM
25	select convert(varchar, getdate(), 25)	yyyy-mm-dd hh:mm:ss:nnn	2022-12-30 00:38:54.840
26	select convert(varchar, getdate(), 26)	yyyy-dd-mm hh:mm:ss:nnn	2022-30-12 00:38:54.840
27	select convert(varchar, getdate(), 27)	mm-dd-yyyy hh:mm:ss:nnn	12-30-2022 00:38:54.840
28	select convert(varchar, getdate(), 28)	mm-yyyy-dd hh:mm:ss:nnn	12-2022-30 00:38:54.840
29	select convert(varchar, getdate(), 29)	dd-mm-yyyy hh:mm:ss:nnn	30-12-2022 00:38:54.840
30	select convert(varchar, getdate(), 30)	dd-yyyy-mm hh:mm:ss:nnn	30-2022-12 00:38:54.840
100	select convert(varchar, getdate(), 100)	Mon dd yyyy hh:mm AM/PM	Dec 30 2022 12:38AM
109	select convert(varchar, getdate(), 109)	Mon dd yyyy hh:mm:ss:nnn AM/PM	Dec 30 2022 12:38:54:840AM
113	select convert(varchar, getdate(), 113)	dd Mon yyyy hh:mm:ss:nnn	30 Dec 2022 00:38:54:840
120	select convert(varchar, getdate(), 120)	yyyy-mm-dd hh:mm:ss	2022-12-30 00:38:54
121	select convert(varchar, getdate(), 121)	yyyy-mm-dd hh:mm:ss:nnn	2022-12-30 00:38:54.840
126	select convert(varchar, getdate(), 126)	yyyy-mm-dd T hh:mm:ss:nnn	2022-12-30T00:38:54.840
127	select convert(varchar, getdate(), 127)	yyyy-mm-dd T hh:mm:ss:nnn	2022-12-30T00:38:54.840
 	 	 	 
ISLAMIC CALENDAR DATES
130	select convert(nvarchar, getdate(), 130)	dd mmm yyyy hh:mi:ss:nnn AM/PM	date output
131	select convert(nvarchar, getdate(), 131)	dd mmm yyyy hh:mi:ss:nnn AM/PM	10/12/1444 12:38:54:840AM


Format Date or Time without Dividing Characters
Format the date or time without dividing characters and concatenate the date and time string:

Sample statement	Format	Output
select replace(convert(varchar, getdate(),101),’/’,”)	mmddyyyy	12302022
select replace(convert(varchar, getdate(),101),’/’,”) + replace(convert(varchar,
getdate(),108),’:’,”)

DECLARE @counter INT = 0
DECLARE @date DATETIME = '2006-12-30 00:38:54.840'
CREATE TABLE #dateFormats (dateFormatOption int, dateOutput nvarchar(40))
WHILE (@counter <= 150 )
BEGIN
   BEGIN TRY
      INSERT INTO #dateFormats
      SELECT CONVERT(nvarchar, @counter), CONVERT(nvarchar,@date, @counter) 
      SET @counter = @counter + 1
   END TRY
   BEGIN CATCH;
      SET @counter = @counter + 1
      IF @counter >= 150
      BEGIN
         BREAK
      END
   END CATCH
END
SELECT * FROM #dateFormats


--SQL Date Format dd/mm/yyyy with SQL CONVERT

DECLARE @Datetime DATETIME;
SET @Datetime = GETDATE();
 
--dd/mm/yyyy with 4 DIGIT YEAR
SELECT CONVERT(VARCHAR(10), @Datetime, 103) CurrentDateFormattedAsText;
 
--dd/mm/yy with 2 DIGIT YEAR
SELECT CONVERT(VARCHAR(8), @Datetime,   3) CurrentDateFormattedAsText;

-- pull data from a database table
-- The date used for this example was January 25, 2013. 
--SELECT a datetime column as a string formatted dd/mm/yyyy (4 digit year)
SELECT TOP 3 CONVERT(CHAR(10), ExpectedDeliveryDate, 103) ExpectedDeliveryDateFormattedAsText
FROM Purchasing.PurchaseOrders
WHERE OrderDate < @Datetime;
 
--SELECT a datetime column as a string formatted dd/mm/yy (2 digit year)
SELECT TOP 3 CONVERT(CHAR(8), ExpectedDeliveryDate, 3) ExpectedDeliveryDateFormattedAsText
FROM Purchasing.PurchaseOrders
WHERE OrderDate < @Datetime;