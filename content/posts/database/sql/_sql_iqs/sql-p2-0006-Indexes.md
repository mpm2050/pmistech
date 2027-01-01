---
url: sql-p2-0006
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Indexes
description: In this post We know about **Indexes**
categories:
  - SQL
tags:
  - Indexes
companies: []
date: 2015-05-20 18:00:00
lastmod: 2015-05-20 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Here's a clear comparison between **Clustered Index** and **Non-Clustered Index**, often asked in **database or SQL-related interviews**:---
### ? **1. Clustered Index**
- **Definition**:  
  A **Clustered Index** determines the **physical order** of data in a table. A table **can have only one** clustered index.
- **Think of it like**:  
  A **phone book** sorted by last name ? the data **is stored in sorted order**.
- **Key Characteristics**:
  
  - Physically reorders the data in the table.
  
  - Fast for range-based queries (e.g., `BETWEEN`, `>=`, `<=`).
  
  - Automatically created on the **primary key** by default (in most databases).
  
  - One per table.
- **Example**:
  
  ```sql
  
CREATE  CLUSTERED INDEX idx_EmployeeId
  ON Employees(EmployeeId);
  ```
---
### ? **2. Non-Clustered Index**
- **Definition**:  
  A **Non-Clustered Index** is a **separate structure** from the table that stores a pointer (row locator) to the actual data.
- **Think of it like**:  
  An **index at the back of a book** ? it tells you where to find things, but the content itself is somewhere else.
- **Key Characteristics**:
  
  - Does **not change the order** of physical data.
  
  - Can have **multiple non-clustered indexes** on a table.
  
  - Contains a copy of the indexed columns + pointer to the data row.
  
  - Slightly slower than clustered index for lookups.
- **Example**:
  
  ```sql
  
CREATE  NONCLUSTERED INDEX idx_LastName
  ON Employees(LastName);
  ```
---
### ? **Quick Comparison Table**
| Feature                  | Clustered Index           | Non-Clustered Index                         |
| ------------------------ | ------------------------- | ------------------------------------------- |
| Data storage             | Sorted in index order     | Separate structure with pointer to data     |
| Number allowed per table | One                       | Many                                        |
| Speed                    | Faster for range queries  | Slower for range, faster for exact match    |
| Automatically created on | Primary Key (by default)  | Not automatic                               |
| Pointer to data          | Data is part of the index | Index contains a pointer to actual data     |
| Use case                 | Sorting, large reads      | Quick lookups on columns not in primary key |---
Would you like a **real-world example with execution plan analysis** or a **sample interview scenario** to practice this concept?
