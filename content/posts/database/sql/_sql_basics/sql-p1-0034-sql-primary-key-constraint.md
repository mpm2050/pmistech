---
url: sql-p1-0034
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0034 PRIMARY KEY CONSTRAINT
description: In this post We know about **0034 PRIMARY KEY CONSTRAINT**
categories:
  - SQL
tags:
  - primary
  - key
  - sql
companies: []
date: 2015-02-15 12:00:00
lastmod: 2015-02-15 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
முதன்மைத்திரவி அல்லது SQL PRIMARY KEY என்பது தரவுப் பதிவுகளை ஒரு அட்டவணையில் தனித்தன்மையுடன் திகழ்வதை உறுதி செய்கிறது. ஒரு PRIMARY KEY என்பது பின்வருவணவர்ரை உறுதி செய்கிறது.     PRIMARY KEY தனிப்பட்ட மதிப்புகளையே கொண்டு இருக்கும்.     PRIMARY KEY என்பது ஏதேனும் ஒரு மதிப்பைக் கொண்டு இருக்கும். முக்கியமாக மதிப்பற்ற (NULL) நிலையில் இருக்காது.     ஒரு அட்டவணை ஒரே ஒரு PRIMARY KEY  மட்டுமே கொண்டு இருக்கும்.    உதாரணமாக,                       
CREATE  TABLE add_info            (             cus_id int NOT NULL PRIMARY KEY,             last_name varchar(25),             first_name varchar(25),             address varchar(50)             );                 ALTER TABLE மூலம் முன்னமே உருவாக்கப்பட்ட ஒரு அட்டவணைக்கு PRIMARY KEY உருவாக்க முடியும்.  MySQL / SQL Server / Oracle / MS Access:  ALTER TABLE add_info    ADD PRIMARY KEY (cus_id)  To allow naming of a PRIMARY KEY constraint, and for defining a PRIMARY KEY constraint on multiple columns, use the following SQL syntax:  MySQL / SQL Server / Oracle / MS Access:  ALTER TABLE add_info    ADD CONSTRAINT pk_cus_ID PRIMARY KEY (cus_id,last_name);     உதாரணமாக   ALTER TABLE customers   ADD CONSTRAINT pk_cus_id     PRIMARY KEY(cus_id)
