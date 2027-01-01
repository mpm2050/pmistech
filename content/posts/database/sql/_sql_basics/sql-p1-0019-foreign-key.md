---
url: sql-p1-0019
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0019FOREIGN KEY
description: In this post We know about **0019FOREIGN KEY**
categories:
  - SQL
tags:
  - foreign
  - key
  - sql
companies: []
date: 2014-12-23 03:00:00
lastmod: 2014-12-23 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
SQL foreign key என்பது ஒரு அட்டவணையில் உள்ள PRIMARY KEY ஆகும். இந்த PRIMARY KEY மதிப்பு மற்றொரு அட்டவணையின் ஒரு நிரல் மதிப்பாகக் குறிப்பிடப்படும். இவ்வாறான மதிப்பே foreign key என அழைக்கப்படுகிறது.  உதாரணமாக   select * from customers      select * from orders  cus_id      first_name                last_name                 city
 ------  ---  ---  ----------
1           bala                      murugan                   kandamanoor
2           murali                    tharan                    vcpuram
3           selva                     kumar                     vcpuram
4           ratha                     krishnan                  gnagaram
(4 row(s) affected)
order_id    order_no    cus_id
 ------  ------  ------
1           45878       1
2           45638       1
3           44353       2
4           46332       2
5           46425       13
(5 row(s) affected)
இதில் உள்ள orders.cus_id என்பது customers.cus_id ஆகும். இப்போது orders.cus_id என்பது foreign key ஆகும். இதனைக் குறிப்பிட,
 
நாம் இவ்வாறு ALTER தரவுக்கேள்வியை (Query) உருவாக்கும் பொழுது,
ALTER TABLE orders 
    ADD constraint FK_cus_id 
    FOREIGN KEY (cus_id) 
    REFERENCES customers(cus_id)
பின்வரும் வலுவை சந்திக்க நேரிட்டது,
Msg 1776, Level 16, State 0, Line 1 
    There are no primary or candidate keys in the referenced table 'customers' that match the referencing column list in the foreign key 'FK_cus_id'. 
    Msg 1750, Level 16, State 0, Line 1 
    Could not 
CREATE  constraint. See previous errors.
எனவே ஒரு PRIMARY KEY customers என்னும் அட்டவணைக்கு குறிப்பிடுவோம்
ALTER TABLE customers
  ALTER COLUMN cus_id int NOT NULL 
ALTER TABLE customers
  ADD CONSTRAINT pk_cus_id 
  PRIMARY KEY(cus_id)
 
ALTER TABLE orders
    ADD constraint FK_cus_id
    FOREIGN KEY (cus_id)
    REFERENCES customers(cus_id)
