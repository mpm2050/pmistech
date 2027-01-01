---
url: dot_net_asp-p1-0058
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: CreateUserWizard
description: In this post We know about **CreateUserWizard**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-01-06 21:00:00
lastmod: 2007-01-06 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

CREATE  User Page.aspx 
<asp:CreateUserWizard ID="CreateUserWizard1" runat="server" ActiveStepIndex="1"
ContinueDestinationPageUrl="~/Content Page.aspx">
<WizardSteps>
<asp:CreateUserWizardStep runat="server" />
<asp:CompleteWizardStep runat="server" />
</WizardSteps>
</asp:CreateUserWizard>
 
அடுத்து Login Page.aspx’ல் உள்ள Forget Password என்னும் link’கை click செய்யவும். அது
~/Login/Forget Password Page.aspx என்னும் பக்கத்திற்குச் செல்லும். இந்தப் பக்கத்தில் ஒரு PasswordRecovery control வைக்கவும்.
 
<asp:PasswordRecovery ID="PasswordRecovery1" runat="server"
SuccessPageUrl="~/Content Page.aspx">
</asp:PasswordRecovery>
இதற்குரிய design
 இது password’யை user’s mail id க்கு மின்னஞ்சல் அனுப்பும். எனவே நாம் mailsettings root web.config file’ல் குறிப்பிட வேண்டும் அல்லது நேரடியாக இந்த controlலினுள் கொடுக்கப்பட வேண்டும்.
 
<system.net>
<mailSettings>
<smtp from="admin.webMaster.com">
<network host="yahoo.com"
userName="usernameofyahoo"
password="password">
</network>
</smtp>
</mailSettings>
</system.net>
 
