---
url: sql-p1-0003
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0003 AND OR Operators
description: In this post We know about **0003 AND OR Operators**
categories:
  - SQL
tags:
  - and
  - clause
  - or
  - clause
  - sql
companies: []
date: 2014-10-26 03:00:00
lastmod: 2014-10-26 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

ஒன்றுக்கு மேற்பட்ட நிபந்தனைகளைக் கொடுத்து அவற்றைத் தெரிவு செய்ய   AND  OR Operators உபயோகம் செய்யப்படுகிறது.     

மேற்கண்ட employees அட்டவணையில் இருந்து குறிபிட்ட பெயர் உடைய நபர்களை மட்டும் தெரிவு செய்வதாகக் கொள்வோம். 

உதாரணமாக sankar, kuberan பேர்களை மட்டும் தெரிவு செய்வதாகக் கொண்டால்,  


SELECT * FROM employees WHERE emp_name='kuberan' OR emp_name='sankar';      

emp_name  emp_title           
---   ---           
kuberan  software engineer            
sankar  software engineer            
kuberan  team leader           

(3 row(s) affected)                  மேலும்,  

SELECT * FROM employees WHERE emp_name='prabha' AND emp_title='team leader' 
emp_name  emp_title            
---   ---           
prabha  team leader          
(1 row(s) affected)                
