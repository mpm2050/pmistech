---
url: sql-p1-0006
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0006 BETWEEN Operator
description: In this post We know about **0006 BETWEEN Operator**
categories:
  - SQL
tags:
  - between
  - and
  - operator
  - sql
companies: []
date: 2014-11-06 00:00:00
lastmod: 2014-11-06 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
இரண்டு மதிப்புகளுக்கு இடைப்பட்ட தரவுப்பதிவுகளை (data records) தேர்ந்தெடுக்க இது உதவுகிறது.  வரைவுவரி (Syntax):                       SELECT column_name(s)           FROM table_name            WHERE column_name            BETWEEN value1 AND value2                 உதாரணமாக,   SELECT * FROM employees     WHERE emp_name BETWEEN 'kuberan' AND 'sankar';                                                   kuberan                software engineer                                          sankar                software engineer                                          narayanan                team leader                                          rajesh                team leader                                          prabha                software engineer                                          kuberan                team leader                                          prabha                team leader                                          pushparaj                software engineer                                         இதனைப் புரிந்து கொள்ள,   SELECT * FROM employees order by emp_name;              kuberan        software engineer                  kuberan        team leader                  narayanan        team leader                  prabha        team leader                  prabha        software engineer                  pushparaj        software engineer                  rajesh        team leader                  sankar        software engineer                  saranya        software engineer                  sona        software engineer                  sona        team leader          kuberan’க்கும் sankar’க்கும் இடைப்பட்ட மதிப்புகளை தேர்ந்தெடுத்து display செய்து உள்ளது என்பதைப் புரிந்து கொள்ள முடியும்.
