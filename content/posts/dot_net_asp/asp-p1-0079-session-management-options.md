---
url: dot_net_asp-p1-0079
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Session management options
description: In this post We know about **Session management options**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - session
  - management
companies: []
date: 2007-04-14 18:00:00
lastmod: 2007-04-14 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ASP.NET மூன்று விதமான session management கொண்டு உள்ளது. asp.net sessions களை manage செய்ய பின்வரும் tag உபயோகம் செய்யப்படுகிறது.   <sessionState mode=[Inproc|StateServer|SQLServer]&#160; cookieless=&quot;false|true&quot; timeout=&quot;20&quot; />  1. Inprocess:  session-id data ASP.NET server’ல் சேமிக்கப்படுகிறது.  <system.web>  ...  &#160;&#160;&#160; <sessionState mode=&quot;InProc&quot; cookieless=&quot;false&quot; timeout=&quot;20&quot;/>   </system.web>  &#160;  2. StateServer session management  <sessionState mode=&quot;StateServer&quot; 
stateConnectionString=&quot;tcpip=myserver:42424&quot; cookieless=&quot;false&quot; timeout=&quot;20&quot; />
இதில் session_id data தனியாக இருக்கும் கணினியில் சேமிக்கப்படுகிறது.
&#160;
3. Session management with SQL Server
<sessionState mode=&quot;SqlServer&quot; 
  sqlConnectionString=&quot;data source=127.0.0.1;user id=sa; password=&quot; 
  cookieless=&quot;false&quot; timeout=&quot;20&quot; />
இந்த வகையில் session id sqlserver’ல் சேமிக்கப்படுகிறது.
