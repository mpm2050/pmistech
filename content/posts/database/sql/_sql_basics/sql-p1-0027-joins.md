---
url: sql-p1-0027
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0027   Joins
description: In this post We know about **0027   Joins**
categories:
  - SQL
tags:
  - joins
  - sql
companies: []
date: 2015-01-21 03:00:00
lastmod: 2015-01-21 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சேர்ப்புகள் (JOINS) ஒன்றுக்கு மேற்பட்ட அட்டவணைகளை இணைத்து தேவையான தரவுக்கேள்வியை உருவாக்கப் பயன்படுகிறது. தற்பொழுது இரண்டு வேறுபட்ட அட்டவணைகளை உருவாக்கப் போகிறோம். அவைகள் பின்வருமாறு உள்ளன.     
CREATE  table customers   (cus_id int,    first_name varchar(25),    last_name varchar(25),    city varchar(15));     
CREATE  table orders   (order_id int,    order_no int,    cus_id int);     மேலும் பின்வரும் தரவுமதிப்புகளை சேர்க்கப் போகிறோம்,                                                                    cus_id                                                first_name                                                last_name                                                city                                                         1                bala                murugan                kandamanoor                                          2                murali                tharan                vcpuram                                          3                selva                kumar                vcpuram                                          4                ratha                krishnan                gnagaram                                  select * from customers                                                                     order_id                 order_no                cus_id                                           1                45878                1                                          2                45638                1                                          3                44353                2                                          4                46332                2                                          5                46425                13                                 select * from orders;         இந்த இரண்டு அட்டவனைகளையும் எவ்வாறு இணைப்பது மற்றும் செர்ப்புகளின் வகைகளைப் பற்றி பின்வருமாறு அறிந்து கொள்ளப் போகிறோம்.
