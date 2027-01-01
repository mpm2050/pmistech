---
url: sql-p1-0040
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0040 SUM()
description: In this post We know about **0040 SUM()**
categories:
  - SQL
tags:
  - sql
  - basics
  - sum
companies: []
date: 2015-03-05 15:00:00
lastmod: 2015-03-05 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
   ஒரு நிரலின் மொத்த மதிப்பைப் பெற SUM() உபயோகம் செய்யப்படுகிறது.  
## Syntax (வரைவுவரி):
   SELECT SUM(col_name) AS [TOTAL SALARY] FROM table_name;  
## Example (உதாரணம்):   SELECT SUM(salary) AS [TOTAL SALARY] FROM employees;  TOTAL SALARY       --- ----     19100   (1 row(s) affected)   குறிப்பு:  SUM(operant)  - operant என்பது எண் மதிப்பாக மட்டுமே இருக்க வேண்டும்.
