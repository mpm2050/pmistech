---
url: dot_net_asp-p1-0070
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Login view, login status, login name
description: In this post We know about **Login view, login status, login name**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-02-19 09:00:00
lastmod: 2007-02-19 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Login view, login status, login name: 
ஒரு மாஸ்டர் page உருவாக்கிக் கொள்ளவும். அதில் loginview, loginstatus loginname போன்ற control’களைச் சேர்க்கவும். மேலும் login செய்பவர் admin roleலாக இருப்பின் admin பக்கத்திற்கு உரிய linkயை loginview display செய்யும், மற்ற பயனர்களுக்கு அவர்களின் login name மற்றும் loginstatus போன்றவற்றை display செய்யும். அது பின்வருமாறு இருக்கும்.
MasterPage.master 
 
<asp:LoginView ID="LoginView1" runat="server">
            <RoleGroups>
<asp:RoleGroup Roles="Admin">
<ContentTemplate>
<a href="Admin.aspx">Admin Page</a>
</ContentTemplate>
</asp:RoleGroup>
</RoleGroups>
<LoggedInTemplate>
<asp:LoginName ID="LoginName1" runat="server" />
<asp:LoginStatus ID="LoginStatus1" runat="server" />
</LoggedInTemplate>
<AnonymousTemplate>
Welcome Anonymous User
</AnonymousTemplate>
</asp:LoginView>
 
இதில் LoggedInTemplate என்ற view, login செய்த பயனர்களுக்கு display ஆகும். அதாவது login செய்த பயனர்களுக்கு LoginName மற்றும் அவர்களின் loginstatus ஆகியவை display ஆகும். மேலும் login ஆகாத பயனர்களுக்கு Welcome Anonymous User என display ஆகும்.
 
எப்படி Roles உருவாக்குவது?
LoginView control மீது cursor’யை வைத்து smart tag’யை click செய்யவும். அதில் Administrator WebSite link’யை click செய்யவும்.
 பின்வரும் site வரும்.
இதில் roles  என்னும் பகுதியில் உள்ள Enable Roles என்னும் link click செய்ய வேண்டும். இது web.config file’ல் மாற்றத்தை உண்டாக்கும்.
web.config 
 
<configuration>
<system.web>
<roleManager enabled="true" />
</system.web>
</configuration>
பின்னர்,
 
CREATE  or Manage roles என்னும் link click செய்யவேண்டும். 
CREATE  New Role window வரும். அதற்க்கு Admin எனப் பெயரிடவும். (ஏனெனில் முந்தைய control உள்ள rolesgroup’tag ல் Administrator பக்கத்திற்க்குரிய link கொடுத்து உள்ளோம்.)
 Click Add Role,
இதில் Manage link click செய்யவும்.
 தற்பொழுது username2 என்னும் பயனர் login செய்தால், content பக்கத்தில் பின்வருமாறு டிஸ்ப்ளே ஆகும்.
