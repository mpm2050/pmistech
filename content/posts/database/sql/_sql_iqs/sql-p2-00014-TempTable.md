---
url: sql-p2-00014
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Temp Table
description: In this post We know about **Temp Table**
categories:
  - SQL
tags:
  - Temp Table
companies: []
date: 2015-04-29 00:00:00
lastmod: 2015-04-29 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🧪 **SQL Temp Table (Temporary Table) — Explained**
A **temporary table** in SQL Server (or other RDBMS) is a **short-lived table** that is stored in the **tempdb** database and used to store intermediate results for processing.

---

## 🔧 **1. Syntax to 
CREATE  a Temp Table**
### ✅ 
CREATE  and Insert:

```sql
CREATE  TABLE #TempEmployees (
    Id INT,
    Name VARCHAR(100),
    Salary DECIMAL(10, 2)
);
INSERT INTO #TempEmployees VALUES (1, 'John', 50000), (2, 'Jane', 60000);
```
> The `#` prefix makes it a **local temp table**.

---

## 📌 **Types of Temp Tables**
| Type               | Syntax           | Scope                                                     |
| ------------------ | ---------------- | --------------------------------------------------------- |
| **Local Temp**     | `#TempTable`     | Only visible to the current session/connection            |
| **Global Temp**    | `##TempTable`    | Visible to **all sessions** until the last session closes |
| **Table Variable** | `DECLARE @Table` | Limited to the current batch/scope (see below)            |---
## ⚙️ **2. Use Cases**
- Store intermediate query results
- Break down complex joins or transformations
- Improve performance of repeated subqueries
- Data processing in **stored procedures**, **ETL**, or **batch jobs**---
## 🧾 **3. Query from a Temp Table**
```sql
    SELECT * FROM #TempEmployees WHERE Salary > 55000;
```
---
## 🚮 **4. Drop a Temp Table**
```sql
    DROP TABLE #TempEmployees;
```
> 🧠 Automatically dropped when session ends, but manual drop is good practice.

---

## ⚠️ **5. Table Variable vs Temp Table**
| Feature      | `#TempTable`            | `@TableVariable`               |
| ------------ | ----------------------- | ------------------------------ |
| Syntax       | `
CREATE  TABLE #Name`    | `DECLARE @Name TABLE`          |
| Transactions | ✅ Participates          | ⚠️ Limited support             |
| Indexes      | ✅ Supported             | ❌ Limited indexing             |
| Performance  | ✅ Better for large data | ✅ Better for small data        |
| Scope        | Current session         | Current batch/stored proc only |---
## ✅ **Example Use in Stored Procedure**

```sql
CREATE  PROCEDURE GetHighSalaryEmployees
AS
BEGIN
    
CREATE  TABLE #HighSalary (
        Id INT,
        Name VARCHAR(100)
    );
    INSERT INTO #HighSalary
    SELECT Id, Name FROM Employees WHERE Salary > 50000;
    SELECT * FROM #HighSalary;
END
```
---
## 🧠 Best Practices
- Add **indexes** if querying large temp tables:
  
  ```sql
  
CREATE  INDEX IX_Temp_Salary ON #TempEmployees(Salary);
  ```
- Use temp tables when:
  
  - Result set is large
  
  - You need joins or multiple queries on the temp data
- Use **table variables** for simpler, smaller datasets


