---
url: dot_net_asp-p1-0054
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: ASHX Handler
description: In this post We know about **ASHX Handler**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - handler
companies: []
date: 2006-12-23 09:00:00
lastmod: 2006-12-23 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சில சமயங்களில் வினவப்படும் URL ஒரே மாதிரியாகவும், வினவுத்தாரைகள் (Query String) மட்டும் வேறுபடும். இவ்வாறான சமயங்களில் வரும் வினவல்களுக்கு (requests) பதிலளிக்க IISHandler1 உருவாக்கி அதனை வரும் வினவல்களுக்கு பதிலளிக்க வைக்கப் போகிறோம். ASHX Handler பிரிவிகள் IHttpHandler மூலம் தொகுக்கப்படுகிறது.  public class Handler1 : IHttpHandler   &#160;&#160;&#160; {  &#160;  இது இரண்டு வித நிரல்ச்செயலிகளைக் கொண்டு உள்ளது.  public bool IsReusable  public void ProcessRequest(HttpContext context)  இதில் முக்கியமான நிரல்ச்செயலி ProcessRequest ஆகும். இங்கே வருகின்ற வினவல்களுக்குறிய பதில் பக்கங்களை எவ்வாறு உருவாக்க வேண்டுமென்ற நிரலை இங்கு எழுதப் போகிறோம்.  URLmap Default.aspx to Handler1.cs:  ஒரு Generic Handler கோப்பை Add New Item மூலம் இணைத்துக் கொள்ளவும். சாதாரணமாக பின்னர் DEFAULT.ASPX பக்கத்திற்கு செல்லும் வினவல்களை Handler1'க்கு மாற்றி விட web.config கோப்பில் மாற்றம் செய்ய வேண்டும்.  <configuration>   &#160;&#160;&#160; <system.web>    &#160;&#160;&#160;&#160;&#160; <urlMappings>    &#160;&#160;&#160;&#160;&#160;&#160;&#160; <add url=&quot;~/Default.aspx&quot; mappedUrl=&quot;~/Handler1.ashx&quot;/>    &#160;&#160;&#160;&#160;&#160; </urlMappings>    …  மேலும் ஒரு DonePage.aspx மற்றும் EditPage.aspx இரண்டு பக்கங்களை புதிதாக உருவாக்கவும்.  அவற்றில் உள்ள உள்ளடக்கம் முறையே,  <div>   &#160;&#160;&#160; This is Done Page.    &#160;&#160;&#160; </div>  மற்றும்,  <div>   &#160;&#160;&#160; This is Edit Page.    &#160;&#160;&#160; </div>  தற்பொழுது பயனர் வினவும் URLக்கு ஏற்றார் போல பின்வருமாறு Handler1.ashx கோப்பை மாற்றவும்.  &#160;&#160;&#160;&#160;&#160; public void ProcessRequest(HttpContext context)   &#160;&#160;&#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; string file = context.Request.QueryString[&quot;fileName&quot;];    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; context.Response.ContentType = &quot;text/html&quot;;   &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; if (file == &quot;EditPage&quot;)   &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; context.Response.WriteFile(&quot;~/EditPage.aspx&quot;);    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; }    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; else if (file == &quot;DonePage&quot;)    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; context.Response.WriteFile(&quot;~/DonePage.aspx&quot;);    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; }    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; else    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; context.Response.ContentType = &quot;text/plain&quot;;    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; context.Response.Write(&quot;Hello World&quot;);    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; }    &#160;&#160;&#160;&#160;&#160; }  URL ஏற்றார் போல உலாவிக்கு (Browser) கொடுக்கப்படும் Response மாற்றப்பட வேண்டும். மேலே உள்ள நிரலின்படி மூன்று வித பக்கங்கள் உலாவிக்கு அனுப்பப்படும்.  அவைகள்:  URL: http://localhost:2812/  Result: Hello World  &#160;  URL: http://localhost:2812/?fileName=DonePage  Result: This is Done Page.   &#160;  URL: http://localhost:2812/?fileName=EditPage   Result: This is Edit Page.   &#160;  எப்பொழுது Handlers உபயோகம் செய்யப்பட வேண்டும்:  Use Web Forms...
If you have simple HTML pages
ASP.NET custom controls
Simple dynamic pages
Use handlers...
If you have binary files
Dynamic image views
Performance-critical web pages
XML files
Minimal web pages
