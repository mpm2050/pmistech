---
url: sql-p1-0029
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0029   LIKE Operator
description: In this post We know about **0029   LIKE Operator**
categories:
  - SQL
tags:
  - like
  - sql
companies: []
date: 2015-01-28 09:00:00
lastmod: 2015-01-28 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
WHERE clause’ல் LIKE operator உபயோகம் செய்யப்படுகிறது. வார்த்தை மாதிரிகளை ஒப்பிட உபயோகம் செய்யப்படுகிறது.  வரைவுவரி (Syntax):                       SELECT column_name(s)            FROM table_name             WHERE column_name LIKE pattern                 pattern – % one more characters    pattern - - one character                       SELECT * FROM employees              WHERE emp_title LIKE 'soft%';                                                     kuberan                software engineer                                          sankar                software engineer                                          saranya                software engineer                                          sona                software engineer                                          prabha                software engineer                                          pushparaj                software engineer                                            SELECT * FROM employees              WHERE emp_title NOT LIKE 'soft%';                                      narayanan                team leader                                          rajesh                team leader                                          sona                team leader                                          kuberan                team leader                                          prabha                team leader                                         With SQL, the following wildcards can be used:              Wildcard        Description                  %        A substitute for zero or more characters                   _        A substitute for exactly one character                  [charlist]        Any single character in charlist                  [^charlist]         or          [!charlist]               Any single character not in charlist        
