---
url: sql-p1-0031
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0031   NOT NULL
description: In this post We know about **0031   NOT NULL**
categories:
  - SQL
tags:
  - not
  - 
  - sql
companies: []
date: 2015-02-04 15:00:00
lastmod: 2015-02-04 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஓர் அட்டவணையில் (table) உள்ள ஒரு நிரல் (Column) NULL (ஒன்றும் இல்லை) மதிப்புகளையே கொண்டு இருக்கும். ஒரு குறிபிட்ட அட்டவணை நிரல் (table column) NULL மதிப்புகளைக் கொண்டு இருக்கக் கூடாது என எண்ணுகிறோம் எனக் கொள்வோம். உதாரணமாக, ஒரு persons என்னும் அட்டவணையை எடுத்துக் கொள்வோம், இதில் பெயர் நிரல் (column) கட்டாயமாக ஒரு குறிபிட்ட மதிப்பைக் கொண்டு இருக்க வேண்டும் அவாறு இல்லை என்றால் அந்த குறிப்பிட்ட தரவுப்பதிவு (record) அர்த்தமற்றதாக ஆகி விடும். இவாறான சமயங்களில் நாம் NOT NULL என்னும் கட்டுப்பாடை விதிக்க முடியும்.  வரைவுவரி (Syntax):                       
CREATE  TABLE Persons            (             Per_Id int NOT NULL,             LastName varchar(255) NOT NULL,          ………            )                 உதாரணமாக, நாம் முன்னமே cus_id என்னும் நிரலை customer என்னும் அட்டவணையில் வைத்து உள்ளோம் எனக் கொள்வோம். அதனை NOT NULL என மாற்ற  ALTER TABLE customers   ALTER COLUMN cus_id int NOT NULL
