---
url: sql-p1-0025
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0025 INSERT INTO Statement
description: In this post We know about **0025 INSERT INTO Statement**
categories:
  - SQL
tags:
  - insert
  - into
  - sql
companies: []
date: 2015-01-13 21:00:00
lastmod: 2015-01-13 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு அட்டவணையில் (table) புதியத் தரவுகளைச் சேர்க்க INSERT INTO உபயோகம் செய்யப்படுகிறது.  வரைவுவரி (Syntax):              ஒரு அட்டவணையில் உள்ள அனைத்து நிரல்களையும் (Columns) கொண்டு புதியத் தரவுகளை சேர்க்க                    INSERT INTO table_name             VALUES (value1, value2, value3,...)          அல்லது குறிப்பிட்ட நிரல்களை மட்டும் கொண்டு புதியத் தரவைச் சேர்க்க பின்வரும் வரைவுவரி உபயோகம் செய்யப்படுகிறது.          INSERT INTO table_name (column1, column2, column3,...)             VALUES (value1, value2, value3,...)                 employees என்னும் அட்டவணையில் புதியத் தரவைச் சேர்க்க,  employees என்னும் அட்டவையில் உள்ள நிரல்கள் பின்வருமாறு உள்ளன,  sp_help employees;                       Column_name             ------           emp_name            emp_title                 முழுவதும் கொண்ட ஒரு புதியத் தரவைச் சேர்க்க,  INSERT INTO employees VALUES('pushparaj','software engineer');                       (1 row(s) affected)          select * from employees;          emp_name  emp_title            ---   ---           kuberan  software engineer            sankar  software engineer            saranya  software engineer            narayanan  team leader            rajesh  team leader            sona  software engineer            prabha  software engineer            sona  team leader            kuberan  team leader            prabha  team leader            pushparaj  software engineer           (11 row(s) affected)                  மேலும் குறிப்பிட்ட நிரல் கொண்ட மதிப்புகளை மட்டும் சேர்க்க,  INSERT INTO employees (emp_name) VALUES('subramaniyan');                       emp_name  emp_title            ---   ---           kuberan  software engineer            sankar  software engineer            saranya  software engineer            narayanan  team leader            rajesh  team leader            sona  software engineer            prabha  software engineer            sona  team leader            kuberan  team leader            prabha  team leader            pushparaj  software engineer            subramaniyan  NULL           (12 row(s) affected)                
