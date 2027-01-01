---
url: sql-p1-0024
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0024   Inner Join
description: In this post We know about **0024   Inner Join**
categories:
  - SQL
tags:
  - inner
  - join
  - joins
  - sql
companies: []
date: 2015-01-10 06:00:00
lastmod: 2015-01-10 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சேர்ப்புகளின் வகைகள்:  SQL Joins நான்கு வகைகளாக பிரிக்கலாம்,     JOIN: இரண்டு அட்டவனைகளிலும் இருக்கும் ஏதேனும் ஒரு columnள் ஒரு பொருத்தம் (match) இருந்தாலும் அவற்றை விளைவளிக்கும் (திரும்பக் கொடுக்கும், return).    LEFT JOIN: வலது பக்கம் இருக்கும் அட்டவணையுடன் எந்த ஒரு பொருத்தமும் இல்லை என்றாலும், இடது பக்கம் இருக்கும் அட்டவணையின் அனைத்து தரவுநிரல் (rows)களையும் விளைவளிக்கும் ,     RIGHT JOIN: இடது பக்கம் இருக்கும் அட்டவணையுடன் எந்த ஒரு பொருத்தமும் இல்லை என்றாலும், வலது பக்கம் இருக்கும் அட்டவணையின் அனைத்து தரவுநிரல் (rows)களையும் விளைவளிக்கும்,     FULL JOIN: ஒரே ஒரு பொருத்தம் இருந்தால் மட்டுமே அந்த தரவுநிரல் (rows) விளைவளிக்கும் (return).   SQL INNER JOIN Keyword                       SELECT column_name(s)           FROM table_name1            INNER JOIN table_name2            ON table_name1.column_name=table_name2.column_name                 select * from customers     select * from orders;      select first_name from customers INNER JOIN       orders ON customers.cus_id = orders.cus_id                       cus_id  first_name  last_name  city            ------  ---  ---  ----------           1  bala  murugan  kandamanoor            2  murali  tharan  vcpuram            3  selva  kumar  vcpuram            4  ratha  krishnan  gnagaram           (4 row(s) affected)           order_id  order_no  cus_id            ------  ------  ------           1  45878  1            2  45638  1            3  44353  2            4  46332  2            5  46425  13           (5 row(s) affected)           first_name            ---           bala            bala            murali            murali           (4 row(s) affected)                
