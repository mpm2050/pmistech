---
url: "sql-p1-0045"
title: "SQL BASICS"
subtitle: "0045 UPPER, LOWER"
date: "2012-08-13 11:25:18"
description: ""
chapters:
  - "SQL BASICS"
categories:
  - "SQL"
tags:
  - "lower"
  - "sql"
  - "basics"
  - "upper"
---
SELECT UPPER(last_name) AS UPPEREDNAME from EMPLOYEES;      UPPEREDNAME    ---   LASTNAME1    LASTNAME2    LASTNAME3    LASTNAME4    LASTNAME5   (5 row(s) affected)      SELECT LOWER(last_name) AS LOWEREDNAME from EMPLOYEES;       UPPEREDNAME    ---   lastname1    lastname2    lastname3    lastname4    lastname5   (5 row(s) affected)   இவைகள் முறையே UPPER CASE, மற்றும் LOWER CASE வெளியீடாக மாற்றும்.
