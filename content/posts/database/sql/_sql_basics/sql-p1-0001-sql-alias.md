---
url: sql-p1-0001
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0001 Alias
description: In this post We know about **0001 Alias**
categories:
  - SQL
tags:
  - as
  - sql
companies: []
date: 2014-10-18 21:00:00
lastmod: 2014-10-18 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Alias உபயோகித்து ஒரு column அல்லது ஒரு அட்டவணைக்கு புனைப்பெயர் அல்லது மாற்றுப் பெயர் சூட்டிட முடியும்.  இதற்க்கு AS என்னும் திரவிவார்த்தை (keyword) உபயோகம் செய்யப்படுகிறது.     வரைவுவரி (Syntax):                       SELECT column_name(s)           FROM table_name            AS alias_name                 உதாரணமாக,  SELECT emp_name AS 'NAME OF THE EMPLOYEE' FROM employees;                       NAME OF THE EMPLOYEE            ---           kuberan            sankar            saranya            narayanan            rajesh            sona            prabha            sona            kuberan            prabha            pushparaj           (11 row(s) affected)                  மேலும் ஒரு அட்டவனைக்கும் கூட மற்றுப் பெயர் உபயோகம் செய்யலாம். ஒன்றுக்கு மேற்பட்ட அட்டவணைகளை இணைத்து தரவுக்கேள்வி (query) எழுதப்படும் பொழுது மிகவும் பயனுள்ளதாக இருக்கும்.  நாம் புதிதாக persons என்னும் அட்டவணைக் கொண்டு உள்ளோம் எனக் கொள்வோம்.  SELECT * FROM persons;                       per_name  address            ---  --- ---------           sankar  salem            kuberan  trichy            saravanan  dindugal           (3 row(s) affected)                           தற்பொழுது employees என்னும் அட்டவணையில் உள்ள employeeகளுக்கு அவர்களின் இருக்கும் ஊர் பற்றி தெரிந்து கொள்ள விரும்பினால் பின்வருமாறு தரவுக்கேள்வியை எழுதலாம்.  SELECT emp_name,address FROM employees AS emp,persons AS per     WHERE emp.emp_name = per.per_name;                       emp_name  address            ---  -----         kuberan  trichy           sankar  salem            kuberan  trichy           (3 row(s) affected)                
