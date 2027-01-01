---
url: dot_net_asp-p1-0068
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Login control
description: In this post We know about **Login control**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-02-12 03:00:00
lastmod: 2007-02-12 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Login control  வரைவுவரி (Syntax):  <asp:Login ID="Login1" runat="server">         </asp:Login> இதன் வடிவம்:  மேலும் புதிதாக வந்துள்ள பயனர்கள் புதிய user account உருவாக்கும் link கொடுக்கப்பட வேண்டும். இதனை பின்வருமாறு செய்யலாம். அதற்க்கு முன்னர் 
CREATE  User Page.aspx, Forget Password Page.aspx ஆகிய பக்கங்களை உருவாக்கி CreateUserWizard, PasswordRecovery controls களை முறையே அவற்றுள் இடவும். பின்வருமாறு பக்கங்கள் வடிவமைப்பு இருக்கும்.  பின்னர் பின்வருமாறு login control properties செட் செய்யவும்.  <asp:Login ID="Login1" runat="server"     CreateUserText="Register New User Account"     CreateUserUrl="~/Login/
CREATE  User Page.aspx"     DestinationPageUrl="~/Content Page.aspx"     PasswordRecoveryText="Forget Password"     PasswordRecoveryUrl="~/Login/Forget Password Page.aspx"> </asp:Login> இதன் வடிவமைப்பு பின்வருமாறு இருக்கும்.  தற்பொழுது run செய்தால் New User Account’க்கும் Forget Password’க்கும்  link உருவாகி இருக்கும். அதனை click செய்தால் 
CREATE  User Page.aspx மற்றும் Forget Password Page.aspx க்குச் செல்ல வேண்டும். ஆனால் Login Page.aspx லேயே இருக்கும். இதற்குக் காரணம் என்னவென்றால் நாம் குறிப்பிட்டு உள்ள web.config file உள்ள         <authentication mode="Forms">             <forms loginUrl ="~\Login\Login Page.aspx"></forms>         </authentication>        <authorization>             <deny users="?"/>             <allow users="*"/>                    </authorization> என்னும் வரிகள் ஆகும். இதன் மூலம் அனைத்து login செய்யாத பயனர்கள் அனைவரும் Login Page.aspx பக்கத்திற்கு redirect செய்யப்படுவதால் நாம் எந்த link click செய்தாலும் அது login page’க்குச் செல்லும் இதனைத் தடுக்க Login folderக்கு ஒரு web.config file சேர்க்க வேண்டும்.  அதில் அனைத்து users களுக்கும் அந்த folder உள்ள கோப்புகளை அணுக முடியும். Login/web.config  கோப்பில் உள்ள settings பின்வருமாறு இருக்கும்.  Login/Web.config    <?xml version="1.0"?> <!–     Note: As an alternative to hand editing this file you can use the     web admin tool to configure settings for your application. Use     the Website->Asp.Net Configuration option in Visual Studio.     A full list of settings and comments can be found in     machine.config.comments usually located in     \Windows\Microsoft.Net\Framework\v2.x\Config –> <configuration>     <appSettings/>     <connectionStrings/>     <system.web>         <authorization>             <allow users="*"/>         </authorization>    </system.web> </configuration>
