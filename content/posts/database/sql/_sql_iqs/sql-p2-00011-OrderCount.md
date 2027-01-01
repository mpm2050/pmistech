---
url: sql-p2-00011
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Order count for customers under the age of 20
description: In this post We know about **Order count for customers under the age of 20**
categories:
  - SQL
tags:
  - Salary
companies: []
date: 2015-04-18 03:00:00
lastmod: 2015-04-18 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


Order- Id, Name, Price
Customer- Id, Name, Age, OrderId
Find out CustomerDetails Age < 20 OrderCount 
To get the **order count for customers under the age of 20**, based on your schema, you can use a SQL query like this:
### 🧾 Tables
- **Order**: `Id`, `Name`, `Price`
- **Customer**: `Id`, `Name`, `Age`, `OrderId`
### 🧮 SQL Query
```sql
SELECT 
    c.Id AS CustomerId,
    c.Name AS CustomerName,
    COUNT(o.Id) AS OrderCount
FROM 
    Customer c
JOIN 
    [Order] o ON c.OrderId = o.Id
WHERE 
    c.Age < 20
GROUP BY 
    c.Id, c.Name;
```
### 🔍 What This Does
- Filters customers whose `Age < 20`
- Joins them with the `Order` table using `OrderId`
- Counts how many orders each qualifying customer has placed
If a customer can have **multiple orders**, and `OrderId` in `Customer` is not sufficient, you might need a **junction table** or a one-to-many relationship setup. > Next if that’s the case, and I’ll adjust the query accordingly.
Want me to visualize this with sample data?
