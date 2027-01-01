---
url: sql-p2-0005
title: SQL Practical
chapters:
  - SQL Practical
subtitle: non-clustered index
description: In this post We know about **non-clustered index**
categories:
  - SQL
tags:
  - Index
companies: []
date: 2015-05-17 03:00:00
lastmod: 2015-05-17 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## 📌 **What is a Non-Clustered Index?**
A **non-clustered index** creates a **separate structure** from the data rows. It contains:
- A **copy of indexed column(s)**
- A **pointer** (Row ID or Clustered Key) to the actual data row
Think of it like the **index at the back of a book** — it helps locate data quickly **without scanning the entire table**.

---

## 🎯 **Scenarios Where Non-Clustered Indexes Improve Performance**
### ✅ 1. **Frequent Searches on Non-PK Columns**
If your queries often search by **columns that are not part of the primary key**, 
CREATE  a non-clustered index on those.
#### 🔍 Example:
```sql
SELECT * FROM Orders WHERE OrderDate = '2025-07-08';
```
📈 
CREATE  index:

```sql
CREATE  NONCLUSTERED INDEX IX_Orders_OrderDate 
ON Orders(OrderDate);
```
---
### ✅ 2. **JOIN and WHERE Conditions on Non-Indexed Columns**
If you often **JOIN or filter** using a column that isn’t the PK:
```sql
SELECT * FROM Orders o
JOIN Customers c ON o.CustomerId = c.Id
WHERE c.Email = 'a@x.com';
```

CREATE  an index on `Customers.Email`.

---

### ✅ 3. **Covering Index for SELECT Queries**
If a query **only uses columns** present in a non-clustered index, it avoids looking up the main table — this is called a **covering index**.
##
## Example:
```sql
SELECT Name, Price FROM Products WHERE CategoryId = 5;
```
📈 
CREATE  index:

```sql
CREATE  NONCLUSTERED INDEX IX_Products_CategoryId
ON Products(CategoryId)
INCLUDE (Name, Price);
```
> The `INCLUDE` clause adds extra columns to the index for covering.

---

### ✅ 4. **High Read/Low Write Tables**
Non-clustered indexes are best for:
- Read-heavy tables
- Columns with **high selectivity** (lots of unique values)
- Avoiding full table scans---
### ⚠️ Avoid Non-Clustered Index When:
- You have frequent `INSERT`/`UPDATE` on the indexed columns (causes index maintenance cost)
- Columns have **low selectivity** (e.g., boolean flags like `IsActive`)
- You're already using **too many indexes** — it can degrade write performance---
## 🧠 Summary
| Scenario                              | Non-Clustered Index Helpful? |
| ------------------------------------- | ---------------------------- |
| WHERE clause on non-PK column         | ✅ Yes                        |
| JOINs on foreign key or lookup fields | ✅ Yes                        |
| Queries with only a few columns       | ✅ Yes (use `INCLUDE`)        |
| Heavy write operations                | ❌ No (adds overhead)         |
| Filtering by high-cardinality fields  | ✅ Yes                        |---
Would you like:
- A script to analyze missing indexes?
- Or how to tune performance using **query plans** + **indexes**?
