---
url: sql-p1-0021
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0021  HAVING
description: In this post We know about **0021  HAVING**
categories:
  - SQL
tags:
  - group
  - by
  - having
  - sql
  - basics
  - where
  - clause
companies: []
date: 2014-12-30 09:00:00
lastmod: 2014-12-30 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
   group by உபயோகம் செய்யும் பொழுது where CLAUSE உபயோகம் செய்ய முடியாது. அதற்குப் பதிலாக HAVING என்னும் செயலி உபயோகம் செய்யப்படுகிறது.  
## Syntax (வரைவுவரி):
   SELECT col_name,aggregate_functions    FROM tab_name    HAVING aggregate_function condition value  
## Example (உதாரணம்):  SELECT first_name,SUM(salary)   FROM employees GROUP BY first_name     HAVING sum(salary) < 3000;
