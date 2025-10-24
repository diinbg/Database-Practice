-- COMMENT

/*
1
2
3
*/

--|___________________________________________|________________________________|
--|          DDL  'структура'                 |          DML (записи)          |
--|___________________________________________|________________________________|
--|1. CREATE   DATABASE   име_бд              |                                |
--|2. CREATE   TABLE      име_таблица (...)   |  INSERT INTO име_таблица()     |
--|3. CREATE   VIEW       име_изглед as....   |  VALUES()                      |
--|___________________________________________|________________________________|
--|ALTER TABLE име_таблица                    |                                |
--|      1. ADD              име_колона ...   |  UPDATE име_таблица            |
--|      2. ALTER COLUMN     име_колона ...   |  SET    колона = нова_стойност |
--|      3. DROP  COLUMN     име_колона       |  WHERE  колона = ...           |
--|      4. add/DROP     CONSTRAINT име_огр.  |                                |
--|___________________________________________|________________________________|
--|1. DROP   DATABASE   име_бд                |                                |
--|2. DROP   TABLE      име_таблица           |   DELETE FROM име_таблица      |
--|3. DROP   VIEW       име_изглед            |   WHERE       колона = ...     |   
--|___________________________________________|________________________________|

-----------------------------------------------------------------------------------------
--------------------------DDL: CREATE / ALTER /DROP-------------------------------------- 
-----------------------------------------------------------------------------------------
--DDL: 1. CREATE 

CREATE DATABASE SI_DB 
GO  -- РАЗДЕЛИТЕЛ НА ЗАЯВКИ, ПОДОБНО НА ; 
USE SI_DB 
GO

CREATE TABLE STUDENTS
(
    F_NUM CHAR(3) NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    PHONE VARCHAR(15) --NULL IS BY DEFAULT 
)

--DDL: 2. ALTER
--ADD COLUMN
ALTER TABLE STUDENTS
ADD [ADDRESS] VARCHAR(40) NOT NULL

--ALTER COLUMN
ALTER TABLE STUDENTS
ALTER COLUMN [ADDRESS] VARCHAR(100)

--DROP COLUMN
ALTER TABLE STUDENTS
DROP COLUMN [ADDRESS] 

--ADD CONSTRAINT
ALTER TABLE STUDENTS
ADD CONSTRAINT PK_STUDENTS
    PRIMARY KEY(F_NUM)

--DROP CONSTRAINT 
ALTER TABLE STUDENTS
DROP CONSTRAINT PK_STUDENTS

/*
PRIMARY KEY - ЦЯЛОСТНОСТ НА ДАННИТЕ; 
            - УНИКАЛНА КОЛОНА;
            - NOT NULL;
FOREIGN KEY - ЦЯЛОСТНОСТ НА ВРЪЗКИТЕ;
            - МОЖЕ ДА БЪДЕ NULLABLE;
ALTERNATIVE KEY/ UNIQUE 
            - УНИКАЛНА КОЛОНА;
            - МОЖЕ ДА БЪДЕ NULLABLE;
IDENTITY(1,1) - АВТОМАТИЧНО ВЪВЕЖДАНЕ НА СТ-ТИ;
DEFAULT - С-Т ПО ПОДРАЗБИРАНЕ;
CHECK(COLUMN IN (1,4, 5...)) - ДОП. СТ-ТИ.
*/

--DDL: 3. DROP
DROP TABLE STUDENTS

--ИЗЛИЗАМЕ ОТ НЕЯ, ЗА ДА Я ИЗТРИЕМ:
USE MASTER
GO
DROP DATABASE SI_DB
GO
-----------------------------------------------------------------------------------------
---------------------------DML: INSERT / UPDATE / DELETE---------------------------------
-----------------------------------------------------------------------------------------
CREATE DATABASE SI_DB 
GO  -- РАЗДЕЛИТЕЛ НА ЗАЯВКИ, ПОДОБНО НА ; 
USE SI_DB 
GO

CREATE TABLE STUDENTS
(
    F_NUM CHAR(3) NOT NULL 
        /*CONSTRAINT PK_STUDENTS*/ PRIMARY KEY,
    NAME VARCHAR(50) NOT NULL,
    PHONE VARCHAR(15), --NULL IS BY DEFAULT 
    GENDER CHAR(1) DEFAULT '-'
        CHECK(GENDER IN('F', 'M', '-', NULL)),
    EMAIL VARCHAR(50) NOT NULL UNIQUE -- ALTERNATIVE KEY 
)

--DML: 1. INSERT 
--1 
INSERT INTO STUDENTS(F_NUM, NAME, EMAIL)
VALUES('001', 'Martin', 'm@abv.bg')

SELECT * FROM STUDENTS

--2
INSERT INTO STUDENTS --ALL COLUMNS
VALUES('002', 'Angel', NULL, 'M', 'aa@gmail.com'),
    ('003', 'Gergana', NULL, 'F', 'geer@gmail.com'),
    ('004', 'Denis', '0899955657', DEFAULT, 'deni@gmail.com'),
    ('005', 'Pepi', '08967867767', 'F', 'pepi@gmail.com')

SELECT * FROM STUDENTS

--DML: 2. UPDATE 
UPDATE STUDENTS
SET PHONE = '+359 8667 767', GENDER = 'M'
WHERE F_NUM = '001' AND NAME ='MARTIN'

--DML: 3. DELETE 
DELETE FROM STUDENTS
WHERE F_NUM = '002'

SELECT * FROM STUDENTS

--DML: 4. SELECT 
/*
SELECT   COLUMN1, COUNT(COLUMN2) BROI, COLUMN3
FROM     TABLE 
WHERE    CONDITION1 AND .... != avg/min/max/sum/count() 
GROUP BY COLUMN1, COLUMN3
HAVING   COUNT(COLUMN2) > 4
ORDER BY BROI ASC/DESC 
*/

SELECT * FROM STUDENTS
WHERE PHONE IS NULL

SELECT * FROM STUDENTS
WHERE F_NUM > '003'

SELECT * FROM STUDENTS
WHERE PHONE LIKE '08%'  --WILDCARDS _ %

SELECT COUNT(F_NUM), GENDER
FROM STUDENTS
GROUP BY GENDER
HAVING COUNT(F_NUM)>1

SELECT * FROM STUDENTS
ORDER BY NAME DESC--, EMAIL ASC


--Задача 2-1. 
--Да се създаде база от данни с име TESTDB.
CREATE DATABASE TESTDB
GO
USE TESTDB
GO
 
--Задача 2-2. 
--Да се създаде таблица в тази база данни с име COUNTRIES 
--и следните колони:
--country_code – с тип char(3);
--name – тип varchar(40);
--population – тип int.
 CREATE TABLE COUNTRIES
 (
    country_code char(3),
    name varchar(40),
    population int
 )

--Задача 2-3. 
--Да се добави нов атрибут в таблицата COUNTRIES 
--с име phone_code, което да съдържа цели числа до 3 цифри.
 ALTER TABLE COUNTRIES
 ADD phone_code NUMERIC(3)

--Задача 2-4. 
--Да се добави ред в таблицата COUNTRIES със следните данни:
--country_code: BGR;
--name: Bulgaria;
--population: 7500000;
--phone_code: 359.
 INSERT INTO COUNTRIES
 --(country_code, name, population, phone_code)
 VALUES('BGR','Bulgaria',7500000, '359')

--Зад. 2-5. Да се промени населението на България на 6 млн.
UPDATE  COUNTRIES
SET population = 6000000
WHERE country_code = 'BGR'

--Задача 2-6. Да се изтрият всички редове в COUNTRIES.
 DELETE FROM COUNTRIES

--Задача 2-7. Да се изтрие таблицата COUNTRIES.
 DROP TABLE COUNTRIES

--Задача 2-8. Да се изтрие базата данни TESTDB.
USE MASTER 
GO
DROP DATABASE TESTDB
GO


----------------------------------------------------------------------
--1. Функции за преобразуване на типове
----------------------------------------------------------------------
--Пояснение към примерите:
    -- expression – валиден израз, резултатът от който да бъде преобразуван;
    -- string_value - nvarchar(4000) стойност, представяща форматираната стойност, която
    --да бъде преобразувана;
    -- data_type – тип, към който се прави преобразуване;
    -- length – опционен параметър за символните типове данни (низове);
    -- style – стил, използван при преобразуване на дати в низове;
    -- culture – опционен низ, който идентифицира как стойността на string_value да бъде форматирана.
 
----------CAST (expression AS data_type [ ( length ) ]) ;
-- преобразува стойност (от който и да е тип) в специфициран тип 
SELECT CAST(10.3496847 AS money)

--(19,4)

 
----------CONVERT (data_type [ ( length ) ] , expression [ , style])
-- преобразува стойност (от който и да е тип) в специфициран тип 

select getdate() --'2025-09-21' 

SELECT CONVERT(varchar, GETDATE(), 103)  -- '21/09/2025'
SELECT CONVERT(datetime, '2019-08-25', 105) -- out-of-range value.
SELECT CONVERT(datetime, '2019-25-08', 105)
 
----------PARSE (string_value AS data_type [ USING culture ])
-- връща резултата от израз, преведен в искания тип данни           
SELECT PARSE('08/17/2019' AS datetime2) AS Result;
SELECT PARSE('Saturday, 17 August 2019' AS date USING 'en-US') AS Result;
SELECT PARSE('Sat, 17 August 2019' AS date USING 'en-US') AS Result;
 
------------TRY_CAST (expression AS data_type [ ( length ) ])
--връща стойност, подадена към посочения тип данни, ако промяната успее; в противен случай връща null
SELECT TRY_CAST('08/17/2019' AS date);
SELECT TRY_CAST('08/17/2019 09:54:45' AS date) AS Result;
SELECT TRY_CAST('08/17/2019 09:54:45' AS datetime) AS Result;
SELECT TRY_CAST('08/17/2019 09:54:45' AS datetime2) AS Result;
 
------------TRY_CONVERT (data_type [ ( length ) ], expression [, style ])
--връща стойност, подадена към посочения тип данни, ако промяната успеe; в противен случай връща null.
SELECT TRY_CONVERT(VARCHAR(15),'08/17/2019',101);
SELECT TRY_CONVERT(date, '08/17/2019') AS Result;
SELECT TRY_CONVERT(date, '08/17/2019 10:05:20') AS Result;
SELECT TRY_CONVERT(datetime, '08/17/2019 10:05:20') AS Result;
SELECT TRY_CONVERT(datetime2, '08/17/2019 10:05:20') AS Result;
 
------------TRY_PARSE (string_value AS data_type [ USING culture ]) 
--преобразува израз от string към date/time и number types
SELECT TRY_PARSE('08/17/2019' AS date USING 'en-us');
SELECT TRY_PARSE('08/17/2019 10:18:10 AM' AS date USING 'en-us');
 
SELECT TRY_PARSE('08/17/2019 10:18:10 AM' AS datetime USING 'en-us');
SELECT TRY_PARSE('08/17/2019 10:18:10 AM' AS datetime2 USING 'en-us');
 
----------------------------------------------------------------------
--2. Функции за дата
----------------------------------------------------------------------
------------CURRENT_TIMESTAMP – връща системната дата на сървъра в тип DATETIME;
SELECT CURRENT_TIMESTAMP AS current_date_time;
SELECT CONVERT(char(25), CURRENT_TIMESTAMP) as System_date;
 
------------GETUTCDATE() – връща текущото UTC време, изчислява се от 
--операционната система, на която работи сървъра, в тип DATETIME;
select getutcdate() as System_date;
 
------------GETDATE() – връща системната дата на сървъра в тип DATETIME;
select getdate()
 
------------SYSDATETIME() – връща системната дата на сървъра в тип DATETIME2;
SELECT CONVERT (date, SYSDATETIME()) as Date,
       CONVERT (time, SYSDATETIME()) as Time,
       SYSDATETIME() as SysDateTime;
 
------------SYSUTCDATETIME() – връща текущото UTC време на сървъра в тип DATETIME2;
SELECT CONVERT (date, SYSUTCDATETIME()) as Date,
        CONVERT (time, SYSUTCDATETIME()) as Time,
        SYSDATETIME() as SysDateTime,
        SYSUTCDATETIME() as SysUtcDateTime
 
------------SYSDATETIMEOFFSET() – връща системната дата и часовия пояс на сървъра в тип DATETIMEOFFSET;
SELECT CONVERT (date, SYSDATETIMEOFFSET()) as Date,
        CONVERT (time, SYSDATETIMEOFFSET()) as Time,
        SYSDATETIMEOFFSET() as SysDateTimeOffSet;

        --2025-09-21 11:00:18.4592835 +03:00
 
------------DATEADD (datepart, number, date) – връща дата, образувана чрез добавяне към
--датата date, number на брой части datepart;
SELECT DATEADD(year, 1, '2020/08/25') AS DateAdd
 
--DATEDIFF (datepart , startdate , enddate) – връща число, разликата в части от вид
--datepart, между две дати;
SELECT DATEDIFF(MONTH, '2019/08/25', '2018/08/25') AS DateDiff
 
--DATEDIFF_BIG (datepart, startdate, enddate) – връща число, разликата в части от вид
--datepart, между две дати, като върнатото число е от тип BIGINT;
SELECT DATEDIFF_BIG(year,        '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(quarter,     '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(month,       '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(dayofyear,   '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(day,         '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(week,        '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(hour,        '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(minute,      '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(second,      '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
SELECT DATEDIFF_BIG(millisecond, '2005-12-31 23:59:59.9999999', '2006-01-01 00:00:00.0000000');
 
/*DATENAME (datepart, date) – връща като низ съдържанието на конкретна част от
дата. Напр. February, ако месеца в date е февруари и datepart е mm;*/
SELECT DATENAME(month, '2017/08/25') AS DatePartString
 
/*DATEPART (datepart, date) – връща като число съдържанието на конкретна част от
дата. Напр. 2, ако месеца в date е февруари и datepart е mm;*/
SELECT DATEPART(year, '2017/08/25') AS DatePartInt
 
--DAY (date) – връща като число ден от определена дата;
SELECT DAY('2014-02-22') as Day_1,
        DAY('2014-02-22 08:23:49.1234567 +07:10') as Day_2,
        DAY(SYSDATETIME()) as Day_3;
 
--MONTH (date) – връща като число месец от определена дата;
SELECT MONTH('2014-03-01') as Month_1,
        MONTH('2014-03-01 08:38:49.1234567 +07:10') as Month_2,
        MONTH(SYSDATETIME()) as Month_3;
 
--YEAR (date) – връща като число година от определена дата.
SELECT YEAR('2014-03-01') as Result_1,
        YEAR('2014-03-01 17:01:25.1234567 +07:10') as Result_2,
        YEAR(SYSDATETIME()) as Result_3;
 
----------------------------------------------------------------------------------------------------
--3. Математически функции
----------------------------------------------------------------------------------------------------
--ABS (numeric_expression) – връща абсолютна стойност, променя отрицателните
--стойности в положителни стойности;
SELECT Abs(-243.5) AS AbsNum;
 
--DEGREES (numeric_expression) – връща съответния ъгъл в градуси, по зададени
--радиани;
SELECT DEGREES(1.5);
 
--RAND ([seed]) – генератор на случайни числа между 0 и 1 или цяло ако е указано
--цялото число seed;
SELECT RAND()
 
--ROUND (numeric_expression, length [, function]) – връща числова стойност,
--закръглена до определена дължина или точност;
SELECT ROUND(235.415, 2) AS RoundValue;
 
--SQRT (float_expression) – връща корен квадратен на зададеното число;
SELECT SQRT(121);
 
--PI() – връща стойността на числото Пи.
SELECT pi() as [Pi number]
 
--SQUARE (float_expression) – връща квадрат на посочената стойност;
SELECT SQUARE(11);
 
--POWER (float_expression , y) – връща стойността на посоченото число на посочената
--степен;
SELECT POWER(4, 2)
 
----------------------------------------------------------------------------------------------------
--4. Функции за работа с низове
----------------------------------------------------------------------------------------------------
 
--CONCAT (string_value1, string_value2 [, string_valueN])
-- – връща низ, който е резултат от конкатенацията
-- или сливането на два или повече низа;
SELECT 'Ivan' +' '+'Asenov' AS FullName;

SELECT CONCAT ('Ivan', ' ','Asenov') AS FullName;


--LEN (string_expression) – връща броя символи в низа;
 
--LTRIM (character_expression) – премахва интервалите в началото на низа;
SELECT LTRIM('          Four spaces are after the period in this sentence.            ') + 'Next string.'
--RTRIM (character_expression) – премахва интервалите в края на низа;
SELECT RTRIM('          Four spaces are after the period in this sentence.            ') + 'Next string.'
--TRIM(character_expression) – премахва интервалите в началото и края на низа;
SELECT TRIM('          Four spaces are after the period in this sentence.            ') + 'Next string.'
 
--REPLACE (string_expression, string_pattern , string_replacement) – заменя всички
--съвпадения на определен низ с друг низ;
SELECT REPLACE('abcD','abc','3');
 
--REVERSE (character_expression) – обръща низа;
SELECT REVERSE('SQL Tutorial')
 
--SUBSTRING (expression, start, length) – връща част от символен или бинарен израз;
SELECT SUBSTRING('SQL Tutorial', 2, 3) AS ExtractString
 
--LOWER (character_expression) – връща низа, като преобразува главните букви в малки;
SELECT LOWER('SQL Tutorial is FUN!')
--UPPER (character_expression) – връща низа, като преобразува малките букви в главни;
SELECT UPPER('SQL Tutorial is FUN!')
 
----------------------------------------------------------------------------------------------------
--5.    Системни функции
----------------------------------------------------------------------------------------------------
--ISNULL (expression, replacement) – ако параметърът expression бъде изчислен до
--NULL, той се заменя от израза replacement;
SELECT ISNULL(NULL, '-');
SELECT coalesce(NULL, 'W3Schools.com');
 
--ISNUMERIC (expression) – връща 1, ако изразът се изчислява до числов тип, и 0 - в противен случай;
SELECT ISNUMERIC(4567);
 
--IIF (boolean_expression, true_value, false_value) – изчислява първия аргумент и връща
--втория аргумент, ако първият аргумент е true, в противен случай връща втория аргумент;
SELECT IIF(500<1000, 'YES', 'NO');
 
--HOST_NAME() – връща името на работната станция;
--select HOST_NAME() as Host_name;
 
--HOST_ID() – връща идентификатора на работната станция. Идентификационният
--номер на работната станция е идентификационният номер на процеса (PID) на
--приложението на клиентския компютър, който се свързва към SQL Server.
--select HOST_ID() as Host_number;
 
----любознателните могат да намерят още примери тук: tsql.info;  w3schools.com



---------------------------------------------------------------
-----------------------TRADECOMPANY ---------------------------
---------------------------------------------------------------
CREATE DATABASE TRADE_DB
GO 
USE TRADE_DB
GO

--ПРОМЯНА НА КОЛАЦИЯ ДО КИРИЛИЦА:
ALTER DATABASE TRADE_DB  COLLATE CYRILLIC_GENERAL_CI_AS;


CREATE TABLE REGIONS
(
    REGION_ID SMALLINT /*NOT NULL*/ PRIMARY KEY IDENTITY(1,1),
    NAME VARCHAR(25) NOT NULL UNIQUE
)

CREATE TABLE COUNTRIES
(
    COUNTRY_ID CHAR(2) PRIMARY KEY,/*INLINE CONSTR SYNTAX*/
    NAME VARCHAR(40) NOT NULL,
    REGION_ID SMALLINT 

    /*OUT OF LINE CONSTR SYNTAX*/
    CONSTRAINT FK_COUNTRIES_REGIONS
        FOREIGN KEY(REGION_ID)  REFERENCES REGIONS(REGION_ID)
)

CREATE TABLE CUSTOMERS
(
    CUSTOMER_ID NUMERIC(6) PRIMARY KEY,
    COUNTRY_ID CHAR(2) NOT NULL REFERENCES COUNTRIES,
    FNAME VARCHAR(20) NOT NULL,
    LNAME VARCHAR(20) NOT NULL,
    ADDRESS TEXT ,
    EMAIL VARCHAR(30) ,
    GENDER CHAR(1) DEFAULT 'M'
        CHECK(GENDER IN ('F','M', NULL))
)
CREATE TABLE JOBS
(
    JOB_ID VARCHAR(10) PRIMARY KEY,
    JOB_TITLE VARCHAR(35) NOT NULL,
    MIN_SALARY NUMERIC(6),
    MAX_SALARY NUMERIC(6)
)

CREATE TABLE EMPLOYEES
(
    EMPLOYEE_ID INT PRIMARY KEY,
    FNAME VARCHAR(20) NOT NULL,
    LNAME VARCHAR(25) NOT NULL,
    EMAIL VARCHAR(40) NOT NULL UNIQUE,
    PHONE VARCHAR(20) ,
    HIRE_DATE DATETIME NOT NULL,
    SALARY NUMERIC(8,2) NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL REFERENCES JOBS,
    MANAGER_ID INT 
        REFERENCES EMPLOYEES(EMPLOYEE_ID),
    DEPARTMENT_ID INT --AFTER CREATE OF DEPT. TABLE
)

CREATE TABLE DEPARTMENTS
(
    DEPARTMENT_ID INT PRIMARY KEY,
    NAME VARCHAR(30) NOT NULL,
    MANAGER_ID INT 
        REFERENCES EMPLOYEES(EMPLOYEE_ID),
    COUNTRY_ID CHAR(2) NOT NULL 
        REFERENCES COUNTRIES,
    CITY VARCHAR(30) NOT NULL,
    STATE VARCHAR(25) ,
    ADDRESS VARCHAR(40) ,
    POSTAL_CODE VARCHAR(12)
)

ALTER TABLE EMPLOYEES
ADD CONSTRAINT FK_EMP_DEPT 
FOREIGN KEY(DEPARTMENT_ID) REFERENCES DEPARTMENTS

CREATE TABLE PRODUCTS
(
    PRODUCT_ID INT PRIMARY KEY,
    NAME VARCHAR(70) NOT NULL,
    PRICE NUMERIC(8,2) NOT NULL,
    DESCR VARCHAR(2000)
)

CREATE TABLE ORDERS
(
    ORDER_ID INT PRIMARY KEY,
    ORDER_DATE DATETIME NOT NULL,
    CUSTOMER_ID NUMERIC(6) NOT NULL
        REFERENCES CUSTOMERS,
    EMPLOYEE_ID INT NOT NULL
        REFERENCES EMPLOYEES,
    SHIP_ADDRESS VARCHAR(150) 
)

--M:M - MAPPING TABLE
CREATE TABLE ORDER_ITEMS
(
    ORDER_ID INT REFERENCES ORDERS ON UPDATE CASCADE
                                   ON DELETE CASCADE,
    PRODUCT_ID INTEGER REFERENCES PRODUCTS,
    --СЪСТАВЕН/КОМПОСИТЕН PK:
    PRIMARY KEY(ORDER_ID,PRODUCT_ID),
    UNIT_PRICE NUMERIC(8,2) NOT NULL,
    QUANTITY NUMERIC(8) NOT NULL
)

--Демо: 
--Въведи по един запис във всяка от таблиците
INSERT INTO REGIONS(NAME)
VALUES('Източна Европа')

SELECT * FROM REGIONS

-- > REGION_ID =1

INSERT INTO COUNTRIES(COUNTRY_ID, NAME, REGION_ID)
VALUES('BG', 'БЪЛГАРИЯ', 1)

INSERT INTO CUSTOMERS
VALUES(1, 'BG', 'Илиян','Иванов', 'ЖК Тракия, Плд.', 'yan@abv.bg', 'M')

INSERT INTO JOBS
VALUES('QA', 'Спец. тестване', 5000,15000)

INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FNAME, LNAME, EMAIL,  HIRE_DATE, SALARY, JOB_ID)
VALUES(1, 'Божидара','Георгиева', 'dar@gmail.com', '2017-03-09', 6000, 'QA')

--DATE FORMAT: 'YYYY-MM-DD'

INSERT INTO DEPARTMENTS (DEPARTMENT_ID, NAME, COUNTRY_ID, CITY)
VALUES(70, 'QA ОТДЕЛ', 'BG', 'Лом')

INSERT INTO PRODUCTS (PRODUCT_ID, NAME, PRICE)
VALUES(1, 'Лаптоп LENOVO YOGA', 3678.98)

INSERT INTO ORDERS (ORDER_ID, ORDER_DATE, CUSTOMER_ID, EMPLOYEE_ID, SHIP_ADDRESS)
VALUES(1000, GETDATE(), 1, 1, 'офис Спиди #2')

INSERT INTO ORDER_ITEMS
VALUES(1000, 1, 3600, 10)

--Демо: 
--Промяна на заплата на служител ID=1:
SELECT * FROM EMPLOYEES

UPDATE EMPLOYEES
SET SALARY = SALARY+700
WHERE EMPLOYEE_ID = 1

--Демо: 
--Поръчка 1000 е анулирана - изтрий реда и от таблицата ORDERS:

/*ПРИ ЛИПСА НА ON DELETE CASCADE:
ПЪРВО --> DELETE FROM ORDER_ITEMS*/

DELETE FROM ORDERS
WHERE ORDER_ID = 1000

SELECT * FROM ORDERS
SELECT * FROM ORDER_ITEMS

/*Задача 3-1. 
Да се изтрият всички редове от всички таблици в 
базата от данни, след което да
се въведат данните чрез командите от 
inserts_mssql.sql файла. */
DELETE FROM ORDERS
DELETE FROM EMPLOYEES
DELETE FROM JOBS
DELETE FROM DEPARTMENTS
DELETE FROM PRODUCTS
DELETE FROM CUSTOMERS
DELETE FROM COUNTRIES
DELETE FROM REGIONS
 
/*Задача 3-2. 
Да се увеличи количеството с 2 броя на продукт с идентификатор 2254 в 
поръчка с идентификатор 2354.*/
SELECT * FROM ORDER_ITEMS
WHERE PRODUCT_ID = 2254 AND ORDER_ID = 2354

UPDATE ORDER_ITEMS
SET QUANTITY = QUANTITY+2
WHERE PRODUCT_ID = 2254 AND ORDER_ID = 2354

--Задача 3-3.
--Да се изтрие служител с идентификатор 183.
DELETE FROM EMPLOYEES
WHERE EMPLOYEE_ID = 183

-------------------------------------------------------------------------------------------
--Пример 4-1. 
--Да се изведат имената, датите на назначаване и заплатите на всички служители.
SELECT FNAME,LNAME, HIRE_DATE, SALARY
FROM EMPLOYEES

SELECT FNAME +' '+ LNAME AS NAME, HIRE_DATE, SALARY
FROM EMPLOYEES

/*Пример 4-2.
Да се изведат всички данни за продуктите, с цена по-голяма от 2000. 
Резултатът нека бъде подреден по цена на продукт възходящо.*/
SELECT * 
FROM PRODUCTS
WHERE PRICE>2000
ORDER BY PRICE ASC

--Пример 4-3.
--Да се изведе броя на всички служители.

--COUNT()
--1
SELECT COUNT(*) AS 'броя на всички служители'
FROM EMPLOYEES 
--2
SELECT COUNT(EMPLOYEE_ID) AS 'броя на всички служители'
FROM EMPLOYEES 


--Пример 4-4. 
--Да се изведе броя служители, групирани по отдела, в който работят.
SELECT COUNT(EMPLOYEE_ID) AS 'броя на всички служители', DEPARTMENT_ID
FROM EMPLOYEES 
GROUP BY DEPARTMENT_ID

-------------------------------------------------------------------------------------------
--Задача 4-1. 
--Да се изведат имената, заплатите и идентификаторите на длъжностите на
--служителите, работещи в отдели 50 или 80.
--Резултатът да е подреден по фамилия на служител във възходящ ред.
SELECT FNAME,LNAME, SALARY, JOB_ID
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 50 OR DEPARTMENT_ID = 80
ORDER BY LNAME ASC

--Задача 4-2. 
--Да се изведат общата сума на заплатите и броя служители в отдел 60.
SELECT SUM(SALARY)        AS'обща сума заплати', 
       COUNT(EMPLOYEE_ID) AS 'броя служители'
  FROM EMPLOYEES
WHERE DEPARTMENT_ID = 60

--Задача 4-3. 
--За всички поръчки да се изведат идентификатор на поръчка и обща стойност на
--поръчката. Резултатът да е подреден по стойност на поръчката в низходящ ред.
SELECT SUM(QUANTITY*UNIT_PRICE) AS TOTAL, ORDER_ID
FROM ORDER_ITEMS
GROUP BY ORDER_ID
ORDER BY TOTAL DESC
--ORDER BY SUM(QUANTITY*UNIT_PRICE) DESC
--ORDER BY 1 DESC



-------------------------------------------------------------------------------------------
-------------------------------------Set operators-----------------------------------------
--Условия:
--Броят на колоните във всички заявки трябва да бъде еднакъв;
--Колоните трябва да бъдат от съвместими типове от данни.

---------------------------------------UNION ----------------------------------------------
/*	Резултатни набори, които се обединяват. В целия израз може да присъства само една клауза , 
	ORDER BY накрая сортираща обединения резултат. */

--Пример 4-5. 
--Да се изведат идентификаторите на държавите, в които има 
--клиенти или отдели на фирмата.
SELECT COUNTRY_ID FROM CUSTOMERS
UNION
SELECT COUNTRY_ID FROM DEPARTMENTS

--Пример 4-6. 
--Да се изведат идентификаторите на държавите, в
--които има клиенти или отдели на фирмата. 
--Нека в резултатния набор участват и дублиращите се записи.
SELECT COUNTRY_ID FROM CUSTOMERS
UNION ALL
SELECT COUNTRY_ID FROM DEPARTMENTS

/*Задача 4-4. 
Да се изведат всички малки имена на клиенти и служители 
с евентуалните повторения, сортирани в низходящ ред по име. */
SELECT FNAME FROM EMPLOYEES
UNION ALL
SELECT FNAME FROM CUSTOMERS
ORDER BY FNAME DESC

/*Задача 4-5.
Да се изведат име и фамилия на клиенти и служители без
повторения, а като трета колона за клиентите да се 
използва израз, генериращ низа 
„Клиент ( country_id )“, 
за служителите – „Служител ( department_id )“. */
SELECT FNAME, 
       LNAME, 
       'Служител (' + CAST(department_id AS VARCHAR) + ')' INFO
FROM EMPLOYEES
UNION 
SELECT FNAME, 
       LNAME, 
       'Клиент (' + country_id +')'
FROM CUSTOMERS

----------------------------------INTERSECT(сечение)---------------------------------------
/*Резултатът съдържа общите за двата резултатни набора редове, без дубликати. 

Пример 4-7. 
Да се изведат id на държавите, в които има клиенти и отдели 
на фирмата едновременно.*/
SELECT COUNTRY_ID FROM CUSTOMERS
INTERSECT
SELECT COUNTRY_ID FROM DEPARTMENTS

--Задача 4-6. 
--Да се изведат общите собствени имена на клиенти и служители.
SELECT FNAME FROM CUSTOMERS
INTERSECT
SELECT FNAME FROM EMPLOYEES

----------------------------------EXCEPT---------------------------------------------------
/*връща редовете, върнати от първата заявка, които не се срещат измежду редове от втората. */

--Пример 4-8.
--Изведи id на държавите, в които има клиенти и в същото 
--време няма отдели на фирмата.
SELECT COUNTRY_ID FROM CUSTOMERS
EXCEPT
SELECT COUNTRY_ID FROM DEPARTMENTS

/*Задача 4-7. 
Да се изведат собствени имена на клиенти, които не се срещат
сред тези на служители.*/
SELECT TRIM(FNAME) FROM CUSTOMERS
EXCEPT 
SELECT TRIM(FNAME) FROM EMPLOYEES


SELECT NAME FROM REGIONS
UNION
SELECT JOB_TITLE FROM JOBS

-------------------------------------------------------------------------------------------
------------------------------------ JOIN -------------------------------------------------
--JOIN се използва за извличане на данни от две или повече таблици, като редовете им се
--комбинират чрез логическа връзка между таблиците, която може да бъде във FROM или WHERE.
--Обикновено тази връзка е първичен/външен ключ, но не задължително.


-----------------------------------------------------------------------------------------
-----------------------------INNER JOIN или просто JOIN----------------------------------
-----------------------------------------------------------------------------------------
--Извеждат редовете от две/повече таблици, които имат съвпадащи стойности в колоните,
--посочени в условието за сравнение.

--Пример 4-10. 
--	Да се изведат държавите и регионите, в които се намират.
SELECT * FROM REGIONS   --6 ROWS
SELECT * FROM COUNTRIES --29 ROWS

--INNER JOIN SYNTAX:
--1.
SELECT *                     --27 ROWS 
FROM REGIONS R , COUNTRIES C
WHERE R.REGION_ID = C.REGION_ID

--2.
SELECT *                     --27 ROWS 
FROM REGIONS R JOIN COUNTRIES C
ON R.REGION_ID = C.REGION_ID

--Пример 4-11.
--Изведи имена на клиенти, имена на държавите от които са
-- и имена на регионите на държавите.

--INNER JOIN SYNTAX:
--1.
SELECT CU.FNAME, CU.LNAME, R.NAME, C.NAME                    
FROM REGIONS R , COUNTRIES C ,  CUSTOMERS CU
WHERE R.REGION_ID = C.REGION_ID AND CU.COUNTRY_ID=C.COUNTRY_ID

--2.
SELECT CU.FNAME, CU.LNAME, R.NAME, C.NAME                  
FROM REGIONS R JOIN COUNTRIES C  ON R.REGION_ID = C.REGION_ID
               JOIN CUSTOMERS CU ON CU.COUNTRY_ID=C.COUNTRY_ID

-----------------------------------------------------------------------------------------
-------------------------------Видове OUTER JOIN-----------------------------------------
-----------------------------------------------------------------------------------------

--Пример 4-12. 
-- Да се изведат регионите и държавите, които се намират в тях.
-- Резултатният набор да включва и регионите, в които няма
-- въведени държави.
SELECT *                    --28 ROWS    'Северен полюс'        
FROM REGIONS R LEFT JOIN COUNTRIES C
ON R.REGION_ID = C.REGION_ID

SELECT *                    --28 ROWS    'Северен полюс'        
FROM COUNTRIES C RIGHT JOIN REGIONS R
ON R.REGION_ID = C.REGION_ID

--Пример 4-13. 
--	Да се изведат държавите и регионите, в които се намират. 
-- Резултатният набор да включва държавите, за които няма 
-- въведен регион.
SELECT *                    --29 ROWS   Австралия,Гърция        
FROM COUNTRIES C LEFT JOIN REGIONS R
ON R.REGION_ID = C.REGION_ID

/*Пример 4-14.
Да се изведат държавите и регионите, в които се намират. 
Резултатният набор да включва държавите, за които няма
въведен регион и регионите, за които няма въведени държави.*/
SELECT *         --30 ROWS   Австралия, Гърция, Северен полюс        
FROM COUNTRIES C FULL JOIN REGIONS R
ON R.REGION_ID = C.REGION_ID

-----------------------------------------------------------------------------------------
----------------------------4.6.6. Други JOIN вариации---------------------------------
-----------------------------------------------------------------------------------------
--НАЗВАНИЯ НА JOIN СПРЯМО ИЗПОЛЗВАНИТЕ ОПЕРАТОРИ:
-- =                    EQUI JOIN 
--!= >< NOT BETWEEN AND NON-EQUI JOIN
--IN      / EXISTS      SEMI JOIN
--NOT IN / NOT EXISTS   ANTI JOIN 
-----------------------------------------------------------------------------------------

/*Пример 4-16.
Да се изведат отделите, в които има назначени служители.*/
--1. /INNER JOIN + EQUI JOIN/
SELECT DISTINCT D.NAME 
FROM DEPARTMENTS D JOIN EMPLOYEES E
ON D.DEPARTMENT_ID = E.DEPARTMENT_ID

--2. /SEMI JOIN: IN /
SELECT D.NAME 
FROM DEPARTMENTS D
WHERE DEPARTMENT_ID IN (SELECT DEPARTMENT_ID FROM EMPLOYEES)

--3. /SEMI JOIN: EXISTS /
SELECT D.NAME 
FROM DEPARTMENTS D
WHERE EXISTS (SELECT *
              FROM EMPLOYEES E
              WHERE E.DEPARTMENT_ID= D.DEPARTMENT_ID)

--Пример 4-17.
--	Да се изведат имената на клиентите, които все още не са
--правили поръчки.
--1. /OUTER JOIN + EQUI JOIN/
SELECT FNAME, LNAME, ORDER_ID
FROM CUSTOMERS C LEFT JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE ORDER_ID IS NULL

--2. /ANTI JOIN: NOT IN/
SELECT FNAME, LNAME
FROM CUSTOMERS C
WHERE CUSTOMER_ID NOT IN (SELECT CUSTOMER_ID FROM ORDERS)

--3. /ANTI JOIN: NOT EXISTS/
SELECT FNAME, LNAME
FROM CUSTOMERS C
WHERE NOT EXISTS (SELECT * FROM ORDERS O
                  WHERE O.CUSTOMER_ID = C.CUSTOMER_ID)

--Пример 4-18. 
--	Да се изведат комбинациите от всички региони и държави,
-- сортирани по име на държава.
-- CROSS JOIN/ CARTESIAN/ ДЕКАРТОВО ПРОИЗВЕДЕНИЕ/:
--1. CROSS JOIN
SELECT * 
FROM REGIONS CROSS JOIN COUNTRIES
ORDER BY COUNTRIES.NAME

--2. , WITHOUT LOGICAL CONDITION 
SELECT * 
FROM REGIONS , COUNTRIES
--WHERE ____________
ORDER BY COUNTRIES.NAME

--Задача 4-8. 
-- Извлечи ид на поръчките, дати на поръчките и имена на служители,
-- които са ги обработили.
SELECT ORDER_ID, ORDER_DATE, FNAME, LNAME 
FROM ORDERS O JOIN EMPLOYEES E
ON E.EMPLOYEE_ID = O.EMPLOYEE_ID

--Задача 4-9. 
-- Да се изведат имената на всички клиенти и id на поръчките им. 
-- В резултатния набор да участват и клиентите, които все още не 
-- са правили поръчки.
SELECT FNAME, LNAME, ORDER_ID 
FROM CUSTOMERS C LEFT JOIN ORDERS O 
ON C.CUSTOMER_ID=O.CUSTOMER_ID

--Задача 4-11. 
-- Да се изведат имената на всички клиенти, които са от 
-- държави в регион „Западна Европа“.
SELECT FNAME, LNAME, CO.NAME
FROM CUSTOMERS CU, COUNTRIES CO, REGIONS R
WHERE CU.COUNTRY_ID = CO.COUNTRY_ID 
    AND R.REGION_ID = CO.REGION_ID
    AND R.NAME = 'Западна Европа'

-----------------------------------------------------------------------------------------
---------------------------------4.7.1. TOP ---------------------------------------------
--  TOP връща първите N реда в неопределен ред, за желана подредба използваме ORDER BY!
-----------------------------------------------------------------------------------------

-- Пример 4-19. 
-- 7-те продукта с най-ниска цена.
SELECT TOP 7 * 
FROM PRODUCTS
ORDER BY PRICE ASC

--Ако съществуват 8,9,10.... продукт с идентична цена на 7-мия 
--и те да излязат в резултатния набор:
--WITH TIES
SELECT TOP 7 WITH TIES * 
FROM PRODUCTS
ORDER BY PRICE ASC

-----------------------------------------------------------------------------------------
--SELECT КОЛОНА1, COUNT(КОЛОНА2) БРОЙ, КОЛОНА3
--FROM ТАБЛИЦА1 Т1 JOIN ТАБЛИЦА2 Т2
--ON   Т1.Т_ID=T2.T_ID
--WHERE УСЛОВИЯ РАЗЛИЧНИ ОТ АГРЕГАТНИ ФУНКЦИИ - MIN/MAX/SUM/COUNT/AVG
--GROUP BY КОЛОНА1, КОЛОНА3
--HAVING COUNT(КОЛОНА2) > < = ЧИСЛО
--ORDER BY БРОЙ ASC/DESC

-----------------------------------------------------------------------------------------

--Задача 01
-- Изведи имената на клиентите, които са от 'DE', но не са правили поръчки.
SELECT FNAME, LNAME , ORDER_ID
FROM CUSTOMERS C LEFT JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE COUNTRY_ID = 'DE' AND ORDER_ID IS NULL

--Задача 02
-- Изведи колко държави има в съответните региони.
SELECT R.NAME, COUNT(COUNTRY_ID) /*AS*/ [COUNT COUNTRIES]
FROM REGIONS R JOIN COUNTRIES C 
ON R.REGION_ID=C.REGION_ID
GROUP BY R.NAME

--Задача 03
-- Изведи колко държави има в съответните региони, но нека
-- присъстват само регионите, в които има > 5 държави.
-- Сортирай по име на регион низходящо.
SELECT R.NAME, COUNT(COUNTRY_ID) /*AS*/ [COUNT COUNTRIES]
FROM REGIONS R JOIN COUNTRIES C 
ON R.REGION_ID=C.REGION_ID
GROUP BY R.NAME
HAVING COUNT(COUNTRY_ID) >5
ORDER BY R.NAME DESC

--Задача 04
-- Изведи максималната от всички заплати за идентификатор 
-- 'IT_PROG'  (от таб. със служителите).
SELECT MAX(SALARY) 
FROM EMPLOYEES
WHERE JOB_ID = 'IT_PROG'

--Задача 05
-- Изведи средната заплата за служителите, работещи на
-- определена длъжност (представена с название).
SELECT AVG(SALARY) AS 'AVERAGE SALARY', 
       JOB_TITLE 
FROM EMPLOYEES E JOIN JOBS J
ON J.JOB_ID=E.JOB_ID
GROUP BY JOB_TITLE 

SELECT CAST(AVG(SALARY) AS NUMERIC(10,2)) AS 'AVERAGE SALARY', 
       JOB_TITLE 
FROM EMPLOYEES E JOIN JOBS J
ON J.JOB_ID=E.JOB_ID
GROUP BY JOB_TITLE 

-----------------------------------------------------------------------------------------
---------------------------------4.7.2. OFFSET и FETCH ----------------------------------
-----------------------------------------------------------------------------------------
/*SELECT 
FROM
WHERE
GROUP BY
HAVING
ORDER BY --> AKO ИМАМЕ ТАЗИ КЛАУЗА МОЖЕ ДА ИМА СЛЕДВАЩИТЕ:
OFFSET  -- ПРЕМАХВАТ Х НА БР РЕДА ОТ НАЧ. НА РЕЗУЛТАТНИЯ НАБОР
FETCH   -- ИЗВЕЖДАТ СЛЕДВАЩИТЕ Х НА БР РЕДА  (САМО)!
*/

/* Пример 4-21. 
Петимата служители, започвайки от 10-ти ред, подредени по дата
на постъпване. */
 SELECT * 
 FROM EMPLOYEES
 ORDER BY HIRE_DATE
 OFFSET     9 ROWS
 FETCH NEXT 5 ROWS ONLY

/*Задача 4-12. 
Вторите 10 най-добре платени служители 
(подредени по заплата низходящо).*/
 SELECT * 
 FROM EMPLOYEES
 ORDER BY SALARY DESC
 OFFSET     10 ROWS
 FETCH NEXT 10 ROWS ONLY   
 
/* Задача 4-13. 
Да се изведат име, фамилия и пол на клиентите, направили
последните 5 поръчки.*/
--1.OFFSET+FETCH
SELECT FNAME,LNAME, GENDER, ORDER_DATE 
FROM CUSTOMERS C JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
ORDER BY ORDER_DATE DESC
OFFSET     0 ROWS
FETCH NEXT 5 ROWS ONLY 

--2.TOP
SELECT TOP 5 FNAME, LNAME, GENDER, ORDER_DATE 
FROM CUSTOMERS C JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
ORDER BY ORDER_DATE DESC

----------------------------------------------------------------------------------------
-----------------------------Изгледи = Views--------------------------------------------
----------------------------------------------------------------------------------------
/*Заб.:
1. Всички колони имат имена!
2. Не може да има дублиране на имена наколони!
3. Ако има ORDER BY тя се ползва в комбинация с TOP/OFFSET!
*/

--Пример 5-1. 
--Да се създаде изглед, който съдържа име и фамилия на 
--клиентите, както и номер и дата на поръчките, които те 
--са направили.
CREATE VIEW Customers_Orders_View
AS
SELECT FNAME,LNAME,ORDER_ID, ORDER_DATE
FROM CUSTOMERS C JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
 
 --Извикване:
 SELECT * FROM Customers_Orders_View
 WHERE YEAR(ORDER_DATE) = 2018
 ORDER BY LNAME ASC

--Пример 5-2. 
--Да се модифицира горният изглед така, че да съдържа 
--имената на клиентите и съответно кой колко поръчки има.
ALTER VIEW Customers_Orders_View
AS
SELECT FNAME, LNAME,COUNT(ORDER_ID) COUNT_ORDERS
FROM CUSTOMERS C JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
GROUP BY  FNAME, LNAME, C.CUSTOMER_ID

 --Извикване:
 SELECT * FROM Customers_Orders_View

-- Пример 5-3.
-- Да се създаде изглед, който съдържа имена, отдел и заплата на
-- 5-мата служители с най-висока заплата.
CREATE VIEW Top5_Salary_Employees_View
AS
SELECT TOP 5 FNAME, LNAME, DEPARTMENT_ID, SALARY
FROM EMPLOYEES
ORDER BY SALARY DESC
--Извикване:
SELECT * FROM Top5_Salary_Employees_View

-- Пример 5-4
-- Да се създаде изглед, който съдържа имената на продуктите и
-- общо поръчано количество от продукт.
CREATE VIEW Total_Quantity_By_Product_View
AS
SELECT NAME, SUM(QUANTITY) TOTAL_QUANTITY
FROM PRODUCTS P JOIN ORDER_ITEMS OI
ON P.PRODUCT_ID=OI.PRODUCT_ID
GROUP BY NAME

--Извикване:
SELECT * FROM Total_Quantity_By_Product_View

-- Пример 5-5.	
-- Да се създаде изглед, който съдържа десетимата клиенти с най-голям
-- брой поръчки. Ако последният клиент има равен брой поръчки с 
-- други клиенти, те също да участват в изгледа.
CREATE VIEW Top10_Customers_By_Order_View
AS
SELECT TOP 10 WITH TIES FNAME, LNAME, COUNT(ORDER_ID) ORDER_COUNT
FROM CUSTOMERS C JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
GROUP BY  FNAME, LNAME, C.CUSTOMER_ID
ORDER BY ORDER_COUNT DESC

--Извикване:
SELECT * FROM Top10_Customers_By_Order_View