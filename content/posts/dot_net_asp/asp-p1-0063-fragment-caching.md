---
url: dot_net_asp-p1-0063
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Fragment Caching
description: In this post We know about **Fragment Caching**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-01-25 00:00:00
lastmod: 2007-01-25 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
2. Fragment Caching – பகுதி நகலாக்கம் Partial page caching:  ஒரு இணையப் பக்கத்தில் உள்ள ஒரு குறிப்பிட்ட பகுத்து மட்டும் Cache செய்யப்பட்டால் அது Fragment Caching என அழைக்கப்படுகிறது. உதாரணமாக ஒரு பக்கத்தில் ஒரு user control இணைத்து இருந்தால் அதில் அந்த user controlலை மட்டும் cache செய்தால் அது Fragment Caching எனப்படுகிறது.   விளக்கப் படம்:  ஒரு இணையப்பக்கம் part 1, part 2, … part n பகுதிகளைக் கொண்டதாக இருப்பின் அதில் உள்ள ஒரு குறிபிட்டப் பகுதியை மட்டும் நகல் எடுத்தால் அது Fragment Caching எனப்படும்.   இதனை பின்வரும் எடுத்துகாட்டு மூலம் பகுதி நகலாகத்தை அறிந்து கொள்ள முடியும்.  இதன் அடிப்படை Output Cache நிரல் திட்டம் ஆகும். எனவே அதனை ஒரு பார்வை பார்க்கவும். அதே நிரலை எடுத்துக் கொள்ளவும். அதனுடன் ஒரு webusercontrol சேர்த்து அதனை Default.aspx என்னும் பக்கத்தில் ஒரு சிறிய பகுதியாக காண்பிக்கப் போகிறோம்.  படி ௧: output cache என்னும் நிரல் திட்டத்தை மீண்டும் இங்கு உருவாக்கிக் கொள்ளவும். ஏற்கனவே இருக்கும் நிரல் திட்டத்தை இங்கு காணலாம். மேலும் default.aspx பக்கத்தில் உள்ள <%@ OutputCache Duration=&quot;5&quot;&#160; VaryByParam=&quot;None&quot;%> என்னும் வரியை நீக்கி விடவும்.  படி ௨: Add – > New Item மூலம் ஒரு புதிய web user control சேர்க்கவும். அதற்க்கு WebUserControl1.ascx எனப் பெயரிடவும். அதற்குள் ஒரு label control வைக்கவும். இந்த கண்ட்ரோல் வழங்கியில் இருக்கும் தற்பொழுதைய நேரத்தை குறிப்பிட உதவுகிறது.   படி ௩: இதில் ஒரு label யைச் சேர்க்கவும்.      <asp:Label ID=&quot;Label1&quot; runat=&quot;server&quot; Text=&quot;Web user control&quot;></asp:Label>   பின்னர் Page_Load event'ல் பின்வரும் நிரலைச் சேர்க்கவும்.     protected void Page_Load(object sender, EventArgs e)      &#160;&#160;&#160;&#160;&#160;&#160;&#160; {       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; Label1.Text = &quot;The controller current time is &quot;+DateTime.Now.ToString();       &#160;&#160;&#160;&#160;&#160;&#160;&#160; }   படி ௫: Default.aspx ல் இந்த புதிய controlயை பதிவு செய்யவும்.  <%@ Register Src=&quot;~/WebUserControl1.ascx&quot; TagPrefix=&quot;USCR&quot;&#160; TagName=&quot;SRVRTIME&quot;%> என்னும் வரியை Default.aspx கோப்பில் முதலில் இடுவதன் மூலம் இந்த controlயை பதிவு செய்ய முடியும். பின்னர் அந்த control சேர்க்கவும். Deafult.aspx ல் பின்வருமாறு நிரல் அமையும்.     <USCR:SRVRTIME ID=&quot;SRVRTIME1&quot; runat=&quot;server&quot; />      &#160;&#160;&#160; <br />       &#160;&#160;&#160; <asp:Label ID=&quot;Label1&quot; runat=&quot;server&quot; Text=&quot;Page time&quot;></asp:Label>       &#160;&#160;&#160; <br />       &#160;&#160;&#160; <asp:Button ID=&quot;Button1&quot; runat=&quot;server&quot; onclick=&quot;Button1_Click&quot;       &#160;&#160;&#160;&#160;&#160;&#160;&#160; Text=&quot;Show current time&quot; />          படி ௬: தற்பொழுது நிரலை இயக்கினால்,      now click Show current time,        அதாவது மேலே உள்ள நேரமும் கீழே உள்ள நேரமும் ஒன்றாகவே இருக்கும். தற்பொழுது web user control க்கு மட்டும் cache செய்யப்போகிறோம். அதற்கு webusercontrol1 என்னும் பக்கத்தில்,  <%@ OutputCache Duration=&quot;30&quot; VaryByParam=&quot;None&quot; %>  என்பதைச் சேர்க்கவும்.  தற்பொழுது இயக்கவும்.        அதாவது ஒவ்வொரு 30 வினாடிகளுக்கு ஒரு முறை மட்டுமே controller time update செய்யப்படுவதைக் காண முடியும். இவ்வாறு ஒரு பக்கத்தில் உள்ள ஒரு பகுதியை மட்டுமே நகல் செய்ய முடியும்.
