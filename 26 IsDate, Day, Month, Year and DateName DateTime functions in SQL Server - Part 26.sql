USE MAHADEV

--IsDate, Day, Month, Year and DateName DateTime functions in SQL Server - Part 26

--ISDATE() - Checks if the given value, is a valid date, time, or datetime. Returns 1 for success, 0 for failure.

--Examples:

Select ISDATE('PRAGIM') -- returns 0
Select ISDATE(Getdate()) -- returns 1
Select ISDATE('2012-08-31 21:02:04.167') -- returns 1

--Note: For datetime2 values, IsDate returns ZERO.

--Example:

Select ISDATE('2012-09-01 11:34:21.1918447') -- returns 0.

--Day() - Returns the 'Day number of the Month' of the given date

--Examples:

Select DAY(GETDATE()) -- Returns the day number of the month, based on current system datetime.
Select DAY('01/31/2012') -- Returns 31

--Month() - Returns the 'Month number of the year' of the given date

--Examples:

Select Month(GETDATE()) -- Returns the Month number of the year, based on the current system date and time
Select Month('01/31/2012') -- Returns 1

--Year() - Returns the 'Year number' of the given date

--Examples:

Select Year(GETDATE()) -- Returns the year number, based on the current system date
Select Year('01/31/2012') -- Returns 2012

--DateName(DatePart, Date) - 
--Returns a string, that represents a part of the given date. 
--This functions takes 2 parameters. The first parameter 'DatePart' specifies, the part of the date, we want. 
--The second parameter, is the actual date, from which we want the part of the Date.

--Valid Datepart parameter values
 

--Examples:


DatePart			Abbreviation
year				УУ, УУУУ
quarter				qq, q
month				mm, m
dayofyear			dy, y
day					dd, d
week				wk, ww
weekday				dw
hour				hh
minute				mi, n
second				SS, S
millisecond			ms
microsecond			mcs
nanosecond			ns
TZoffset			tz

SELECT DATENAME(dw, '2024-09-15')
Select DATENAME(Day, '2012-09-30 12:43:46.837') -- Returns 30
Select DATENAME(WEEKDAY, '2012-09-30 12:43:46.837') -- Returns Sunday
Select DATENAME(MONTH, '2012-09-30 12:43:46.837') -- Returns September

SELECT DATENAME(YY, '2024-09-15')--YEAR
SELECT DATENAME(YYYY, '2024-09-15')--YEAR
SELECT DATENAME(Q, '2024-09-15')--QUATER
SELECT DATENAME(QQ, '2024-09-15')--QUATER
SELECT DATENAME(M, '2024-09-15')--MONTH
SELECT DATENAME(MM, '2024-09-15')--MONTH
SELECT DATENAME(Y, '2024-09-15')--DAYOFYEAR
SELECT DATENAME(DY, '2024-09-15')--DAYOFYEAR
SELECT DATENAME(D, '2024-09-15')--DAY
SELECT DATENAME(DD, '2024-09-15')--DAY
SELECT DATENAME(WK, '2024-09-15')--WEEK
SELECT DATENAME(WW, '2024-09-15')--WEAK
SELECT DATENAME(DW, '2024-09-15')--WEAKDAY
SELECT DATENAME(HH, '2024-09-15')--HOUR
SELECT DATENAME(MI, '2024-09-15')--MINUTE
SELECT DATENAME(N, '2024-09-15')--MINUTE
SELECT DATENAME(S, '2024-09-15')--SECOND
SELECT DATENAME(SS, '2024-09-15')--SECOND
SELECT DATENAME(MS, '2024-09-15')--MILLISECOND
SELECT DATENAME(MCS, '2024-09-15')--MICROSECOND
SELECT DATENAME(NS, '2024-09-15')--NANOSECOND
SELECT DATENAME(TZ, '2024-09-15')--TZOFFSET


--A simple practical example using some of these DateTime functions. Consider the table tblEmployees.

CREATE TABLE [tblDateTime2]
(
ID INT PRIMARY KEY,
NAME VARCHAR(50),
DATEOFBIRTH [datetime]
)

INSERT INTO tblDateTime2 VALUES
(1, 'Sam', '1980-12-30 00:00:00.000'),
(2, 'Pam', '1982-09-01 12:02:36.260'),
(3, 'John', '1985-08-22 12:03:30.370'),
(4, 'Sara', '1979-11-29 12:59:30.670')

SELECT * FROM tblDateTime2

DROP TABLE tblDateTime2

--Write a query, which returns Name, DateOfBirth, Day, MonthNumber, MonthName, and Year as shown below.
 
--Query:

Select Name, DateOfBirth, DateName(WEEKDAY,DateOfBirth) as [Day], 
            Month(DateOfBirth) as MonthNumber, 
            DateName(MONTH, DateOfBirth) as [MonthName],
            Year(DateOfBirth) as [Year]
From   tblDateTime2


OUTPUT :

Name		DateOfBirth					Day			MonthNumber			MonthName		Year
Sam			1980-12-30 00:00:00.000		Tuesday		12					December		1980
Pam			1982-09-01 12:02:36.260		Wednesday	9					September		1982
John		1985-08-22 12:03:30.370		Thursday	8					August			1985
Sara		1979-11-29 12:59:30.670		Thursday	11					November		1979