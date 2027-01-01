---
url: sql-p1-0032
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0032   Null
description: In this post We know about **0032   Null**
categories:
  - SQL
tags:
  - is
  - 
  - sql
  - basics
companies: []
date: 2015-02-08 06:00:00
lastmod: 2015-02-08 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
  ஒரு அட்டவணையில் பல மதிப்புகளைக் கொண்ட தரவுப்பதிவுகள் (Data Records) இருக்கலாம், அவைகள் அனைத்துமே ஒரு குறிபிட்ட தரவுநிரலுக்கு (Data column) மதிப்புகளைக் கொண்டு இருக்கும் எனச் சொல்வதற்கு இல்லை. இதனை எவ்வாறு அணுகுவது (How to handle) என்பதைப் பற்றி இங்கு சற்று சுர்க்கமாகக் காணப்போகிறோம்.  
## Syntax (வரைவுவரி):
  IS NULL     ஒரு குறிபிட்ட தரவு நிரல் கொண்டு உள்ள மதிப்பு NULL அல்லது இல்லையா என்பதைத் தெரிந்து கொள்ள IS NULL operator உதவுகிறது.   
## Example (உதாரணம்):  ஒரு employee அட்டவணையில் உள்ள last_name null என இருக்கும் தரவுகளைப் பெற பின்வருமாறு தரவுக்கேள்வியை (Query) எழுதலாம்.  SELECT * FROM EMPLOYEE    WHERE last_name IS NULL;     [publicize yahoo]
