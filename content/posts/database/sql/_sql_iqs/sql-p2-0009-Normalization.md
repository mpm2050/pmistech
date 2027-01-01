---
url: sql-p2-0009
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Keys
description: In this post We know about **Keys**
categories:
  - SQL
tags:
  - Normalization
companies: []
date: 2015-05-31 15:00:00
lastmod: 2015-05-31 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---







### 📘 **SQL Normalization: A Clear Overview**
**Normalization** is the process of organizing data in a relational database to **reduce redundancy** and **improve data integrity**. It involves dividing large tables into smaller, related tables and defining relationships between them.

---

## 🔢 **Normal Forms (NF)**
There are several **normal forms**. Each form builds on the previous one. Let’s walk through the **first 3 most common ones**:---
### 1️⃣ **First Normal Form (1NF)**
✅ **Requirements:**
- Each column must have **atomic (indivisible)** values.
- Each record (row) must be **unique**.
- No **repeating groups** or arrays.
🔍 **Example Violation:**
| ID  | Name | Phone Numbers |
| --- | ---- | ------------- |
| 1   | Alex | 12345, 67890  |
🚀 **Normalized to 1NF:**
| ID  | Name | Phone Number |
| --- | ---- | ------------ |
| 1   | Alex | 12345        |
| 1   | Alex | 67890        |---
### 2️⃣ **Second Normal Form (2NF)**
✅ **Requirements:**
- Must be in **1NF**.
- No **partial dependency** (non-key column should depend on the **whole primary key**, not part of it).
🔍 **Example Violation (composite key):**
| StudentID | CourseID | StudentName | CourseName |
| --------- | -------- | ----------- | ---------- |
Here, `StudentName` depends only on `StudentID`, and `CourseName` depends only on `CourseID`.
🚀 **Normalized to 2NF:**
- **Students**: `(StudentID, StudentName)`
- **Courses**: `(CourseID, CourseName)`
- **Enrollments**: `(StudentID, CourseID)`---
### 3️⃣ **Third Normal Form (3NF)**
✅ **Requirements:**
- Must be in **2NF**.
- No **transitive dependencies** (non-key columns should not depend on other non-key columns).
🔍 **Example Violation:**
| EmpID | EmpName | DeptID | DeptName |
| ----- | ------- | ------ | -------- |
`DeptName` depends on `DeptID`, not `EmpID`.
🚀 **Normalized to 3NF:**
- **Employees**: `(EmpID, EmpName, DeptID)`
- **Departments**: `(DeptID, DeptName)`---
## 🎯 **Why Normalize?**
| ✅ Pros                         | ⚠️ Cons                       |
| ------------------------------ | ----------------------------- |
| Reduces redundancy             | More joins in queries         |
| Improves data integrity        | Harder to query for reporting |
| Easier updates and consistency | Slight performance overhead   |---
## 🔁 Denormalization?
- Sometimes, for performance (especially in reporting systems), we use **denormalization**: intentionally combining data to reduce joins.

---

## 📌 Summary Table
| Normal Form | Removes                           | Key Rule                           |
| ----------- | --------------------------------- | ---------------------------------- |
| 1NF         | Repeating groups, non-atomic data | Atomic columns                     |
| 2NF         | Partial dependencies              | Fully dependent on primary key     |
| 3NF         | Transitive dependencies           | Non-key columns depend only on key |---
Great question!
You're absolutely right — **4th and 5th Normal Forms (4NF & 5NF)** exist and are important, especially in more complex data models. They’re **less common in everyday database design**, which is why most practical applications stop at **3NF**, but let’s explore them properly:---
## 4️⃣ **Fourth Normal Form (4NF)**
### ✅ Requirement:
- Must be in **Boyce-Codd Normal Form (BCNF)**.
- **No multi-valued dependencies (MVDs)**.
### 💡 What’s a Multi-Valued Dependency?
When **one attribute in a table determines multiple independent values of another**, and these values **aren’t related to each other**.
### 🔍 Example of Violation:
| Student | Language | Hobby   |
| ------- | -------- | ------- |
| John    | English  | Cricket |
| John    | English  | Music   |
| John    | French   | Cricket |
| John    | French   | Music   |
- John speaks 2 languages and has 2 hobbies.
- These are **independent**, but are combined — causing **redundancy**.
### 🚀 Normalized to 4NF:
Split into two tables:
- **StudentLanguages**: `(Student, Language)`
- **StudentHobbies**: `(Student, Hobby)`---
## 5️⃣ **Fifth Normal Form (5NF) / Project-Join Normal Form (PJNF)**
### ✅ Requirement:
- Must be in **4NF**.
- No **join dependencies** that are not implied by the candidate keys.
### 💡 When is 5NF Needed?
When **information is reconstructed from multiple joins**, but **storing the full table introduces redundancy**. It’s rare and mainly occurs in **highly decomposed designs** like:
- Multi-party contracts (e.g., vendor + product + customer)
- Complex manufacturing relationships
### 🔍 Conceptual Example:
A table with these attributes:
- **Company**, **Project**, **Consultant**
Might show:
- Company A uses Consultant X on Project P
- Consultant X works on Project P with Company A
- Company A uses Project P with Consultant X
These can be **represented independently**, and combining them could result in **unintended combinations** unless properly normalized.

---

## 🧠 Summary of All Normal Forms:
| **Normal Form** | **Removes**                                    | **Core Idea**                   |
| --------------- | ---------------------------------------------- | ------------------------------- |
| 1NF             | Repeating groups, arrays                       | Atomic data                     |
| 2NF             | Partial dependencies                           | Full functional dependency      |
| 3NF             | Transitive dependencies                        | Only depends on key             |
| **BCNF**        | Non-trivial dependencies on non-key attributes | Stronger version of 3NF         |
| **4NF**         | Multi-valued dependencies                      | No independent multivalued sets |
| **5NF**         | Join dependencies                              | Decomposable without redundancy |---
### ✅ Why Are 4NF and 5NF Rare?
- Most business use cases don't involve **multi-valued** or **join dependencies**.
- 3NF or BCNF is **sufficient for 95% of real-world applications**.
- Going beyond 3NF can **increase complexity** and reduce performance unless absolutely needed.

---

