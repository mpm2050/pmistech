---
url: mysql-p1-0001
title: MQL
chapters:
  - MQL
subtitle: Ccreate a MySQL database and set privileges to a user]
description: In this post We know about **Ccreate a MySQL database and set privileges to a user]**
categories:
  - புகைப்படம்
tags:
  - mysql
companies: []
date: 2007-10-02 03:00:00
lastmod: 2007-10-02 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

மைஎஸ்க்யுஎல் வில் தரவுத்தளம் எப்படி உண்டாக்குவது மற்றும் ஒரு பயனருக்குரிய பயன்பாட்டு நிபந்தனைகளை உண்டாக்குவது எப்படி [How-To create a MySQL database and set privileges to a user]

  MySQL   என்பது பொதுவாக உபயோகம் செய்யக் கூடிய ஒரு தரவுத்தள நிர்வாக அமைப்பி (SQL database management system) ஆகும், இது முக்கியமாக LAMP எனச் சொல்லக்கூடிய (Linux/Apache/MySQL/PHP) கணிநிரத்திட்டங்களில் (computer project) உபயோகம் செய்யப்படுகிறது.  ஒரு database யை செயலாற்றும் வல்லமையுடையதாக மாற்றி உபயோகிக்க ; கட்டாயமாக அந்த database உருவாக்கப் பட வேண்டும்; அதனை ஒரு குறிப்பிட்ட பயனர் எவ்வாறு அணுகி எவ்வாறான அனுமதிகள் permission&#160; அவருக்கு இருக்கின்றன என்பதை தெரிவிக்க வேண்டும்;  இந்தக் கட்டுரை எவ்வாறு ஒரு database யை உருவாக்க முடியும் என்பதையும்; எவ்வாறு ஒரு குறிப்பிட்ட பயனருக்கு உரிய அனுமதிகள் கொடுக்கப் படுகின்றன என்பதையும் இங்கு விளக்குகிறது.இங்கு எவ்வாறு ஒரு database உருவாக்கப் படுகின்றது என்பதையும் மேலும் எவ்வாறு இந்த database பின்முனையாக backend mysql யை உபயோகம் செய்யப் படுகின்றது என்பதையும் இங்கு நாம் காண்போம்.     முதலில் நாம் ஒரு database யை உருவாக்கப் போகிறோம்  உங்களில் mysql console application யை ஓபன் செய்து கொள்ளவும். முதலில் password கேட்கப் படும். சரியான password யைக் கொடுத்து உள்ளே நுழையவும்.  $ mysql -u root -p      Enter password:  தற்போது நாம் mysql உள்ளே நுழைந்து விட்டோம். வெற்றிகரமாக புகுபதிகை (login) செய்து இருந்தால் பின்வருமாறு console display செய்யும்.  mysql&gt;   பின்னர் database யை உபயோகம் செய்ய பின்வரும் command யை உபயோகம் செய்து; ஒரு database யை உருவாகிக் கொள்ளலாம்.  mysql&gt; create database db;      Query OK, 1 row affected (0.00 sec)   தற்போது அந்த database யை user என்னும் பயனருக்கு அனைத்து மாறுதல்களையும் செய்யும் படியான உரிமைகளை பின் வரும் command மூலம் கொடுக்கலாம்.  mysql&gt; grant usage on *.* to user@localhost identified by 'passwd';      Query OK, 0 rows affected (0.00 sec)   மேலும் பின்வரும் command மூலம் அனைத்து வகையான உரிமங்களும் privileges&#160; அந்த குறிப்பிட பயனருக்கு வழங்கப் படுகிறது.  mysql&gt; grant all privileges on db.* to user@localhost ;      Query OK, 0 rows affected (0.00 sec)   And that's it. You can now check that you can connect to the MySQL server using this command:  மேலும் தற்போது இந்த பயனர் mysql யை அணுகலாம் என்பதை பின் வரும் command மூலம் செய்து கொள்ளலாம்.  $ mysql -u user -p'passwd' db      Your MySQL connection id is 12     Server version: 5.0.38-Ubuntu_0ubuntu1-log Ubuntu 7.04 distribution     Type 'help;' or '\h' for help. Type '\c' to clear the buffer.     mysql&gt; 
