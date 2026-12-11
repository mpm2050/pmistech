---
url: sql-p1-0011
title:  SQL BASICS

subtitle: 0011   CREATE  Function
date: 2012-08-04 06:47:19
description: ""

chapters: 
    - SQL BASICS
categories:
 - SQL
tags:
 - create
 - function 
 - sql
---

CREATE  Function என்பது ஒரு பயனர் உருவாக்கிய தனிபயன்செயலி (User Defined Function) ஆகும்.  Syntax:     
CREATE  FUNCTION dbo.CtoF     (        @parm_name1 datatype1,        @parm_name2 datatype2,        @parm_name3 datatype3      )        RETURNS data_type      AS      BEGIN        RETURN  --TO DO LOGIC TO RETURN THE VALUE      END   Example:  இங்கு ஒரு செல்சியஸ் – பாரன்ஹீட் என மாற்றும் ஒரு UDF உருவாக்குவோம். அது பின்வருமாறு, இருக்கும்.  

CREATE  FUNCTION dbo.CtoF
(@Celsius FLOAT)
  RETURNS FLOAT
AS
BEGIN
  RETURN (@Celsius * 1.8) + 32
END
 
Dropping Function:
drop function CtoF;
