---
url: sql-p2-0016
title: SQL Practical
chapters:
  - SQL Practical
subtitle: SQL  Department-wise Hike using query
description: In this post We know about **SQL  Department-wise Hike using query**
categories:
  - SQL
tags:
  - inner
  - join
  - joins
  - sql
companies: []
date: 2015-06-04 06:00:00
lastmod: 2015-06-04 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


Question: Assign hike for department 60 as 10% and for department 20%.   

 Given tables:  Employees


DEPARTMENT_ID DEPARTMENT_NAME 
------------- ----------------
10            ADMINISTRATION  
20            MARKETTING      
50            SHIPPING        
60            IT              
80            SALES           
90            EXECUTIVE       
110           ACCOUNTING      
190           CONTRACTING     
(8 row(s) affected)
Department
last_name     salary   DEPARTMENT_ID
------------- -------- -------------
KING          24000.00 90
KOCHHAR       17000.00 90
DE HANN       17000.00 90
Hartstein     17000.00 60
Goyal         3500.00  60
(5 row(s) affected)
last_name    salary     DEPARTMENT_ID  hike
------------ ---------- -------------- ----------
Hartstein    17000.00   60             3400.00000
Goyal        3500.00    60             700.00000
KING         24000.00   90             2400.00000
KOCHHAR      17000.00   90             1700.00000
DE HANN      17000.00   90             1700.00000
(5 row(s) affected)
``` sql
SELECT e.last_name
	,e.salary
	,E.DEPARTMENT_ID
	,CASE 
		WHEN E.DEPARTMENT_ID = 90
			THEN e.salary * 0.1
		WHEN E.DEPARTMENT_ID = 60
			THEN e.salary * 0.2
		END AS hike
FROM employees e
INNER JOIN departments d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
```
