---
url: sql-p2-0018
title: SQL Practical
chapters:
  - SQL Practical
subtitle: SQL Using Joins find out who don't have any orders
description: In this post We know about **SQL Using Joins find out who don't have any orders**
categories:
  - SQL
tags:
  - inner
  - join
  - left
  - outer
  - join
  - sql
companies: []
date: 2015-06-11 12:00:00
lastmod: 2015-06-11 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

CREATE  TABLE customers(    id int,     name varchar(20)     );     
CREATE  TABLE orders(     id int,     prod_id int,     cus_id int     );&#160;   INSERT INTO customers (id, name) VALUES&#160; (100,'name1')    INSERT INTO customers (id, name) VALUES (102,'name2')     INSERT INTO customers (id, name) VALUES (103,'name3')     INSERT INTO customers (id, name) VALUES (104,'name4')     INSERT INTO customers (id, name) VALUES (105,'name5')   INSERT INTO orders (id, prod_id, cus_id) VALUES (100,1,102)    INSERT INTO orders (id, prod_id, cus_id) VALUES&#160; (101,2,102)     INSERT INTO orders (id, prod_id, cus_id) VALUES (103,5,104)     INSERT INTO orders (id, prod_id, cus_id)VALUES (104,3,105)  Customer              id        name                  100        name1                  102        name2                  103        name3                  104        name4                  105        name5                  NULL        NULL          Orders:              id        prod_id        cus_id                  100        1        102                  101        2        102                  103        5        104                  104        3        105          Question: Select the customers who dont have any orders?  SELECT c.id, c.name, o.id AS Expr1, o.prod_id, o.cus_id    FROM&#160; customers AS c LEFT OUTER JOIN     &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; orders AS o ON c.id = o.cus_id     WHERE (o.cus_id IS NULL)  Question select the customer who having the customer who has the orders two or more?  SELECT o.cus_id, COUNT(*) AS Expr1    FROM&#160; customers AS c INNER JOIN     &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; orders AS o ON c.id = o.cus_id     GROUP BY o.cus_id     HAVING (COUNT(*) >= 2)
