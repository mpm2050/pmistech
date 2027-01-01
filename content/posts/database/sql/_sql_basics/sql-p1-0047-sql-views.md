---
url: sql-p1-0047
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0047 Views
description: In this post We know about **0047 Views**
categories:
  - SQL
tags:
  - sql
  - basics
  - view
companies: []
date: 2015-03-27 09:00:00
lastmod: 2015-03-27 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
   VIEWS என்பது மறைமுக அட்டவனையாகும் (Virtual Table). இதன் தரவு மதிப்புகள் அனைத்தும் மற்றொரு உண்மை அட்டவணையில் இருந்து பெறப்பட்டு காண்பிக்கப்படுகிறது.  
## Syntax (வரைவுவரி):
  
CREATE  VIEW     
CREATE  VIEW view_name AS     SELECT column_name(s)      FROM table_name      WHERE condition   Updating a View     
CREATE  OR REPLACE VIEW view_name AS     SELECT column_name(s)      FROM table_name      WHERE condition   
## Example (உதாரணம்):   
CREATE  VIEW view_empoyee   AS    SELECT * FROM EMPLOYEES    WHERE SALARY > 2000;  
## How do (எப்படிச் செய்வது):
     [publicize yahoo]
