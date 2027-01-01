---
url: sql-p2-0007
title: SQL Practical
chapters:
  - SQL Practical
subtitle: JOINs
description: In this post We know about **JOINs**
categories:
  - SQL
tags:
  - JOINs
companies: []
date: 2015-05-24 09:00:00
lastmod: 2015-05-24 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🔗 **SQL JOINs Explained (With Examples)**
JOINs in SQL are used to **combine rows** from two or more tables based on **related columns** (typically primary and foreign keys).

---

## 📘 **Types of JOINs**
| JOIN Type           | Description                                                            |
| ------------------- | ---------------------------------------------------------------------- |
| **INNER JOIN**      | Returns only matching rows from both tables                            |
| **LEFT JOIN**       | Returns all rows from the left table + matching rows from right        |
| **RIGHT JOIN**      | Returns all rows from the right table + matching rows from left        |
| **FULL OUTER JOIN** | Returns all rows from both tables, with `NULL` where there's no match  |
| **CROSS JOIN**      | Returns **Cartesian product** (every row from A with every row from B) |
| **SELF JOIN**       | Joins a table with itself                                              |---
### 🔍 **1. INNER JOIN**
Returns rows where **matches exist** in both tables.
```sql
SELECT Orders.OrderID, Customers.CustomerName
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
```
---
### 🔍 **2. LEFT JOIN (or LEFT OUTER JOIN)**
Returns **all rows from the left** table + matched rows from the right.
```sql
SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;
```
If no match: `OrderID` will be `NULL`.

---

### 🔍 **3. RIGHT JOIN (or RIGHT OUTER JOIN)**
Returns **all rows from the right** table + matched rows from the left.
```sql
SELECT Orders.OrderID, Customers.CustomerName
FROM Orders
RIGHT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
```
---
### 🔍 **4. FULL OUTER JOIN**
Returns all rows from **both tables**, with `NULL` where no match exists.
```sql
SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
FULL OUTER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;
```
> Note: Not all databases support FULL OUTER JOIN (e.g., SQLite doesn't).

---

### 🔍 **5. CROSS JOIN**
Returns **all possible combinations** (Cartesian product).
```sql
SELECT A.Name, B.Category
FROM Products A
CROSS JOIN Categories B;
```
---
### 🔍 **6. SELF JOIN**
A table joined with itself (aliasing is required).
```sql
SELECT A.EmployeeName AS Employee, B.EmployeeName AS Manager
FROM Employees A
JOIN Employees B ON A.ManagerID = B.EmployeeID;
```
---
## 🧠 JOIN Visualization
```
-- INNER JOIN
A ∩ B
-- LEFT JOIN
A + (A ∩ B)
-- RIGHT JOIN
B + (A ∩ B)
-- FULL OUTER JOIN
A ∪ B
-- CROSS JOIN
All combinations (A x B)
```
---
## ✅ Best Practices
- Use **`ON`** for joining keys (`ON A.Id = B.AId`)
- Use **`WHERE`** for filtering conditions
- Always alias tables (`A`, `B`) for readability in complex joins
- Consider **indexing** join columns for performance---
Would you like:
- SQL JOIN cheat sheet?
- Real-world join use cases (e.g., sales + customer + product)?
- JOINs in Entity Framework LINQ?
