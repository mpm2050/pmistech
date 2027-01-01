---
url: sql-p2-0003
title: SQL Practical
chapters:
  - SQL Practical
subtitle: '`DELETE` vs `TRUNCATE`'
description: In this post We know about **`DELETE` vs `TRUNCATE`**
categories:
  - SQL
tags:
  - DELETE
companies: []
date: 2015-05-09 21:00:00
lastmod: 2015-05-09 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### ❌ `DELETE` vs `TRUNCATE` in SQL Server (and applicable to .NET usage)


Both `DELETE` and `TRUNCATE` are used to **remove data from a table**, but they differ **significantly** in performance, behavior, and use cases.

---

## 🔍 **1. DELETE**
### ✅ Syntax:
```sql
DELETE FROM Employees WHERE Department = 'HR';
```
### ✅ Key Features:

| Feature                | Description                            |
| ---------------------- | -------------------------------------- |
| **Row-level deletion** | Can delete specific rows using `WHERE` |
| **Logs each row**      | Fully logged in the transaction log    |
| **Can be rolled back** | Yes (in a transaction)                 |
| **Triggers supported** | Yes (AFTER DELETE)                     |
| **Slower**             | Especially for large data              |

### ✅ Usage in C# (ADO.NET / EF):
```csharp
_context.Employees.Remove(entity);
_context.SaveChanges();
```
Or raw SQL:
```csharp
_context.Database.ExecuteSqlRaw("DELETE FROM Employees WHERE Department = 'HR'");
```
---
## 🧹 **2. TRUNCATE**
### ✅ Syntax:
```sql
TRUNCATE TABLE Employees;
```


### ✅ Key Features:
| Feature                         | Description                        |
| ------------------------------- | ---------------------------------- |
| **Deletes all rows**            | Removes all data in the table      |
| **No WHERE clause**             | Not supported                      |
| **Faster**                      | Minimal logging                    |
| **Resets identity**             | Yes (resets auto-increment values) |
| **Can't be rolled back easily** | Only if inside a transaction       |
| **No triggers**                 | Triggers are **not** fired         |

### 🚫 Not allowed when:
- Foreign key constraints exist (without disabling them)
- The table is referenced by another table
### Usage in C#:
```csharp
_context.Database.ExecuteSqlRaw("TRUNCATE TABLE Employees");
```
---
## 🧾 **Comparison Table**

| Feature                  | `DELETE`                  | `TRUNCATE`                     |
| ------------------------ | ------------------------- | ------------------------------ |
| Row-level deletion       | ✅ Yes (`WHERE` supported) | ❌ No (`ALL rows only`)         |
| Transaction log usage    | Logs every row            | Minimal logging                |
| Speed                    | Slower                    | Much faster                    |
| Triggers                 | ✅ Supported               | ❌ Not supported                |
| Identity reset           | ❌ No                      | ✅ Yes                          |
| Can be rolled back       | ✅ Yes                     | ✅ Only if inside a transaction |
| Affected by foreign keys | ✅ Yes                     | ❌ Must be disabled manually    |


### 🛡️ **Best Practices**

| Use `DELETE` when...                     |
| ---------------------------------------- |
| You want to remove **some** rows         |
| You need to **fire triggers**            |
| You want to **preserve identity values** |


| Use `TRUNCATE` when...                  |
| --------------------------------------- |
| You want to remove **all** rows quickly |
| You **don’t need** triggers             |
| You want to **reset identity columns**  |



- A rollback-safe example using transactions
- Entity Framework `BulkDelete` vs `Truncate` strategies
- Or performance comparisons on large datasets
