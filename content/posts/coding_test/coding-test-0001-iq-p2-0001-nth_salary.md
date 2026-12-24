---
url: coding-test-0001
title: Coding Test IQs
chapters:
  - Coding Test IQs
subtitle: 0001 Select N th Highest Salary Employee
description: Select N th Highest Salary Employee
categories:
  - Algorithms
tags:
  - DENSE_RANK
  - RANK
companies: []
date: 2006-10-22 18:00:00
lastmod: 2006-10-22 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## 
CREATE  TABLE

```sql
CREATE  TABLE Employee (
    Employee_id NUMERIC identity(1, 1) NOT NULL
    ,FirstName VARCHAR(50) NOT NULL
    ,MiddleName VARCHAR(50) NOT NULL
    ,LastName VARCHAR(50) NOT NULL
    ,Salary NUMERIC NOT NULL
    );
```
## ALTER TABLE
```sql
ALTER TABLE [Employee] 
ADD CONSTRAINT [PK_Employee] 
PRIMARY KEY ([Employee_id]);
```
## INSERT INTO VALUES
```sql
INSERT INTO Employee
VALUES
 ('EMPFNAME1','EMPMNAME1','EMPLNAME1',1000)
,('EMPFNAME2','EMPMNAME2','EMPLNAME2',8000)
,('EMPFNAME3','EMPMNAME3','EMPLNAME3',3000)
,('EMPFNAME4','EMPMNAME4','EMPLNAME4',4000)
,('EMPFNAME5','EMPMNAME5','EMPLNAME5',4000)
,('EMPFNAME6','EMPMNAME6','EMPLNAME6',4000)
,('EMPFNAME7','EMPMNAME7','EMPLNAME7',6000)
,('EMPFNAME8','EMPMNAME8','EMPLNAME8',4000)
,('EMPFNAME9','EMPMNAME9','EMPLNAME9',7000) ;
```
## SELECT FROM
| Employee_id | FirstName | MiddleName | LastName  | Salary |
| ----------- | --------- | ---------- | --------- | ------ |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   |
## SELECT FROM ORDER BY
```sql
SELECT *
FROM Employee
ORDER BY Salary;
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | Id  |
| ----------- | --------- | ---------- | --------- | ------ | --- |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   | 1   |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   | 2   |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 3   |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 4   |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 5   |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 6   |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   | 7   |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   | 8   |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   | 9   |
## SELECT FROM ORDER BY DESC
```sql
SELECT *
FROM Employee
ORDER BY Salary DESC;
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | Id  |
| ----------- | --------- | ---------- | --------- | ------ | --- |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   | 1   |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   | 2   |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   | 3   |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 4   |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 5   |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 6   |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 7   |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   | 8   |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   | 9   |
## SELECT FROM WHERE = SELECT MAX FROM
-- Select First Highest Salary Employee
```sql
SELECT *
FROM Employee
WHERE Salary = (
        SELECT MAX(salary) AS MaxSalary
        FROM Employee
        );
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | Id  |
| ----------- | --------- | ---------- | --------- | ------ | --- |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   |     |
## SELECT FROM WHERE < SELECT MAX FROM
-- Select Second Highest Salary Employee
```sql
SELECT TOP 1 *
FROM Employee
WHERE Salary < (
        SELECT MAX(salary) AS MaxSalary
        FROM Employee
        )
ORDER BY Salary DESC;
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | Id  |
| ----------- | --------- | ---------- | --------- | ------ | --- |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   |     |
## SELECT RANK() OVER (ORDER BY DESC)
```sql
-- Select N'th Highest Salary Employee
SELECT *
    ,RANK() OVER (
        ORDER BY Salary DESC
        ) RankNum
FROM Employee;
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | RankNum |
| ----------- | --------- | ---------- | --------- | ------ | ------- |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   | 1       |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   | 2       |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   | 3       |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 4       |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 4       |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 4       |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 4       |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   | 8       |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   | 9       |
## SELECT DENSE_RANK() OVER (ORDER BY DESC) FROM
```sql
SELECT *
    ,DENSE_RANK() OVER (
        ORDER BY Salary DESC
        ) AS DenseRankNum
FROM Employee
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | DenseRankNum |
| ----------- | --------- | ---------- | --------- | ------ | ------------ |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   | 1            |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   | 2            |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   | 3            |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 4            |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 4            |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 4            |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 4            |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   | 5            |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   | 6            |
## SELECT DENSE_RANK() OVER (ORDER BY DESC) FROM WHERE
--- Select N'th Highest Salary Employee
```sql
SELECT *
FROM (
    SELECT *
        ,DENSE_RANK() OVER (
            ORDER BY Salary DESC
            ) AS DenseRankNum
    FROM Employee
    ) AS SubQuery
WHERE DenseRankNum = 4;
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | DenseRankNum |
| ----------- | --------- | ---------- | --------- | ------ | ------------ |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 4            |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 4            |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 4            |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 4            |
```sql
-- Select N'th Highest Salary Employee
SELECT *
    ,(
        SELECT COUNT(DISTINCT Salary)
        FROM Employee e2
        WHERE e2.Salary > e1.Salary
        ) AS NthMinusOne
FROM Employee e1
ORDER BY Salary DESC
```
| Employee_id | FirstName | MiddleName | LastName  | Salary | NthMinusOne |
| ----------- | --------- | ---------- | --------- | ------ | ----------- |
| 2           | EMPFNAME2 | EMPMNAME2  | EMPLNAME2 | 8000   | 0           |
| 9           | EMPFNAME9 | EMPMNAME9  | EMPLNAME9 | 7000   | 1           |
| 7           | EMPFNAME7 | EMPMNAME7  | EMPLNAME7 | 6000   | 2           |
| 8           | EMPFNAME8 | EMPMNAME8  | EMPLNAME8 | 4000   | 3           |
| 4           | EMPFNAME4 | EMPMNAME4  | EMPLNAME4 | 4000   | 3           |
| 5           | EMPFNAME5 | EMPMNAME5  | EMPLNAME5 | 4000   | 3           |
| 6           | EMPFNAME6 | EMPMNAME6  | EMPLNAME6 | 4000   | 3           |
| 3           | EMPFNAME3 | EMPMNAME3  | EMPLNAME3 | 3000   | 4           |
| 1           | EMPFNAME1 | EMPMNAME1  | EMPLNAME1 | 1000   | 5           |
Final Query is
``` sql
SELECT *
FROM (
    SELECT *
        ,(
            SELECT COUNT(DISTINCT Salary)
            FROM Employee e2
            WHERE e2.Salary > e1.Salary
            ) AS NthMinusOne
    FROM Employee e1
        --ORDER BY Salary DESC
    ) AS SubQuery
WHERE NthMinusOne = 0 -- Highest Salary
```
Employee_id    FirstName    MiddleName    LastName    Salary    NthMinusOne
2    EMPFNAME2    EMPMNAME2    EMPLNAME2    8000    0
``` sql
SELECT *
FROM (
    SELECT *
        ,(
            SELECT COUNT(DISTINCT Salary)
            FROM Employee e2
            WHERE e2.Salary > e1.Salary
            ) AS NthMinusOne
    FROM Employee e1
        --ORDER BY Salary DESC
    ) AS SubQuery
WHERE NthMinusOne = 1 -- 2'nd Highest Salary
```
Employee_id    FirstName    MiddleName    LastName    Salary    NthMinusOne
9    EMPFNAME9    EMPMNAME9    EMPLNAME9    7000    1
``` sql
SELECT *
FROM (
    SELECT *
        ,(
            SELECT COUNT(DISTINCT Salary)
            FROM Employee e2
            WHERE e2.Salary > e1.Salary
            ) AS NthMinusOne
    FROM Employee e1
        --ORDER BY Salary DESC
    ) AS SubQuery
WHERE NthMinusOne = 3 -- 4'nd Highest Salary
```
Employee_id    FirstName    MiddleName    LastName    Salary    NthMinusOne
4    EMPFNAME4    EMPMNAME4    EMPLNAME4    4000    3
5    EMPFNAME5    EMPMNAME5    EMPLNAME5    4000    3
6    EMPFNAME6    EMPMNAME6    EMPLNAME6    4000    3
8    EMPFNAME8    EMPMNAME8    EMPLNAME8    4000    3
N'th Lowest Salary
``` sql
SELECT *
FROM (
    SELECT *
        ,(
            SELECT count(DISTINCT SALARY)
            FROM Employee e2
            WHERE e2.Salary < e1.Salary--Count the salary less than current salary
            ) AS LowestMinusOne
    FROM Employee e1
        --ORDER BY Salary DESC
    ) AS SubQuery
WHERE LowestMinusOne = 0 -- Lowest Salary in Employees
```
Employee_id    FirstName    MiddleName    LastName    Salary    LowestMinusOne
1    EMPFNAME1    EMPMNAME1    EMPLNAME1    1000    0
Second Lowest salary
``` sql
SELECT * FROM (
select *, (select count(DISTINCT SALARY) from Employee e2 WHERE e2.Salary < e1.Salary) AS LowestMinusOne from Employee e1
--ORDER BY Salary DESC
) AS SubQuery
Where LowestMinusOne = 1
```
Employee_id    FirstName    MiddleName    LastName    Salary    LowestMinusOne
3    EMPFNAME3    EMPMNAME3    EMPLNAME3    3000    1
## Write a query to get the second max value from a table.
```sql 
SELECT *
FROM Employee E1
WHERE (N - 1) = (
		SELECT Count(DISTINCT (E2.Salary))
		FROM Employee E2
		WHERE E2.Salary > E1.Salary
		)
```
If we assign the N = 2 we can get second max salary
and 
```sql
SELECT max(salary)
FROM Employee
WHERE salary < (
		SELECT max(salary)
		FROM Employee
		)
```
and
``` sql
SELECT MAX(Salary)
FROM Employee  
WHERE Salary NOT IN (
		SELECT MAX(Salary)
		FROM Employee
		)
```