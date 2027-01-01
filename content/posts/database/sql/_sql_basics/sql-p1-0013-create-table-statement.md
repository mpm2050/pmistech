---
url: sql-p1-0013
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0013 CREATE  TABLE Statement
description: In this post We know about **0013 CREATE  TABLE Statement**
categories:
  - SQL
tags:
  - create
  - table
  - sql
companies: []
date: 2014-12-01 09:00:00
lastmod: 2014-12-01 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு குறிப்பிட்ட தரவுத்தளத்தில் (database) புதிய அட்டவணையை உருவாக்க இந்த தரவுக்கட்டளை உபயோகம் செய்யப்படுகிறது.  வரைவுவரி (Syntax):                                  
CREATE  TABLE table_name           (            column_name1 data_type,            column_name2 data_type,            column_name3 data_type,            ....            )                 உதாரணமாக,  
CREATE  table customers   (cus_id int,    first_name varchar(25),    last_name varchar(25),    city varchar(15));     மேலும்  
CREATE  table orders   (order_id int,    order_no int,    cus_id int);
