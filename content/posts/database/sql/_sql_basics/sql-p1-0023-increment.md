---
url: sql-p1-0023
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0023  Increment
description: In this post We know about **0023  Increment**
categories:
  - SQL
tags:
  - identity
  - increment
  - sql
  - basics
companies: []
date: 2015-01-06 15:00:00
lastmod: 2015-01-06 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## Definition (வரையறை):
  IDENDITY மூலம் ஒரு தரவுநிரலின் (data column) மதிப்பை தன்-அதிகரிப்பு (Auto Increment) மூலம் விவரிக்க முடியும்.  
## Syntax (வரைவுவரி):
  IDENTITY(start_seed,increment_value)     start_seed - முதல் மதிப்பு    increment_value - ஒவ்வொரு முறையும் அடுத்த தரவுப் பதிவிற்க்குரிய (Next record) அதிகரிப்பு மதிப்பு.   
CREATE  TABLE table_name   (    ……………………………..    table_id PRIMARY KEY IDENDITY,    ……………………………….    );  
## Example (உதாரணம்): 
CREATE  TABLE employee  (  ……………………………..  emp_id PRIMARY KEY IDENDITY,  ……………………………….  );   
## How do (எப்படிச் செய்வது):
  ஒரு தரவுநிரலை எவ்வாறு அதன் மதிப்புகளை தானாக increment seythu செருகல் (insert) செய்து கொள்ளும்? அதனை எவ்வாறு செய்வாய்?
