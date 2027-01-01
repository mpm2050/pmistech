---
url: sql-p1-0035
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0035 RIGHT JOIN
description: In this post We know about **0035 RIGHT JOIN**
categories:
  - SQL
tags:
  - joins
  - right
  - join
  - sql
companies: []
date: 2015-02-19 03:00:00
lastmod: 2015-02-19 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
select * from customers     select * from orders;      select customers.cus_id,first_name,last_name,order_id,order_no from customers RIGHT JOIN       orders ON customers.cus_id = orders.cus_id                       cus_id  first_name  last_name  city            ------  ---  ---  ----------           1  bala  murugan  kandamanoor            2  murali  tharan  vcpuram            3  selva  kumar  vcpuram            4  ratha  krishnan  gnagaram           (4 row(s) affected)           order_id  order_no  cus_id            ------  ------  ------           1  45878  1            2  45638  1            3  44353  2            4  46332  2            5  46425  13           (5 row(s) affected)           cus_id  first_name  last_name  order_id  order_no            ------  ---  ---  ------  ------           1  bala  murugan  1  45878            1  bala  murugan  2  45638            2  murali  tharan  3  44353            2  murali  tharan  4  46332            NULL  NULL  NULL  5  46425           (5 row(s) affected)                
