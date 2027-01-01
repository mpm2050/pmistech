---
url: sql-p1-0007
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0007   CHECK
description: In this post We know about **0007   CHECK**
categories:
  - SQL
tags:
  - check
  - sql
companies: []
date: 2014-11-09 15:00:00
lastmod: 2014-11-09 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Sql Check தரவுக்கட்டளை (command) ஒரு தரவுநிரலில் (டேபிள் column) இடப்படும் மதிப்புகள் அனைத்தும் குறிபிட்ட விதிமுறையை சார்ந்து அமைகின்றனவா என்பதை பரிசோதிக்கும்.  உதாரணமாக ஒரு column தேதியை பதிவு செய்து வைக்க உபயோகிக்கிறோம் என வைத்துக் கொள்வோம். அப்போது ஒரு சில் பயனர்கள் 31 க்கு மேல் இடுகிறார்கள் என வைத்துக் கொள்வோம். சாதாரணமாக நமது தரவுத் தளமும் அந்த மதிப்பை பதிவு செய்து கொள்ளும். ஆனால் உண்மையில் எந்த ஒரு தேதியும் 31 க்கு மேல் இருப்பதில்லை. இதனை தரவுத்தளத்தில் குறிப்பிட SQL CHECK உபயோகம் செய்யப்படுகிறது.     வரைவுவரி (Syntax):  
CREATE  TABLE table_name  (……………………..  col_name [data_type] NOT NULL CHECK(condition),  ………………………..);     உதாரணமாக, தேதியை பரிசோதிக்க,  
CREATE  TABLE customer_info  (……………………..  date int NOT NULL CHECK(date<31),  ………………………..);  இதனை ALTER TABLE’ல் குறிப்பிட்டால்,  ALTER TABLE Persons      ADD CONSTRAINT chk_Person CHECK (P_Id>0 AND City='Sandnes')  இதனை DROP செய்ய,  ALTER TABLE Persons    
