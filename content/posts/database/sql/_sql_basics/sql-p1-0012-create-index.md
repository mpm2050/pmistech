---
url: sql-p1-0012
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0012   CREATE  Index
description: In this post We know about **0012   CREATE  Index**
categories:
  - SQL
tags:
  - create
  - index
  - index
  - sql
  - basics
companies: []
date: 2014-11-27 18:00:00
lastmod: 2014-11-27 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
  SQL சுட்டிகள் (Indexes) என்பது தரவுகளை சீக்கிரம் பெற உதவுகிறது. இதன் மூலம் ஒரு அட்டவணையை முழுவதுமாக படிக்காமலேயே (without read) தரவை மிக விரைவாகப் பெற முடியும்.  
## Syntax (வரைவுவரி):
  
CREATE  INDEX:     
CREATE  INDEX index_name      ON table_name (column_name)   
CREATE  UNIQUE INDEX:     
CREATE  UNIQUE INDEX index_name    ON table_name (column_name)   
## Example (உதாரணம்):     
CREATE  INDEX index_emp_id        ON Employee(emp_id)   
## How do (எப்படிச் செய்வது):
  ஒரு அட்டவணையில் அதிகபட்ச தரவுப் பதிவுகள் உள்ளன அவற்றை அணுகும பொழுது அதிக நேரம் எடுத்துக் கொள்கிறது. இதனை எவ்வாறு சரி செய்வது?  அல்லது  ஒரு அட்டவணையை ஒரு gridView’ல் display செய்கிறோம் அப்போது அதிக நேரம் எடுத்துக் கொள்கிறது. இதனை எவ்வாறு சரி செய்வாய்?     அந்த குறிப்பிட்ட அட்டவணைக்கு உரிய INDEX ஒன்றை உருவாக்குவதன் மூலம் நாம் தரவு பெறுதல் வேகத்தை அதிகரிக்க முடியும்.   INDEXES எந்த நுட்பத்தைப் பயன் படுத்தி வேகத்தை அதிகரிக்கிறது? (இந்தக் கேள்வி மிக அரிதாக கேட்கப்பட்டது)     B-TREE (Binary Tree) உபயோகித்து indexes பெறுதல் வேகத்தை அதிகரிக்கிறது.   [publicize yahoo]
