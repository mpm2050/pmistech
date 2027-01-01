---
url: sql-p2-00012
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Stored Procedure
description: In this post We know about **Stored Procedure**
categories:
  - SQL
tags:
  - Stored Procedure
companies: []
date: 2015-04-21 18:00:00
lastmod: 2015-04-21 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🧾 **What is a Stored Procedure in SQL?**
A **Stored Procedure** is a **precompiled collection of one or more SQL statements** stored under a name in the database. You can **execute it repeatedly** without rewriting the SQL every time.

## ✅ **Key Features:**
- **Precompiled**: Executes faster than ad-hoc SQL.
- **Reusable**: Can be called multiple times by different programs or users.
- **Parameterizable**: Can accept inputs and return outputs.
- **Secure**: Helps control data access via **permissions**.
- **Maintainable**: Keeps SQL logic centralized in the database.

---



## 🧠 **Why Use Stored Procedures?**

| Benefit                | Explanation                                              |
| ---------------------- | -------------------------------------------------------- |
| 🏎️ **Performance**    | Reduced parsing & optimized execution plans              |
| 🔁 **Reusability**     | Define once, use many times                              |
| 🔐 **Security**        | Users can execute without having direct access to tables |
| 🔧 **Maintainability** | Centralized business logic in the DB layer               |
| 📦 **Modularity**      | Break complex operations into manageable units           |


## 💡 **Basic Syntax (SQL Server / T-SQL)**
### 🔹 **CREATE  a stored procedure:**

```sql
CREATE  PROCEDURE GetEmployees
AS
BEGIN
    SELECT * FROM Employees;
END
```
### 🔹 **With parameters:**

```sql
CREATE  PROCEDURE GetEmployeeById @EmpID INT
AS
BEGIN
    SELECT * FROM Employees WHERE EmployeeID = @EmpID;
END
```
### 🔹 **Execute it:**
```sql
EXEC GetEmployeeById @EmpID = 5;
```
---
## 🔃 **Stored Procedure with Output Parameter**

```sql
CREATE  PROCEDURE GetEmployeeName
    @EmpID INT,
    @EmpName NVARCHAR(100) OUTPUT
AS
BEGIN
    SELECT @EmpName = Name FROM Employees WHERE EmployeeID = @EmpID;
END
```
### Execute:
```sql
DECLARE @Name NVARCHAR(100);
EXEC GetEmployeeName @EmpID = 1, @EmpName = @Name OUTPUT;
PRINT @Name;
```




## 🧰 **Common Use Cases**
- Fetching reports
- Batch updates or inserts
- Complex business logic
- Data validation
- Scheduled jobs (with SQL Agent)---



## ⚠️ When NOT to Use Stored Procedures

- When logic must change **frequently** (harder to version control)
- For **simple, one-time** queries
- If app-layer business rules are preferred (e.g., microservices)---
Would you like an example of a stored procedure in **MySQL**, **PostgreSQL**, or **C# calling a procedure** via ADO.NET?
