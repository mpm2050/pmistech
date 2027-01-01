---
url: sql-p2-0020
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Common SP Refactoring Tasks
description: In this post We know about **Common SP Refactoring Tasks**
categories:
  - SQL
tags:
  - தரவுத்தள
  - இயல்பாக்கம்
companies: []
date: 2015-06-18 18:00:00
lastmod: 2015-06-18 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


Stored Procedure (SP) Refactoring means improving the stored procedure's code structure without changing its business behavior.


## 1. Remove Duplicate Queries

**Before:**

```sql
IF @Type = 'A'
BEGIN
    SELECT * FROM Employee WHERE Active = 1
END
ELSE
BEGIN
    SELECT * FROM Employee WHERE Active = 1
END
```


**After:**

```sql
SELECT * FROM Employee
WHERE Active = 1;
```

## 2. Avoid SELECT *

**Before:**

```sql
SELECT * FROM Employee;
```


**After:**

```sql
SELECT EmployeeId,
       EmployeeName,
       DepartmentId
FROM Employee;
```


Benefits:

Better performance
Easier maintenance

## 3. Replace Nested IF Statements

**Before:**

```sql
IF @Status = 1
BEGIN
   IF @Type = 'A'
   BEGIN
      -- code
   END
END
```


**After:**

```sql
IF @Status = 1 AND @Type = 'A'
BEGIN
   -- code
END
```

## 4. Use Meaningful Variable Names

**Before:**

```sql
DECLARE @x INT;
DECLARE @y VARCHAR(50);
```


**After:**

```sql
DECLARE @EmployeeId INT;
DECLARE @EmployeeName VARCHAR(50);
```

## 5. Replace Cursors with Set-Based Queries

**Before:**

```sql
DECLARE cur CURSOR FOR
SELECT EmployeeId FROM Employee
```


**After:**

```sql
UPDATE Employee
SET Status = 'Active'
WHERE Status IS NULL;
```


Set-based queries are usually much faster.

## 6. Use TRY-CATCH

**Before:**

```sql
INSERT INTO Employee(...)
```

**After:**

```sql
BEGIN TRY
    INSERT INTO Employee(...)
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE();
END CATCH
```

## 7. Move Repeated Logic to a Function/SP

**Before:**

Same salary calculation repeated 5 times.

**After:**
```sql
SELECT dbo.fn_CalculateSalary(EmployeeId)
```

## 8. Improve Temporary Table Usage

**Before:**

```sql
CREATE TABLE #Temp(...)
```

Used only for a small dataset.

**After:**

```sql
DECLARE @Temp TABLE(...)
```

when appropriate.

Example Refactoring

**Before:**

```sql
ALTER PROC GetEmployee
AS
BEGIN
    SELECT * FROM Employee WHERE Active=1

    IF @@ROWCOUNT > 0
    BEGIN
        SELECT * FROM Employee WHERE Active=1
    END
END
```


**After:**


```sql
ALTER PROC GetEmployee
AS
BEGIN
    SET NOCOUNT ON;

    SELECT EmployeeId,
           EmployeeName,
           DepartmentId
    FROM Employee
    WHERE Active = 1;
END
```

## Interview Definition

"Stored Procedure refactoring is the process of improving readability, maintainability, performance, and code quality of an existing stored procedure without changing its functional behavior."
