---
url: sql-p1-0020
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0020  Group By
description: In this post We know about **0020  Group By**
categories:
  - SQL
tags:
  - group
  - by
  - sql
  - basics
companies: []
date: 2014-12-26 18:00:00
lastmod: 2014-12-26 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
   Group By – என்பது விளைவுக் கணத்தை குறிபிட்ட தரவுநிரல் (data column) அடிப்படையில் குழுக்களாக மாற்ற உதவுகிறது. இதில் கண்டிப்பாக ஒரு AGGREGATED Function உபயோகம் செய்யப்பட வேண்டும்.  
## Syntax (வரைவுவரி):
  SELECT col_name_tobeaggregate,aggrigate_functions   FROM table_name GROUP BY col_name;  
## Example (உதாரணம்):  SELECT first_name,SUM(salary)   FROM employees GROUP BY first_name;
