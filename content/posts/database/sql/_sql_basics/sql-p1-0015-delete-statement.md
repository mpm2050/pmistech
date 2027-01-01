---
url: sql-p1-0015
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0015   DELETE Statement
description: In this post We know about **0015   DELETE Statement**
categories:
  - SQL
tags:
  - delete
  - sql
companies: []
date: 2014-12-08 15:00:00
lastmod: 2014-12-08 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு அட்டவணையில் உள்ள தரவுகளை அழிக்க அல்லது குறிப்பிட்ட நிபந்தனைகள் கொண்ட தரவுகளை அழிக்க DELETE statement உபயோகம் செய்யப்படுகிறது.  வரைவுவரி (Syntax):                       DELETE FROM table_name           WHERE some_column=some_value                 உதாரணமாக subramaniyan என்னும் பெயர் கொண்ட தரவுநிரை(datarow) delete செய்ய  DELETE FROM employees   WHERE emp_name = 'subramaniyan';              (1 row(s) affected)         select * from employees;                     emp_name  emp_title            ---   ---           kuberan  software engineer            sankar  software engineer            saranya  software engineer            narayanan  team leader            rajesh  team leader            sona  software engineer            prabha  software engineer            sona  team leader            kuberan  team leader            prabha  team leader            pushparaj  software engineer           (11 row(s) affected)                  கட்டாயமாக WHERE clause உபயோகம் செய்யப்பட வேண்டும் இல்லாவிட்டால் அட்டவணையில் உள்ள அனைத்து தரவுகளும் அழிக்கப்பட்டு விடும்.  DELETE FROM table_name     or    DELETE * FROM table_name
