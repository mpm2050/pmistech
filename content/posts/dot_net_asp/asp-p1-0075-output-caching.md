---
url: dot_net_asp-p1-0075
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Output Caching
description: In this post We know about **Output Caching**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-03-09 12:00:00
lastmod: 2007-03-09 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
1. Output Caching – (வெளியீடு நகலாக்கம்) Page Level Caching:  &#160;&#160; ஒரு இணையப் பக்கம் முழுவதையுமே நகலாக்கம் செய்தால்&#160; அதற்க்கு output caching என்று பெயர். அதாவது செர்வரில் இருந்து கிடைக்கும் output முழுவதையுமே நகல் எடுப்பதால் output Caching என்று பெயர்.   விளக்கப்படம்:    ஒரு இணையப்பக்கம் கொண்டு இருக்கும் அனைத்து பகுதிகளையுமே நகல் எடுத்தால் அது Output Cache என அழைக்கப்படுகிறது.  இதில் இருக்கும் முக்கிய குனகங்கலான -attributes- பற்றியே பின்வரும் பாராக்களில் காணப்போகிறோம்.     Location Attribute இது Any,Client,Server,Downstream,None,ServerAndClient என்னும் மதிப்புகளில் ஏதாவது ஒன்றாக இருக்கலாம்.     SharedAttribute – False, True என்னும் மதிப்புகளில் ஏதாவது ஒன்றாக இருக்கலாம். Cache memory பகிர்வு எப்படி இருக்க வேண்டும் என்பதைத் தீர்மானிக்கிறது.     VaryByCustom Attribute – -    VaryByParam Attribute – ஒருபக்கத்தில் உள்ள html element மதிப்பைப் பொறுத்து Cache உருவாக்கப்படுகிறது.    உதாரணமாக பின்வரும் நிரலை எடுத்துக் கொள்வோம். அதில் பட்டனை கிளிக் செய்தால் செர்வரில் உள்ள தற்போதைய நேரம் கொடுக்கப்பட்டு உள்ள label’ல் display ஆகும்.  நமது நிரலுக்கு ஒரு label control மற்றும் ஒரு button control வைத்துக் கொள்வோம். இந்த இரண்டு control உள்ள ஒரு பக்கத்தை நகலாக்கம் செய்வோம். buttonயை கிளிக் செய்யும் பொழுது செர்வரில் உள்ள தற்பொழுதைய நேரம் label control ல் காண்பிக்கப்படும். அதற்க்கு பின்வருமாறு நிரலக்கத்தை கையாளவும்.  படி ௧: ஒரு புதிய நிரல் திட்டத்தை ஆரம்பிக்கவும். அதற்கு Caching எனப் பெயரிடவும். பின்னர் ஒரு புதிய பக்கத்தைச் சேர்க்கவும். அதற்க்கு Default.aspx எனப் பெயரிடவும். முன்னமே Default.aspx பக்கம் இருக்குமேயானால், அந்தப் பக்கத்தையே நமது பரிசோதனைக்குப் பயன்படுத்தவும்.     <asp:Label ID=&quot;Label1&quot; runat=&quot;server&quot; Text=&quot;Label&quot;></asp:Label>     <br />      <asp:Button ID=&quot;Button1&quot; runat=&quot;server&quot; onclick=&quot;Button1_Click&quot;       &#160;&#160;&#160; Text=&quot;Show current time&quot; />   படி ௨: பின்னர் Button1_Click செய்யும் பொழுது செர்வரில் உள்ள தற்பொழுதைய நேரம் காண்பிக்கப்பட வேண்டும். அதற்க்கு, கிளிக் event எழுதவும்.     protected void Button1_Click(object sender, EventArgs e)     &#160;&#160;&#160;&#160;&#160;&#160;&#160; {      &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; Label1.Text = System.DateTime.Now.ToString();      &#160;&#160;&#160;&#160;&#160;&#160;&#160; }   படி ௩: தற்பொழுது F5 கிளிக் செய்து நமது நிரலை இயக்கிப் பார்க்கவும். ஒவ்வொரு முறை button click செய்யும் பொழுதும் அப்பொழுதைய நேரம் labelல் டிஸ்ப்ளே ஆவதைக் காண முடியும்.           மேற்கண்ட மூன்று ஸ்க்ரீன் வேறுபட்ட நேரங்களில் கிளிக் செய்து பெறப் பட்ட வெளியீடு ஆகும். தற்பொழுது OutputCache என்னும் குணகத்தை உபயோகம் செய்வோம்.  படி ௪: Default.aspx என்னும் பக்கத்தில் முதலில் பின்வரும் நிரல்வரியை இடவும்.  <%@ OutputCache Duration=&quot;5&quot;&#160; VaryByParam=&quot;None&quot;%>  தற்பொழுது நிரலை இயக்கிப் பார்க்கவும். ஒவ்வொரு ஐந்து வினாடிகளுக்கு ஒரு முறையே நேரம் மாருபடுவதைக் காணலாம். அதாவது ஒவ்வொரு ஐந்து நொடிகளுக்கு ஒரு முறை மட்டுமே புதிய Page object உருவாக்கப்பட்டு வழங்கப்படுகிறது என்பதை உணர முடியும்.   அடுத்த கட்டுரையில் பகுதி நகலாக்கம் பற்றிக் காணப் போகிறோம்.
