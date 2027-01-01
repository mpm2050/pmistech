---
url: sql-p2-00010
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Nth Highest Salary
description: In this post We know about **Nth Highest Salary**
categories:
  - SQL
tags:
  - Salary
companies: []
date: 2015-04-14 12:00:00
lastmod: 2015-04-14 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Here’s your SQL script and output, professionally formatted for clarity and structured understanding. I've organized it into logical sections with headings and consistent indentation:---
# 🗃️ Employee Table Setup and Data Manipulation in SQL Server---
## 📌 
CREATE  Table

```sql
CREATE  TABLE Employee (
    Employee_id NUMERIC IDENTITY(1, 1) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Salary NUMERIC NOT NULL
);
```
## 🔐 Add Primary Key
```sql
ALTER TABLE Employee
ADD CONSTRAINT PK_Employee PRIMARY KEY (Employee_id);
```
---
## 📥 Insert Sample Data
```sql
INSERT INTO Employee (FirstName, MiddleName, LastName, Salary)
VALUES
    ('EMPFNAME1', 'EMPMNAME1', 'EMPLNAME1', 1000),
    ('EMPFNAME2', 'EMPMNAME2', 'EMPLNAME2', 8000),
    ('EMPFNAME3', 'EMPMNAME3', 'EMPLNAME3', 3000),
    ('EMPFNAME4', 'EMPMNAME4', 'EMPLNAME4', 4000),
    ('EMPFNAME5', 'EMPMNAME5', 'EMPLNAME5', 4000),
    ('EMPFNAME6', 'EMPMNAME6', 'EMPLNAME6', 4000),
    ('EMPFNAME7', 'EMPMNAME7', 'EMPLNAME7', 6000),
    ('EMPFNAME8', 'EMPMNAME8', 'EMPLNAME8', 4000),
    ('EMPFNAME9', 'EMPMNAME9', 'EMPLNAME9', 7000);
```
---
## 📄 View All Employees
```sql
SELECT * FROM Employee;
```
---
## 📊 Order by Salary (Ascending)
```sql
SELECT * FROM Employee
ORDER BY Salary;
```
---
## 📉 Order by Salary (Descending)
```sql
SELECT * FROM Employee
ORDER BY Salary DESC;
```
---
## 🥇 First Highest Salary
```sql
SELECT * FROM Employee
WHERE Salary = (
    SELECT MAX(Salary) FROM Employee
);
```
---
## 🥈 Second Highest Salary
```sql
SELECT TOP 1 * FROM Employee
WHERE Salary < (
    SELECT MAX(Salary) FROM Employee
)
ORDER BY Salary DESC;
```
---
## 🏅 N'th Highest Salary Using RANK()
```sql
SELECT *,
       RANK() OVER (ORDER BY Salary DESC) AS RankNum
FROM Employee;
```
---
## 🏅 N'th Highest Salary Using DENSE_RANK()
```sql
SELECT *,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRankNum
FROM Employee;
```
---
## 🎯 Filter by N'th Highest Salary (e.g., 4th Highest)
```sql
SELECT * FROM (
    SELECT *,
           DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRankNum
    FROM Employee
) AS SubQuery
WHERE DenseRankNum = 4;
```
---
## 🧮 N'th Highest Salary Using COUNT(DISTINCT Salary)
```sql
SELECT *,
       (
           SELECT COUNT(DISTINCT Salary)
           FROM Employee e2
           WHERE e2.Salary > e1.Salary
       ) AS NthMinusOne
FROM Employee e1
ORDER BY Salary DESC;
```
### 🎯 Final Query for N'th Highest Salary (e.g., 2nd Highest)
```sql
SELECT * FROM (
    SELECT *,
           (
               SELECT COUNT(DISTINCT Salary)
               FROM Employee e2
               WHERE e2.Salary > e1.Salary
           ) AS NthMinusOne
    FROM Employee e1
) AS SubQuery
WHERE NthMinusOne = 1; -- 2nd Highest
```
---
## 🪜 N'th Lowest Salary
```sql
SELECT * FROM (
    SELECT *,
           (
               SELECT COUNT(DISTINCT Salary)
               FROM Employee e2
               WHERE e2.Salary < e1.Salary
           ) AS LowestMinusOne
    FROM Employee e1
) AS SubQuery
WHERE LowestMinusOne = 0; -- Lowest Salary
```
---
## 🥈 Second Lowest Salary
```sql
SELECT * FROM (
    SELECT *,
           (
               SELECT COUNT(DISTINCT Salary)
               FROM Employee e2
               WHERE e2.Salary < e1.Salary
           ) AS LowestMinusOne
    FROM Employee e1
) AS SubQuery
WHERE LowestMinusOne = 1; -- 2nd Lowest
```
---
