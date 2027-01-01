---
url: dot_net_asp-p1-0050
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: 4.5 - Asynchronously Reading and Writing HTTP Requests and Responses
description: In this post We know about **4.5 - Asynchronously Reading and Writing HTTP Requests and Responses**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - asp
  - net
  - httprequest
  - httpresponse
  - stream
companies: []
date: 2006-12-08 21:00:00
lastmod: 2006-12-08 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
HttpRequest.GetBufferlessInputStream - ASP.NET 4.0 Synchronous manner and ASP.NET 4.5 Asynchronous manner:     ASP.NET 4.0 நோக்கி வருகின்ற அனைத்து வினவல்களுக்குமே GetBufferlessInputStream மூலமாக ஒரு சாரல் - Stream  - உருவாக்கி அதன் மூலம் மிகத் தேறிய வினவல் -request handling - கையாளும் முறையை முன்னேற்றி இருந்தோம். ஆனால் இந்த முறை ஒரு ஒத்திசைவு முறையாகும் (Synchronous manner). அதாவது ஒரு குறிபிட்ட நேரத்தில் ஒரு குறிப்பிட்ட வினவல் மட்டுமே ஏற்றுக் கொள்ளப்படும், அந்த வினவல் ஏற்றுக் கொள்ளப்பட்ட பின்னர் அடுத்த வினவல் கையாளப் படும். இவ்வாறு ஒத்திசைவின் மூலம் வினவல் கையாளும் பொழுது ஒரு இழை - A thread- நிறுத்தப்படுகிறது அல்லது குறிபிட்ட நேரம் வரை பூட்டப்படுகிறது (tied for the request). இதனை இசைவில்லா முறையின் மூலம் செய்வதனால் ஒவ்வொரு புதிய இழை - thread- அதன் வேலையை எந்தவித தடையும் இன்றி செய்து முடிக்கிறது. இந்த ஒத்திசைவில்லா முறை ASP.NET 4.5 -ல் உருவாக்கம் செய்யப்பட்டு உள்ளது.     ASP.NET 4.5 Features  read streams asynchronously on  HTTP request entity  flush HTTP response   doublebuffer an HTTP request entity ASP.NET 4.0: Handler.ashx <%@ WebHandler Language="C#" Class="Handler" %>  using System;using System.Web;  public class Handler : IHttpHandler {    public void ProcessRequest (HttpContext context) {        // default to a generic image        string imageName = "GenericImage.jpg";       System.IO.Stream strm =   context.Request.GetBufferlessInputStream();        // parse user request        if (!string.IsNullOrEmpty(context.Request.QueryString["img"]))            imageName = context.Request.QueryString["img"];          // send the image file        context.Response.ContentType = "image/jpeg";        context.Response.WriteFile(imageName);    }    public bool IsReusable {        get {            return false;        }    }  }  ASP.NET 4.5:   ASP.NET 4.5 இரண்டு வித மிகுபளு -overload- செயலிகளைக் கொண்டு உள்ளது. அதை மேலே உள்ள படத்தில் தெளிவாகக் காணலாம்.
Request.GetBufferlessInputStream(); 
Request.GetBufferlessInputStream(bool disableMaxRequestLength);
மேலும் இது GetBufferedInputStream - க்கு அனுசரணை வழங்குகிறது.  இது GetBufferlessInputStream போன்றே ஒத்திசைவு, அஒத்திசைவு செயல்களை செய்கிறது. ஆனால் GetBufferInputStream வழியாக வரும் http request entity களை asp.net'ல் உள்ள இடைத்தாங்கி - buffered- யில் சேமித்து வைக்கிறது. 
Request
Stream: GetBufferlessInputStream()
Stream: GetBufferlessInputStream(bool disableMaxRequestLength)
GetBufferInputStream()
GetBufferedInputStream(bool disableMaxRequestLength) not available at 4.5
 
 
Stream
BeginRead()
EndRead()
Asynchronously flushing a response:
HttpResponse
Flush()
BeginFlush()
EndFlush()
 
மேலும் response entity  நீண்ட கோப்பாக இருக்கும் சமயத்தில் ஒவ்வொரு முறையும் Flush() செயலி மூலம் அனைத்து கோப்பும் client-க்கு அனுப்பப் பட்டு விட்டது என்பதை உறுதி செய்யும். மேலும் அஒத்திசைவு முறையில் Flush செய்ய இரண்டு செயலிகளை உபயோகம் செய்யலாம் BeginFlush(), EndFlush().
    ஒரு Thread ஆரம்பிக்க BeginFlush உபயோகம் செய்யப்படுகிறது, மேலும் EndFlush அந்த குறிப்பிட்ட Thread'யை விடுவிக்கிறது.
 
