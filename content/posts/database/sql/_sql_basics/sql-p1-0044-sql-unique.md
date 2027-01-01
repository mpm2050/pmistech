---
url: sql-p1-0044
title: SQL BASICS
chapters:
  - SQL BASICS
subtitle: 0044 UNIQUE
description: In this post We know about **0044 UNIQUE**
categories:
  - SQL
tags:
  - sql
  - unique
companies: []
date: 2015-03-20 03:00:00
lastmod: 2015-03-20 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு தரவுஅட்டவணையில் ஒரு குறிபிட்ட தரவுநிரல் ஒரே ஒரு மதிப்பை அந்த அட்டவணை முழுவதும் பெற்று இருக்க வேண்டுமென விதிமுறையை இடும். இதன் மூலம் அந்த ஆடவனையில் இருக்கும் தரவை தனித் தன்மையுடன் கண்டு பிடிக்க உதவும். இதனைச் செய்ய 
CREATE  TABLE மற்றும் ALTER TABLE உதவுகிறது.  வரைவுவரி (Syntax):                       SQL UNIQUE Constraint on 
CREATE  TABLE          The following SQL creates a UNIQUE constraint on the &quot;P_Id&quot; column when the &quot;Persons&quot; table is created:          MySQL:          
CREATE  TABLE Persons           (            P_Id int NOT NULL,            LastName varchar(255) NOT NULL,            FirstName varchar(255),            Address varchar(255),            City varchar(255),            UNIQUE (P_Id)             )          SQL Server / Oracle / MS Access:          
CREATE  TABLE Persons           (            P_Id int NOT NULL UNIQUE,            LastName varchar(255) NOT NULL,            FirstName varchar(255),            Address varchar(255),            City varchar(255)            )          To allow naming of a UNIQUE constraint, and for defining a UNIQUE constraint on multiple columns, use the following SQL syntax:          MySQL / SQL Server / Oracle / MS Access:          
CREATE  TABLE Persons           (            P_Id int NOT NULL,            LastName varchar(255) NOT NULL,            FirstName varchar(255),            Address varchar(255),            City varchar(255),            CONSTRAINT uc_PersonID UNIQUE (P_Id,LastName)             )                 உதாரணமாக,  
CREATE  TABLE add_info   (    cus_id int NOT NULL UNIQUE,    last_name varchar(25),    first_name varchar(25),    address varchar(50)    );     என்னும் அட்டவணையை உருவாக்கி விட்டோம். பின்னர் அதில் பின்வரும் தரவைச் செருக்கினால்,  INSERT INTO add_info VALUES(1,'ganesh','kumar','25 govindnagar');  INSERT INTO add_info VALUES(1,siva,'sakthi,'56 knpatti');  இரண்டாவது தரவைச் செருக்கும் பொழுது; வழு (error) உருவாகும். காரணம் நாம் ஒரே cus_id (1) மீண்டும் சொருக முயற்சி செய்கிறோம். ஆனால் நாம் cus_id க்கு தனித்தன்மை (UNIQUE) என்ற விதிமுறையை இட்டு உள்ளோம் அல்லவா? இந்த விதிமுறையே இரண்டாவது தரவுப் பதிவை செருகத் தடங்கலாக இருக்கிறது.
