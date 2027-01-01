---
url: sql-p1-0005
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0005 Basics
description: In this post We know about **0005 Basics**
categories:
  - SQL
tags:
  - sql
  - basics
companies: []
date: 2014-11-02 09:00:00
lastmod: 2014-11-02 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
SQL என்பது தரவுத் தளத்தை அணுக உபயோகம் செய்யப்படும் ஒரு திட்டவரைவு (Standard) ஆகும்.  பின்வரும் பதிவுகள் அனைத்தும் SQL பற்றியும் அவற்றை எவ்வாறு உபயோகிப்பது என்பது பற்றியும் விவாதிக்க உள்ளது. முதலில் SQL அடிப்படைகள் பற்றி அறிந்து கொள்வோம்.  நமது எடுத்துக் கட்டுகள் அனைத்தும் MS-SQL server 2005-ல் சோதிக்கப் பட்டு உள்ளன.  SQL Syntax:    நாம் SQL திட்டவார்த்தைகளை (keywords) பெரிய எழுத்துக்களில் (Capital letters) எழுதி உள்ளோம். உதாரணமாக  SELECT * FROM tn_districts;  இதில் உள்ள SELECT, FROM என்னும் வார்த்தைகள், SQL’ல் உள்ள திட்டவார்த்தைகள் (keywords) என்பதைக் கவனிக்க வேண்டும்.  SQL கூற்று அரைப்புள்ளியில் முடிவடைகிறது:    ஒரு சில தரவுத்தளங்கள் SQL கூற்றின் இறுதியில் அரைப்புள்ளியில் முடிவடைகிறது.  ஆனால் MS Access and SQL Server 2000 அரைப்புள்ளி தேவைப்படுவதில்லை.  SQL DML மற்றும் DDL:  SQL என்பது இரண்டு வகையான மொழிகளின் தொகுப்பாக விவரிக்கப்படுகிறது அவைகள  o Data Definition Language – இது ஒரு தரவை உருவாக்குதல் (creation), மாற்றுதல் (Alteration), போன்ற SQL கூற்றுகள் (SQL statements) இதனுள் அடங்கும்.  o Data manipulation language – இதில் எவ்வாறு தரவுகளின் மதிப்புகளில் (domain or values) மாற்றத்தைக் கொண்டு வருவது என்பது பற்றி விளக்குவது ஆகும். இதில் தேர்ந்தெடுத்தல் (selection), நிகழாக்கல் (updation), நீக்குதல் (Deletion), செருகுதல் (insertion) போன்றவை இதனுள் அடங்கும். ஒவ்வொன்றாக பின்வருமாறு காணப போகிறோம். .
