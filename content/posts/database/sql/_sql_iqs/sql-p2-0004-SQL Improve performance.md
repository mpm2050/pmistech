---
url: sql-p2-0004
title: SQL Practical
chapters:
  - SQL Practical
subtitle: SQL performance
description: In this post We know about **SQL performance**
categories:
  - SQL
tags:
  - Performance
companies: []
date: 2015-05-13 12:00:00
lastmod: 2015-05-13 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Improving **SQL performance** is essential to building fast, scalable applications — especially in high-traffic or data-heavy environments. Here's a practical breakdown to help you **optimize SQL queries and database design**.

---

## 🚀 **Top Techniques to Improve SQL Performance**---
### ✅ 1. **Use Indexes Wisely**
- Add indexes on columns used in:
  
  - `WHERE`
  
  - `JOIN`
  
  - `ORDER BY`
  
  - `GROUP BY`

```sql
CREATE  NONCLUSTERED INDEX IX_Orders_CustomerId ON Orders(CustomerId);
```
> ⚠️ Too many indexes = slow `INSERT/UPDATE/DELETE`---
### ✅ 2. **Avoid SELECT***
Only retrieve **columns you need**.
```sql
-- ❌ Bad
SELECT * FROM Products;
-- ✅ Good
SELECT Id, Name FROM Products;
```
> Less data = faster IO, especially on large tables.

---

### ✅ 3. **Use WHERE Clause with SARGable Conditions**
SARGable = **Search Argument Able** → SQL can use indexes.
```sql
-- ❌ Not SARGable (function blocks index)
WHERE YEAR(OrderDate) = 2024
-- ✅ SARGable
WHERE OrderDate >= '2024-01-01' AND OrderDate < '2025-01-01'
```
---
### ✅ 4. **Avoid Cursors and Loops**
Use **set-based operations**, not row-by-row.
```sql
-- ❌ Cursor = Slow
-- ✅ Use single UPDATE/INSERT with JOIN or subquery
```
---
### ✅ 5. **Use EXISTS Instead of IN (for subqueries)**
```sql
-- ❌ Slower
SELECT * FROM Orders WHERE CustomerId 
IN (SELECT Id FROM Customers);
-- ✅ Faster
SELECT * FROM Orders WHERE EXISTS (
  SELECT 1 FROM Customers 
    WHERE Customers.Id = Orders.CustomerId
);
```
---
### ✅ 6. **Optimize Joins**
- Join on **indexed columns**
- Avoid joining large tables unnecessarily
- Keep the **smallest, most selective table first**
```sql
SELECT o.Id, c.Name
FROM Orders o
JOIN Customers c ON o.CustomerId = c.Id
WHERE c.IsActive = 1;
```
---
### ✅ 7. **Use LIMIT / TOP or Paging**
Avoid loading 1,000,000 rows into memory.
```sql
SELECT TOP 100 * FROM Products 
ORDER BY CreatedDate DESC;
```
Or use **pagination**:
```sql
-- SQL Server
OFFSET 100 ROWS FETCH NEXT 50 ROWS ONLY;
```
---
### ✅ 8. **Update Statistics & Rebuild Indexes**
Outdated stats and fragmented indexes slow queries.
```sql
-- Update stats
UPDATE STATISTICS Employees;
-- Rebuild indexes
ALTER INDEX ALL ON Employees REBUILD;
```
> Run as scheduled jobs (weekly/monthly) on large tables.

---

### ✅ 9. **Use Query Execution Plan**
In SSMS: click **"Display Estimated Execution Plan"** or `Ctrl+M`
Look for:
- Scans vs. Seeks
- Expensive operations
- Missing indexes (suggested)---
### ✅ 10. **Avoid Scalar Functions in WHERE/JOIN**
```sql
-- ❌ Slower
WHERE dbo.GetDiscount(ProductId) > 10
-- ✅ Inline the logic or use JOIN instead
```
---
### ✅ 11. **Use Temporary Tables Carefully**
Temporary tables can be useful, but:
- Keep them indexed if large
- Avoid creating/dropping in loops---
### ✅ 12. **Archive Old Data**
Move historical data to archive tables or partitions if it's not queried frequently.

---

## 🧠 Summary Table
| Strategy                      | Impact                         |
| ----------------------------- | ------------------------------ |
| Add proper indexes            | Faster search, joins           |
| Avoid `SELECT *`              | Less data transferred          |
| Use `EXISTS`, not `IN`        | Better query plans             |
| SARGable queries              | Indexes can be used            |
| Avoid loops/cursors           | Massive performance boost      |
| Analyze execution plans       | See what's slowing things down |
| Update stats, rebuild indexes | Fixes slowdowns over time      |---
## 🛠️ Bonus Tools
- 📊 **SQL Server Profiler** – monitor live queries
- 🔍 **Database Tuning Advisor** – suggests missing indexes
- 🧪 **Extended Events / Query Store** – analyze long-running queries---
Would you like:
- A checklist for regular SQL performance maintenance?
- An example of rewriting a slow query to make it fast?
- Or tools to monitor live SQL performance in production?
