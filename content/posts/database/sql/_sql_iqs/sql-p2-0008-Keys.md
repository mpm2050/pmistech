---
url: sql-p2-0008
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Keys
description: In this post We know about **Keys**
categories:
  - SQL
tags:
  - Keys
companies: []
date: 2015-05-28 00:00:00
lastmod: 2015-05-28 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🔑 **SQL Keys Explained**
In SQL and relational database design, **keys** are used to **uniquely identify rows** in a table and enforce **relationships** and **integrity**.
Here’s a breakdown of the most important types of keys:---
## 1️⃣ **Primary Key**
✅ Uniquely identifies each row in a table.  
✅ **Cannot be NULL** and must be **unique**.

```sql
CREATE  TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100)
);
```
📌 **Only one primary key per table**, but it can consist of **multiple columns** (composite key).

---

## 2️⃣ **Candidate Key**
✅ Any column (or set of columns) that can **uniquely identify a row**.  
✅ A table can have **multiple candidate keys**.  
✅ **One candidate key becomes the Primary Key**, others are **alternate keys**.
```text
Example:
- Email and StudentID can both uniquely identify a student.
- Either could be the primary key — both are candidate keys.
```
---
## 3️⃣ **Alternate Key**
✅ A **candidate key that is not selected** as the primary key.  
✅ Can still be made **unique** using a constraint.

```sql
CREATE  TABLE Employees (
    EmpID INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE  -- alternate key
);
```
---
## 4️⃣ **Foreign Key**
✅ A key used to **link two tables together**.  
✅ Points to the **primary key** in another table.  
✅ Enforces **referential integrity**.

```sql
CREATE  TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
```
---
## 5️⃣ **Composite Key**
✅ A **primary key made up of more than one column**.  
✅ Used when a single column is not enough to uniquely identify a row.

```sql
CREATE  TABLE Enrollment (
    StudentID INT,
    CourseID INT,
    PRIMARY KEY (StudentID, CourseID)
);
```
---
## 6️⃣ **Super Key**
✅ Any set of attributes that can uniquely identify a row.  
✅ **Includes** primary key, candidate keys, and any **supersets** of those.
```text
If (StudentID) is a candidate key,
then (StudentID, Name) is a super key — but not minimal.
```
---
### 🔁 Summary Table
| **Key Type**  | **Definition**                                  |
| ------------- | ----------------------------------------------- |
| Primary Key   | Uniquely identifies a row; only one per table   |
| Candidate Key | Any unique identifier; can be more than one     |
| Alternate Key | Candidate key not chosen as primary             |
| Foreign Key   | Links to primary key in another table           |
| Composite Key | Primary key made of multiple columns            |
| Super Key     | Any set of columns that uniquely identify a row |---
Would you like a **diagram** of how these keys work together in a relational schema?
