---
url: dot_net_asp-p1-0053
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Authentication and authorization
description: In this post We know about **Authentication and authorization**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2006-12-19 18:00:00
lastmod: 2006-12-19 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Authentication (உறுதிப்படுத்துதல்):     ASP.NET பொறுத்த வரையில் மூன்று வகையான authentication முறைகளைக் கொண்டு உள்ளது.   Form Based Authentication: ஒரு உறுப்பினர் தரவுத்தளம் (Membership Database) UserName மற்றும் Password’யை சேமித்து வைக்கப் பயன்படுகிறது. ASP.NET தானாகவே UserName மற்றும் Password கொண்டுள்ள பக்கத்திற்கு Redirects செய்யும்.  Windows Based Authentication: ஒரு LAN’ல் உள்ள கணினிகளின் Windows USER Name மற்றும் Windows Password’யை Authentication’னுக்கு உபயோகம் செய்து கொள்கிறது.  Passport Based Authentication: இதில் microsoft’s passport service account உபயோகம் செய்து கொள்ளப் படுகிறது. இதில் ஒரு பயனர் microsoft’டின் passport account’யை உபயோகம் செய்து கொள்கிறோம்.  Configuring Form Based Authendication:     நமது Content Page.aspx பக்கத்தை login ஆன பயனர்கள் மட்டுமே பெற முடியும் என வைத்துக் கொள்வோம். மேலும் Login Page.aspx என்னும் பக்கம் புதிய பயனர்களை login செய்ய உதவுகிறது. மேலும் நமது தளத்தின் எந்த பக்கத்தை அணுகினாலும் முதலில் Login Page.aspx க்கு மட்டுமே redirect செய்கிறோம் என்பதையும் கவனத்தில் கொள்ள வேண்டும்.     இதனை பின்வருமாறு செய்யலாம். நாம் web.config கோப்பில் பின்வரும் settings கொடுக்க வேண்டும். முதலில் login செய்யாத பயனர்களை Login Page.aspx பக்கத்திற்க்குச் செல்ல வைக்க வேண்டும். இதனை பின்வருமாறு செய்யலாம். web.config  <configuration> <system.web> <authentication mode="Forms"> <forms loginUrl ="~\Login\Login Page.aspx"></forms> </authentication>  <system.web> <configuration> பின்னர் http://localhost:49878/Login%20Controls/Content%20Page.aspx கொடுத்தால் அது Login Page.aspx பக்கத்திற்குச் செல்லாமல் Content Page.aspx க்குச் செல்கிறது. இதற்குக் காரணம் நாம் Authorization அந்த குறிப்பிட்ட பக்கத்திற்கு செய்யப்படவில்லை. அதாவது Content Page.aspx என்னும் பக்கத்தை Login செய்த பயனர்கள் மட்டுமே பெற வேண்டும் என்பதையும் குறிப்பிட வேண்டும். அதனைப் பின்வருமாறு செய்யலாம். Authorition: Content Page.aspx site’ன் root directoryல் உள்ளது. எனவே நாம் root directory பக்கங்களுக்கு Authorization கொடுக்க வேண்டும். எனவே root directory’ல் உள்ள web.config file’க்கு authorization settings செய்யப் பட வேண்டும். web.config           <authentication mode="Forms">             <forms loginUrl ="~\Login\Login Page.aspx"></forms>         </authentication>         <authorization>             <deny users="?"/>             <allow users="*"/>         </authorization> ? , * பயனர்கள்:     இரண்டு வகையான பயனர் பட்டியலைக் காண்கிறோம்.   ? – Not logged in users  * – Remain for all users      இரண்டு வகையான authorization களை செய்ய இரண்டு வித tagsகளை <authorization> tagனுள் பயன் படுத்துகிறோம். அவைகள்  Allow  deny  தற்பொழுது http://localhost:49878/Login%20Controls/Content%20Page.aspx என்னும் பக்கத்தை access செய்தாலும் அது Login Page.aspx என்னும் பக்கத்திற்கே redirect செய்யும். தற்பொழுது Login Controlsகளுக்குள் பயணிப்போம். 
