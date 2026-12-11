---
url: "sql-p1-0040"
title: "SQL BASICS"
subtitle: "0040 SUM()"
date: "2012-08-13 10:17:40"
description: ""
chapters:
  - "SQL BASICS"
categories:
  - "SQL"
tags:
  - "sql"
  - "basics"
  - "sum"
---
## Definition (வரையறை):
   ஒரு நிரலின் மொத்த மதிப்பைப் பெற SUM() உபயோகம் செய்யப்படுகிறது.  
## Syntax (வரைவுவரி):
   SELECT SUM(col_name) AS [TOTAL SALARY] FROM table_name;  
## Example (உதாரணம்):   SELECT SUM(salary) AS [TOTAL SALARY] FROM employees;  TOTAL SALARY       --- ----     19100   (1 row(s) affected)   குறிப்பு:  SUM(operant)  - operant என்பது எண் மதிப்பாக மட்டுமே இருக்க வேண்டும்.
