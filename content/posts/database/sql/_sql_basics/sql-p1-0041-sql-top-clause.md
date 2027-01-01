---
url: sql-p1-0041
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0041 TOP Clause
description: In this post We know about **0041 TOP Clause**
categories:
  - SQL
tags:
  - sql
  - top
  - clause
companies: []
date: 2015-03-09 06:00:00
lastmod: 2015-03-09 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
 ஒரு அட்டவணையில் உள்ள முதல் n எண்ணிக்கை கொண்ட தரவுகளை SELECT செய்ய TOP திரவிவார்த்தை (keyword) உபயோகம் செய்யப்படுகிறது.  வரைவுவரி (Syntax):                       SELECT TOP number|percent column_name(s)           FROM table_name                 உதாரணமாக முதல் ஐந்து தரவுப்பதிவுகள் (records) தேர்ந்தெடுக்க,  select * from employees;                       emp_name  emp_title            ---   ---           kuberan  software engineer            sankar  software engineer            saranya  software engineer            narayanan  team leader            rajesh  team leader            sona  software engineer            prabha  software engineer            sona  team leader            kuberan  team leader            prabha  team leader            pushparaj  software engineer           (11 row(s) affected)                  இதில் முதல் ஐந்து தரவுப்பதிவுகளை எடுக்க,  SELECT TOP 5 * FROM employees;                       emp_name  emp_title            ---   ---           kuberan  software engineer            sankar  software engineer            saranya  software engineer            narayanan  team leader            rajesh  team leader           (5 row(s) affected)                  SELECT TOP 2 PERCENT * FROM employees;                       emp_name  emp_title            ---   ---           kuberan  software engineer           (1 row(s) affected)                  MySQL Syntax                       SELECT *           FROM employees            LIMIT 5                 Oracle Syntax                       SELECT column_name(s)           FROM table_name            WHERE ROWNUM <= number               
