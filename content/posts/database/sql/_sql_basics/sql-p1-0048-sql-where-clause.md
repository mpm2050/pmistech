---
url: sql-p1-0048
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0048 WHERE Clause
description: In this post We know about **0048 WHERE Clause**
categories:
  - SQL
tags:
  - sql
  - where
  - clause
companies: []
date: 2015-03-31 00:00:00
lastmod: 2015-03-31 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு குறிப்பிட்ட கட்டுப்பாடுகளை கொண்ட அட்டவணையின் தரவுகளைப் பெற WHERE Clause உபயோகம் செய்யப்படுகிறது.     வரைவுவரி (Syntax);                       SELECT column_name(s)            FROM table_name             WHERE column_name operator value                    SELECT * FROM employees WHERE emp_title = 'team leader';                          emp_name  emp_title             ---   ---            narayanan  team leader             rajesh  team leader             sona  team leader             kuberan  team leader             prabha  team leader           (5 row(s) affected)                  Operators Allowed in the WHERE Clause  With the WHERE clause, the following operators can be used:              Operator        Description                  =        Equal                  <>        Not equal                  >        Greater than                  <        Less than                  >=        Greater than or equal                  <=        Less than or equal                  BETWEEN        Between an inclusive range                  LIKE        Search for a pattern                  IN        To specify multiple possible values for a column          Note: In some versions of SQL the <> operator may be written as !=
