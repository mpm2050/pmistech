---
url: sql-p1-0033
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0033 ORDER BY Keyword
description: In this post We know about **0033 ORDER BY Keyword**
categories:
  - SQL
tags:
  - order
  - by
  - sql
companies: []
date: 2015-02-11 21:00:00
lastmod: 2015-02-11 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ORDER BY திரவிவார்த்தை (keyword) கிடைக்கும் விளைவு அட்டவணையை (resultset) வரிசைப்படுத்தப் பயன்படுகிறது.  

## வரைவுவரி (Syntax):                       

SELECT column_name(s)           FROM table_name            ORDER BY column_name(s) ASC|DESC   

select * from employees ORDER BY emp_name;                       

emp_name  emp_title           
 ---   ---           
kuberan  software engineer            
kuberan  team leader           
 narayanan  team leader            
 prabha  team leader            
 prabha  software engineer            
 rajesh  team leader            
 sankar  software engineer            
 saranya  software engineer            
 sona  software engineer            
 sona  team leader           
 
 (10 row(s) affected)                 
 
select * from employees ORDER BY emp_name DESC;       

emp_name  emp_title          
 ---   ---           
sona  software engineer            sona  team leader            
saranya  software engineer            
sankar  software engineer            
rajesh  team leader           
prabha  team leader            
prabha  software engineer            
narayanan  team leader            
kuberan  software engineer            
kuberan  team leader           
(10 row(s) affected)                
