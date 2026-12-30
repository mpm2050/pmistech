---
url: sql-p1-0049
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: show all columns in a table
description: இங்கு நாம் show all columns in a table பற்றி அறிவோம்
categories:
  - SQL
tags:
  - columns
  - object_id
  - sys
  - table
  - tables
companies: []
date: 2015-04-03 15:00:00
lastmod: 2015-04-03 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

```sql
--show all columns in a table
 SELECT * FROM SYS.columns c
 LEFT JOIN SYS.TABLES t on c.objectid = t.objectid
 WHERE t.NAME = 'tab_name'
 ```
