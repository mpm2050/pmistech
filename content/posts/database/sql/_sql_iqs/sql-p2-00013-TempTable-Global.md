---
url: sql-p2-00013
title: SQL Practical
chapters:
  - SQL Practical
subtitle: TempTable-Global
description: In this post We know about **TempTable-Global**
categories:
  - SQL
tags:
  - TempTable-Global
companies: []
date: 2015-04-25 09:00:00
lastmod: 2015-04-25 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🌐 **Global Temporary Table in SQL Server**
A **Global Temporary Table** is a type of temporary table that is **accessible to all sessions and connections** until the last session using it is closed.

---

## 🔧 **Syntax**

```sql
CREATE  TABLE ##GlobalTempTable (
    Id INT,
    Name VARCHAR(100)
);
```
> ✅ Note the **double hash `##`** — this distinguishes it from local temp tables (`#TempTable`).

---

## 🧾 **Example**
```sql
-- Session 1

CREATE  TABLE ##GlobalTempTable (
    Id INT,
    Name VARCHAR(50)
);
INSERT INTO ##GlobalTempTable VALUES (1, 'Alice'), (2, 'Bob');
```
```sql
-- Session 2 (New window or connection)
SELECT * FROM ##GlobalTempTable;
-- Output: You will see Alice and Bob
```
---
## 🧹 **Drop Global Temp Table**
Global temp tables **persist** until:
1. They are manually dropped with `DROP TABLE`
2. The **last session** that referenced the table closes
```sql
DROP TABLE ##GlobalTempTable;
```
---
## 🧠 **Key Differences: Global vs Local Temp Tables**
| Feature                   | `#LocalTemp`                | `##GlobalTemp`                          |
| ------------------------- | --------------------------- | --------------------------------------- |
| Visible to other sessions | ❌ No                        | ✅ Yes                                   |
| Scope                     | Current session/connection  | All sessions (until last closes)        |
| Lifetime                  | Ends when session ends      | Ends when last referencing session ends |
| Naming Prefix             | `#`                         | `##`                                    |
| Use Case                  | Temporary, session-specific | Shared temporary data across sessions   |---
## ⚠️ **Considerations & Best Practices**
- Not thread-safe if used by **concurrent users** without control.
- Can be used for **shared caching or staging** in multi-step jobs.
- Use with caution in **high-concurrency environments**, as data can be overwritten by other sessions.

---

### 📌 When to Use Global Temp Tables
- For **multi-step processes** across sessions (e.g., ETL tools, batch jobs)
- Sharing intermediate results between **stored procedures or jobs**
- When **multiple sessions need read/write access** to temp data---
Would you like:
- A **stored procedure** example using global temp tables?
- How to simulate global temp behavior in **Entity Framework**?
- Or compare with **permanent staging tables** for performance?
