---
url: dot_net_asp-p1-0079
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Response.Redirect
description: In this post We know about **Response.Redirect**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-04-11 03:00:00
lastmod: 2007-04-11 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சில சமயங்களில் ஒரு குறிபிட்ட URL புதிய URL க்கு மாற்றப்படும். அந்த சமயத்தில் நாம் பழைய இணைப்பு வேலை செய்வதையும், புதிய இணைப்பிற்கு கொண்டு செல்வதையும் உறுதி செய்ய வேண்டும். இதனை ASP.NET பின்வருமாறு செய்கிறது. Response.Redirect என்னும் செயலி மூலமாகவும், Response.RedirectPermanent என்ற மற்றொரு செயலியையும் தருகிறது.  &#160;  இதில் Response.Redirect சாதரணமாக HTTP 302 என்னும் HTTPHeader'யை உலாவிக்கு அனுப்பும். இதன் மூலம் உலாவி அந்த குறிபிட்ட URL வினவப்படும் பொழுது அது புதிய இணைப்பிற்கு தானாகவே கொண்டு செல்லும். மேலும் Response.RedirectPermanent என்னும் செயலி Bing மற்றும் Google போன்ற தேடுபொறி களுக்கு, புதிதாக மாற்றப்பட்டு உள்ள URL யை index செய்து கொள்ள உதவும்.  பின்வரும் சிறிய எடுத்துக்காட்டின் மூலம் நாம் அறிந்து கொள்ளப் போகிறோம்.  Default.aspx என்னும் பக்கத்தில்,   <div>   &#160;&#160;&#160; Response redirecting<br />   &#160;&#160;&#160; <br />    &#160;&#160;&#160; <asp:Button ID=&quot;Button1&quot; runat=&quot;server&quot; onclick=&quot;Button1_Click&quot;     &#160;&#160;&#160;&#160;&#160;&#160;&#160; Text=&quot;Click me&quot; />   </div>  &#160;  என வடிவமைத்துக் கொள்ளவும். பின்னர் Default.aspx.cs என்னும் பக்கத்தில்,  protected void Button1_Click(object sender, EventArgs e)   &#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160; Response.Redirect(&quot;http://www.dotnetperls.com/list&quot;, true);    &#160;&#160;&#160; }  &#160;  என நிரலிடவும். தற்பொழுது, நிரல் திட்டத்தை இயக்கி      அதில் உள்ள பட்டனை கிளிக் செய்தால்,     என்னும் புதிய பக்கத்திற்கு தானாகவே கொண்டு செல்லும்.
