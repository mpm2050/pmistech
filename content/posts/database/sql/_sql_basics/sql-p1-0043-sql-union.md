---
url: sql-p1-0043
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0043 Union
description: In this post We know about **0043 Union**
categories:
  - SQL
tags:
  - sql
  - union
companies: []
date: 2015-03-16 12:00:00
lastmod: 2015-03-16 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
  இது ஒரே நிரல் எண்ணிக்கை கொண்ட இரண்டு அட்டவணைகளை இணைக்கப் பயன்படுகிறது.  வரைவுவரி (Syntax):                       SELECT column_name(s) FROM table_name1           UNION            SELECT column_name(s) FROM table_name2                 குறிப்பு: Each SELECT statement within the UNION must have the same number of columns. The columns must also have similar data types. Also, the columns in each SELECT statement must be in the same order.              SELECT * FROM employees                   emp_name  emp_title              ---   ---             kuberan  software engineer              sankar  software engineer              saranya  software engineer              narayanan  team leader              rajesh  team leader              sona  software engineer              prabha  software engineer              sona  team leader              kuberan  team leader              prabha  team leader              pushparaj  software engineer           (11 row(s) affected)           மேலும்           SELECT * FROM employee_tn                    emp_name  emp_title              ---  ---             thangam  software engineer              shanmugapriya  marketting executive              jothi  team leader              mani  junior engineer              kanakamani  software engineer           (5 row(s) affected)                  உதாரணமாக,  SELECT * FROM employees     UNION      SELECT * FROM employee_tn                       emp_name  emp_title            ---   ---           jothi  team leader            kanakamani  software engineer            kuberan  software engineer            kuberan  team leader            mani  junior engineer            narayanan  team leader            prabha  software engineer            prabha  team leader            pushparaj  software engineer            rajesh  team leader            sankar  software engineer            saranya  software engineer            shanmugapriya  marketting executive            sona  software engineer            sona  team leader            thangam  software engineer           (16 row(s) affected)                  குறிப்பு:  UNION - ஒரே ஒரு மதிப்பை மட்டும் கொண்ட தரவுநிரைகளை விளைவிக்கிறது. உதாரணமாக ஒரே பெயர் உடைய தரவுப்பதிவு(record) இரண்டு அட்டவனைகளிலும் இருந்தாலும், ஒரே ஒரு முறை மட்டுமே அந்த குறிப்பிட்ட தரவுப்பதிவை விளைவிக்கிறது.  UNION ALL - இரண்டு அட்டவனைகளிலும் இருக்கின்ற அனைத்து தரவுப்பதிவுகளையுமே விளைவிக்கும்.
