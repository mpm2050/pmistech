---
url: sql-p1-0022
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0022   IN Operator
description: In this post We know about **0022   IN Operator**
categories:
  - SQL
tags:
  - in
  - operator
  - sql
companies: []
date: 2015-01-03 00:00:00
lastmod: 2015-01-03 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
IN operator பல மதிப்புகளைக் கொண்ட ஒரு கணத்த்தை ஒப்பீடு செய்ய உதவுகிறது.  வரைவுவரி (Syntax):                       SELECT column_name(s)           FROM table_name            WHERE column_name IN (value1,value2,...)                 உதாரணமாக sankar, kuberan, pushparaj போன்ற நபர்களைக் கொண்ட தரவுப்பதிவுகளைக் காண,  SELECT * FROM employees     WHERE emp_name IN ('sankar','kuberan','pushparaj');                                                   kuberan                software engineer                                          sankar                software engineer                                          kuberan                team leader                                          pushparaj                software engineer                                       
