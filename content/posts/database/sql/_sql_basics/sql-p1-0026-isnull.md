---
url: sql-p1-0026
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0026 isnull()
description: In this post We know about **0026 isnull()**
categories:
  - SQL
tags:
  - isnull
  - sql
  - basics
companies: []
date: 2015-01-17 12:00:00
lastmod: 2015-01-17 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):

-  IS NULL என்பது ஒரு operator ஆகும். எனவே அதை expression ஆக உபயோகம் செய்ய முடியாது. 
-  இதனை ஈடு செய்யவே isnull() என்னும் செயலி (function) உபயோகம் செய்யப்படுகிறது.  

## Syntax (வரைவுவரி):

  SELECT isnull(column_name,'replace_chars') FROM TABLE_NAME;  

## Example (உதாரணம்):  

SELECT isnull(salary,'0') FROM employee;  

## How do (எப்படிச் செய்வது):
  
  - ஒரு அட்டவணையில் first name மற்றும் last name இருக்கின்றது. 
  - நாம் இரண்டு தரவுநிரல் மதிப்புகளையும் இணைத்து விளைவுக்கணத்தைப் (resultset) பெற வேண்டும் அதனை எவ்வாறு செய்வது?  இந்தக் கேள்விக்கு எளிய முறையில் நான் பதில் அளித்தேன். 
  
  அதாவது  SELECT first_name + last_name from employee;  ஆனால் இந்தப் பதில் தவறு என்பதை நான் கணினியில் இந்த தரவுக் கேள்வியை இட்டுப் பார்க்கும் பொழுது தெரிந்து கொண்டேன். அதாவது first_name, அல்லது last_name இவைகள் இரண்டுமே அல்லது இவற்றில் ஒன்றின் மதிப்பு NULL என இருக்கும் பொழுது அதில் வெளிவரும் மதிப்பும் NULL ஆகவே இருந்தது. பின்வரும் NULL சேர்ப்பு அட்டவணையைக் காணவும்.  
  
| first_name |       last_name    |    combined_name |
|---|---|---|
| NULL       | VALUE              |    NULL          |       
| VALUE      |  NULL              |    NULL          |       
| NULL       | VALUE              |     NULL         |        
| NULL       | NULL               |      NULL        |         
| value1     |   value2           |      value1value2|         


இப்படிப்பட்ட தருணங்களில் isnull செயலி பயன்படுகிறது.  

SELECT isnull(first_name,' ') + isnull(last_name,' ') from employee; 
