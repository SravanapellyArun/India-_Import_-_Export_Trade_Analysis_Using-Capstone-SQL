-----------------------------******************CAPSTONE PROJECT USING SQL(Structured Query Language)****************----------------

 --1.--------------**************SELECT*****************--------------------
SELECT * FROM [Capstone_Projects].[dbo].[India_China]
SELECT * FROM [Capstone_Projects].[dbo].[India_Germany]
SELECT * FROM [Capstone_Projects].[dbo].[India_Japan]
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]
SELECT * FROM [Capstone_Projects].[dbo].[India_USA]

--DISTINCT: Unique Values of Column
SELECT DISTINCT Product_Category as Unique_products FROM [Capstone_Projects].dbo.India_China

--REQUIRED COLUMNS
SELECT Trade_ID,Trade_Date,Product_Name,Trade_Type,Total_Value_USD FROM [Capstone_Projects].dbo.India_China

--TOP():First 5 Rows only
SELECT top(5) * FROM [Capstone_Projects].[dbo].[India_China]




--2.--------------***********AGGREGATE FUNCTIONS  (COUNT, SUM, AVG, MIN, and MAX) using WHERE,GROUP BY ,HAVING BY & Order by************----------

SELECT * FROM [Capstone_Projects].[dbo].[India_China]
SELECT * FROM [Capstone_Projects].[dbo].[India_Germany]


--COUNT()
SELECT Transport_Mode,count(Trade_Type) as No_of_Import_India_China FROM [Capstone_Projects].[dbo].[India_China] where Trade_Type = 'Import' group by Transport_Mode
SELECT Transport_Mode,count(Trade_Type) as No_of_Export_India_China FROM [Capstone_Projects].[dbo].[India_China] where Trade_Type = 'Export' group by Transport_Mode

--SUM()
SELECT Trade_Date,Product_Category, SUM(Total_Value_USD) AS Total_value FROM [Capstone_Projects].[dbo].[India_China] group by Trade_Date,Product_Category ORDER BY Trade_Date ASC

--Avg()
SELECT Trade_Date,Product_Name, Avg(Unit_Price_USD) AS Average_value FROM [Capstone_Projects].[dbo].[India_China] group by Trade_Date,Product_Name HAVING  Avg(Unit_Price_USD) > '555' ORDER BY Trade_Date DESC

--MIN()
SELECT Indian_state, Min(Total_Value_USD) AS MIN_value FROM [Capstone_Projects].[dbo].[India_China] group by Indian_state

--MAX()
SELECT Indian_Port, Min(Total_Value_USD) AS MAX_value FROM [Capstone_Projects].[dbo].[India_China] group by Indian_Port

--GROUP BY
SELECT Indian_State,SUM(Quantity) as Total_Quantity FROM [Capstone_Projects].[dbo].[India_Germany]  group by Indian_State

--ORDER BY 
SELECT Trade_Date,Indian_State,SUM(Customs_Duty_USD) as Total_Customs_Duty_USD FROM [Capstone_Projects].[dbo].[India_Germany] group by Indian_State,Trade_Date  order by Trade_Date 




--3.----------------************Data Manipulation Language (DML) (INSERT,UPDATE,DELETE & DROP)***********--------------------

SELECT * FROM [Capstone_Projects].[dbo].[India_Japan]

--INSERT() : Insert New values into Table
INSERT INTO [Capstone_Projects].[dbo].[India_Japan] VALUES ('JAP0121','2025-04-22',19.00,'Fertilizers','Agriculture','Import','Japan',521,'Ton',690.6484,271807.25,'Sea','JNPT','Telangana',106.66015625)
SELECT * FROM [Capstone_Projects].[dbo].[India_Japan]

--UPDATE() : Updating the existing values in Table (Changing Transport_mode from 'SEA' to  'AIR'of Trade_ID = 'JAP0121' )
UPDATE [Capstone_Projects].[dbo].[India_Japan] set  Transport_Mode = 'Air'  where Trade_ID = 'JAP0121'
SELECT * FROM [Capstone_Projects].[dbo].[India_Japan]

--DELETE : Delete the specific rows by condition
DELETE from [Capstone_Projects].[dbo].[India_Japan] where Trade_ID = 'JAP0121'

--DROP : Drop the table from the Database
--Drop table  if exists [Capstone_Projects].[dbo].[India_Japan]  --(Don't Execute)




--4.---------------**************Temporary Tables using "INTO"  and "COMMON TABLE EXPRESSION" ************------------------*/

SELECT * FROM [Capstone_Projects].[dbo].[India_Germany]

--Create TEMP table based on required colums only
drop table if exists #T1
SELECT Trade_ID,Trade_Date,Product_Name,Unit_Price_USD,Total_Value_USD into #T1 FROM [Capstone_Projects].[dbo].[India_Germany]

--To see New table
select * from #T1

--CTE's 


--CTE's with joins

--Getting the total values of USD by all the contries by where condition
drop table if exists a1;
WITH a1  AS (
SELECT Trade_ID,Trade_Type,Total_Value_USD as I_china FROM [Capstone_Projects].[dbo].[India_China] where Product_Category = 'Energy'
),
b1 as (
SELECT Trade_ID,Trade_Type,Total_Value_USD as I_Germany FROM [Capstone_Projects].[dbo].[India_Germany] where Product_Category = 'Energy'
),
c1 as (
SELECT Trade_ID,Trade_Type,Total_Value_USD as I_Japan FROM [Capstone_Projects].[dbo].[India_Japan] where Product_Category = 'Energy'
),
d1 as (
SELECT Trade_ID,Trade_Type,Total_Value_USD as I_UAE FROM [Capstone_Projects].[dbo].[India_UAE] where Product_Category = 'Energy'
)
select aa.Trade_Type,aa.I_china,bb.I_Germany,cc.I_Japan,dd.I_UAE from a1 aa 

inner join b1 bb on aa.Trade_Type = bb.Trade_Type
inner join c1 cc on bb.Trade_Type = cc.Trade_Type
inner join d1 dd on cc.Trade_Type = dd.Trade_Type




--5.---------------*********** JOINS (INNER,LEFT,RIGHT,CROSS,FULL)  ***********---------------

--CROSS JOIN: No need of common coloum in both the table(NO need of Common column in both the  tables)
select top(5) C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,Sum(C.Total_Value_USD) as  India_China_Total_Value  from [Capstone_Projects].dbo.[India_China] C CROSS JOIN [Capstone_Projects].[dbo].[India_Germany] G  where G.Total_Value_USD > 1557.02001953125 group by C.Trade_ID,C.Product_Category,C.Product_Name,C.Total_Value_USD,G.Trade_ID,G.Product_Category,G.Product_Name

--INNER JOIN: Only rows with matching values in both tables.
select  C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type,Sum(C.Total_Value_USD) as  India_China_Total_Value  from [Capstone_Projects].dbo.[India_China] C inner JOIN [Capstone_Projects].[dbo].[India_Germany] G on G.Trade_Type = C.Trade_Type group by C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type

--LEFT JOIN:All the values of left table and which matchs with the right table will display
select  C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type,Sum(C.Total_Value_USD) as  India_China_Total_Value  from [Capstone_Projects].dbo.[India_China] C left JOIN [Capstone_Projects].[dbo].[India_Germany] G on G.Trade_Type = C.Trade_Type group by C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type

--RIGHT JOIN:All the values of Right table and which matchs with the right table will display
select  C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type,Sum(C.Total_Value_USD) as  India_China_Total_Value  from [Capstone_Projects].dbo.[India_China] C Right JOIN [Capstone_Projects].[dbo].[India_Germany] G on G.Trade_Type = C.Trade_Type group by C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type

--FULL JOIN:All the records from both the tables
select  C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type,Sum(C.Total_Value_USD) as  India_China_Total_Value  from [Capstone_Projects].dbo.[India_China] C FULL JOIN [Capstone_Projects].[dbo].[India_Germany] G on G.Trade_Type = C.Trade_Type group by C.Trade_ID,C.Product_Category,C.Product_Name,G.Trade_ID,G.Product_Category,G.Product_Name,G.Trade_Type, C.Trade_Type





--6.----------------************DATA DEFINATION LANGUAGE (CREATE,ALTER,DROP,RENAME,TRUNCATE)************---------------------

--New DATABASE & TABLE Creation(Which is not exists in SERVER and DATABASE)

--To Create Database in SERVER
--if DB_ID(N'DATABASENAME') is  NULL
--Begin
--Create DATABASE DATABASENAME
--END;

--use DATABASENAME
--GO

------To New table creation in Database
--if OBJECT_ID(N'Tablename') is  NULL
--Begin
--Create Table dbo.Tablename (Column_ID          INT            Primary key,
--                            Column_Name        Varchar(15)    NOT NULL,
--                            Column_Age         INT            NOT NULL,
--                            Column_Eligible    INT            check(Column_Eligible>18),
--                            Column_Attend      varchar(10)    default 'Absent',
--                            column_date        DATE           NOT NULL,
--                            column_time        TIME(0)        NOT NULL,
--                            column_price       DECIMAL(10,2)  NOT NULL,
--                            );


                           SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]

--ALTER()

--Add New column to existing table
Alter table [Capstone_Projects].[dbo].[India_UAE] add New_colum Nvarchar(50)
                       SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]

--Increase the size of Column
Alter table [Capstone_Projects].[dbo].[India_UAE] alter column Product_Name Nvarchar(500)
                           SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]

--Drop column from table 
Alter table [Capstone_Projects].[dbo].[India_UAE] drop column New_colum
                           SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]

--DROP

--Drop table if exists [Capstone_Projects].[dbo].[India_UAE] 

--RENAME
--EXEC sp_rename 'dbo.India_UAE' , 'dbo.India_UAE2'
--GO

--TRUNCATE:Remove the data of records and schema can be same
--TRUNCATE table [India_UAE] 




--7.---------------************ AND, OR, IN, BETWEEN, LIKE & NOT LIKE ***************--------------------

SELECT * FROM [Capstone_Projects].[dbo].[India_UAE]

--AND:Both the condition should be TRUE
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] WHERE Trade_Type = 'import' AND Total_Value_USD > 22325.759765625

--OR: Any one of the condition is True it's true
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode = 'SEA' OR Transport_Mode = 'Air'

--IN: checks whether a value matches any value in a specified list
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Indian_Port IN ('Mumbai','Kochi','Mundra')

--BETWEEN: Range of data 
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Trade_Date between '2025-04-30' and '2025-12-29'

--LIKE & NOT LIKE(Start with ,End with, Cotains letters, postion of letter, except letters )

--Start with letter 'S%'
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode like 'S%' 

--End  with letter '%d'
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode like '%d' 

--contains with letter '%an'
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode like '%an%' 

--Having Second letter "e"'_e%'
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode like '_e%'

--except Start with letter 'S%'
SELECT * FROM [Capstone_Projects].[dbo].[India_UAE] where Transport_Mode not  like 'S%' 




--8.------------------**************** CASE CONDITION *****************---------------------
SELECT * FROM [Capstone_Projects].[dbo].[India_China]

SELECT Trade_ID,Trade_Date,Trade_Type,Total_Value_USD,
CASE 
when Total_Value_USD >= 5555 then 'HIGH'
When Total_Value_USD between 3333 and 5554 then 'MEDIUM'
When Total_Value_USD <= 3333 then 'LOW'
END AS Level_of_revenu
FROM [Capstone_Projects].[dbo].[India_China]




--9.-----------------**************** WINDOWS FUNCTION ****************--------------------
SELECT * FROM [Capstone_Projects].[dbo].[India_Germany]

--DENSE_RANK(): is a SQL window function that assigns a rank to each row within a partition without leaving any gaps in the ranking sequence.
SELECT Trade_ID,Trade_Date,Trade_Type,Total_Value_USD,
DENSE_RANK() over (order by Total_Value_USD desc) as Dense_ranking
FROM [Capstone_Projects].[dbo].[India_Germany]


--10.---------------************* SUB QUARIES *************---------------------
 SELECT * FROM [Capstone_Projects].[dbo].[India_Germany]

 --Display the details where the Total_Value_USD is greater than its AVERAGE 
 SELECT Trade_ID,Trade_Date,Trade_Type,Total_Value_USD FROM [Capstone_Projects].[dbo].[India_Germany] WHERE Total_Value_USD > (SELECT AVG(Total_Value_USD)   FROM [Capstone_Projects].[dbo].[India_Germany])
 

--10.-------------------*************** DATE FUNCTIONS *******************--------------------
SELECT * FROM [Capstone_Projects].[dbo].[India_USA]


--Date & Time of System
Select getdate() as date_time

--get only date
select cast(getdate() as Date) as onlydate

--get only time 
select cast(getdate() as Time) as onlytime

--date and time of system
select SYSDATETIME()

--System UTC(Coordinated Universal Time) date and time 
select SYSUTCDATETIME()

--Get
select GETUTCDATE()


--Extract day,month,year from date
select month(Trade_Date) as Month_name,Year(Trade_Date) as Year_,Day(Trade_Date) as Day_ FROM [Capstone_Projects].[dbo].[India_USA]

--EXTRACT DAY,MONTH ,YEAR,WEEKDAY,DAYOFYEAR,QUATER, FRIOM THE GIVEN DATE  BY USING THE DATEPART

select Trade_Date ,
datepart(day,Trade_Date) as day_,
datepart(month,Trade_Date) as month_,
datepart(year,Trade_Date) as year_,
datepart(quarter,Trade_Date) as quarter_,
datepart(weekday,Trade_Date) as weekday_,
datepart(dayofyear,Trade_Date) as dayofyear_,
datepart(week,Trade_Date) as week_
FROM [Capstone_Projects].[dbo].[India_USA]


--Extract the name's of the date such as DAY,MONTH,YEAR & WEEKDAY 
select Trade_Date ,
datename(day,Trade_Date) as day_name,
datename(month,Trade_Date) as month_name,
datename(year,Trade_Date) as year_name,
datename(weekday,Trade_Date) as weekday_name
FROM [Capstone_Projects].[dbo].[India_USA]

--Adding and Substracting the day,months,years from the date based on the requirement
select Trade_Date ,
dateadd(day,10,Trade_Date) as after_10_days,
dateadd(day,-10,Trade_Date) as before_10_days,
dateadd(month,2,Trade_Date) as after_2_months,
dateadd(month,-2,Trade_Date) as befor_2_months,
dateadd(year,1,Trade_Date) as after_1_year,
dateadd(year,-1,Trade_Date) as before_1_year
FROM [Capstone_Projects].[dbo].[India_USA]

--DATEDIFF() to Know the difference between the  days ,months & years

select Trade_Date,
datediff(day,Trade_Date,getdate()) as diff_in_days,
datediff(MONTH,Trade_Date,getdate()) as diff_in_months,
datediff(year,Trade_Date,getdate()) as diff_in_years
FROM [Capstone_Projects].[dbo].[India_USA]

--EOMONTH()
Select Trade_Date,
Eomonth(Trade_Date) as month_end,
EOMONTH(Trade_Date,2) as after_2_months_end_date,
EOMONTH(Trade_Date,-3) as before_3_months_end_date
FROM [Capstone_Projects].[dbo].[India_USA]

--Datefromparts()

select Trade_Date,
DATEFROMPARTS(year(Trade_Date),month(Trade_Date),6) as day_start,
DATEFROMPARTS(year(Trade_Date),6,6) as Month_start,
DATEFROMPARTS(2000,6,6) as year_start
FROM [Capstone_Projects].[dbo].[India_USA]


--Format of dates
select Trade_Date,
format(cast(Trade_Date as date) , 'dd-mm-yyyy','en-IN') as f1,
format(cast(Trade_Date as date) , 'dd/mm/yyyy','en-IN') as f2,
format(cast(Trade_Date as date) , 'MMMM,ddd,yyyy','en-US') as f3,
format(cast(Trade_Date as date) , 'dd','en-US') as f4_days,
format(cast(Trade_Date as date) , 'yyyy-mm','en-IN') as f5
FROM [Capstone_Projects].[dbo].[India_USA]

--CONVERT A DATATYPE INTO DIFFERENT COUNTRY DATE FORMATE

Select Trade_Date,
CONVERT(VARCHAR(10),CAST(Trade_Date AS DATE),103) AS  INDIAN_FORMAT,
CONVERT(VARCHAR(10),CAST(Trade_Date AS DATE),101) AS  US_FORMAT,
CONVERT(VARCHAR(10),CAST(Trade_Date AS DATE),105) AS  DASH_FORMAT,
CONVERT(VARCHAR(10),CAST(Trade_Date AS DATE),23) AS  ISO_FORMAT
FROM [Capstone_Projects].[dbo].[India_USA]

--ISDATE :CHECKING THE VALID DATE OR INVALID DATE

SELECT ISDATE('20261204') AS VALIDDATE,
ISDATE('ARUNNNNN') AS INVALIDATE;

--TRY_CONVERT CONVERT THE STANDARD FORMATE INTO REVERSE ORDER

SELECT TRY_CONVERT(DATE,'31/01/2003',103) AS VALIDDATE,
TRY_CONVERT(DATE,'29/02/2003',103) AS NOTVALID_RETURN_NULL;









