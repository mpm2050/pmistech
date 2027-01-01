---
url: sql-p1-0036
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0036 Select
description: In this post We know about **0036 Select**
categories:
  - SQL
tags:
  - select
  - sql
companies: []
date: 2015-02-22 18:00:00
lastmod: 2015-02-22 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு குறிப்பிட்ட தரவுஅட்டவணையில் உள்ள தரவுமதிப்புகளை (values) தேர்ந்தெடுத்துக் காண SELECT statement பயன்படுகிறது.  வரைவுவரி (Syntax):                       SELECT column_name(s)              FROM table_name          மேலும்           SELECT * FROM table_name                    உதாரணமாக பின்வரும் எடுத்துக்காட்டைக் காண்போம்,  SELECT * FROM tn_districts;  SELECT dis_name FROM tn_districts;  இதன் Output பின்வருமாறு உள்ளது.                       dis_name            --- ---          Ariyalur           Chennai           Coimbatore           Cuddalore           Dharmapuri           Dindigul           Erode           Kancheepuram           Kanyakumari           Karur           Krishnagiri           Madurai           Nagapattinam           Namakkal           Perambalur           Pudukottai           Ramanathapuram           Salem           Sivaganga           Thanjavur           The Nilgiris           Theni           Thiruvallur           Thiruvannamalai           Thiruvarur           Thirunelveli           Tiruppur           Trichirappalli           Tuticorin           Vellore           Villupuram           Virudhunagar           (32 row(s) affected)                 குறிப்பு: asterisk (*) இது அனைத்து நிரல்களையும் (columns) தேர்ந்தெடுக்க உபயோகம் செய்யப்படுகிறது.
