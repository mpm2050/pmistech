---
url: "sql-p1-0049"
title: "SQL BASICS"
subtitle: "show all columns in a table"
date: "2016-12-01 11:50:37"
description: ""
chapters:
  - "SQL BASICS"
categories:
  - "SQL"
tags:
  - "columns"
  - "object_id"
  - "sys"
  - "table"
  - "tables"
---

```sql
--show all columns in a table
 SELECT * FROM SYS.columns c
 LEFT JOIN SYS.TABLES t on c.objectid = t.objectid
 WHERE t.NAME = 'tab_name'
 ```
