---
url: dot_net_asp-p1-0079
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: PreviousPage object
description: In this post We know about **PreviousPage object**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-04-07 12:00:00
lastmod: 2007-04-07 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சில சமயங்களில் நாம் முந்தைய பக்கத்தில் கொடுத்த மதிப்புகளை அடுத்த பக்கத்தில் பெற வேண்டிய நிலைமை ஏற்படலாம். இதனைச் சரி செய்யவே PreviousPage object உபயோகம் செய்யப்படுகிறது. இதனை ஒரு சிறிய எடுத்துக்காட்டின் மூலம் காணப் போகிறோம்.  படி ௧: ஒரு புதிய இணைய நிரல் திட்டத்தை ஆரம்பிக்கவும். அதற்க்கு PreviousPage_object எனப் பெயரிடவும். பின்னர் ஒரு பக்கத்தைச் சேர்க்கவும். அதற்கு Default.aspx எனப் பெயரிடவும்.  அதில் பின்வரும் controls களைச் சேர்க்கவும்.     Name:     <asp:TextBox ID=&quot;TextBox1&quot; runat=&quot;server&quot;></asp:TextBox>      <br />      <br />      Company:      <asp:TextBox ID=&quot;TextBox2&quot; runat=&quot;server&quot;></asp:TextBox>      <br />      <br />      <asp:Button ID=&quot;Button1&quot; runat=&quot;server&quot; Text=&quot;Submit to Page2&quot; />   இந்த இந்தப் பக்கத்தில் உள்ள மதிப்புகள் அனைத்தும் இரண்டாம் பக்கத்திற்கு அனுப்பும் படி செய்யப் போகிறோம். இதற்க்கு, இந்த button குணகத்தை இரண்டாம் பக்கத்துடன் இணைக்க வேண்டும்.  படி ௨: அதற்க்கு இரண்டாம் பக்கத்தை உருவாக்க வேண்டும் அல்லவா? இரண்டாம் பக்கத்தை Add –> New Item மூலம் புதிதாக உருவாக்கவும். அதற்க்கு Default2.aspx எனப் பெயரிடவும். இந்தப் பக்கத்தில் முந்தைய மதிப்புகளை காண்பிக்கப் போகிறோம். அதற்க்கு, பின்வருமாறு வடிவமைக்கவும்.     Previous Page Name value     <asp:TextBox ID=&quot;TextBox1&quot; runat=&quot;server&quot; Enabled=&quot;False&quot;></asp:TextBox>      <br />      Previous Page company value       <asp:TextBox ID=&quot;TextBox2&quot; runat=&quot;server&quot; Enabled=&quot;False&quot;></asp:TextBox>   படி ௩: தற்பொழுது முதல் பக்கத்தில் உள்ள button control உடன் இரண்டாம் பக்கத்தை இணைக்கவும். PostBackUrl=&quot;~/Default2.aspx&quot; என்பதன் மூலம் நாம் இணைப்பை உருவாக முடியும்.  <asp:Button ID=&quot;Button1&quot; runat=&quot;server&quot; PostBackUrl=&quot;~/Default2.aspx&quot;&#160; Text=&quot;Submit to Page2&quot; />  படி ௫: இரண்டாம் பக்கத்தில் Default2.aspx.cs என்னும் கோப்பில் பின்வருமாறு Page_Load event அமைக்கவும்.     protected void Page_Load(object sender, EventArgs e)     &#160;&#160; {      &#160;&#160;&#160;&#160;&#160;&#160; TextBox1.Text = ((TextBox) PreviousPage.FindControl(&quot;TextBox1&quot;)).Text;      &#160;&#160;&#160;&#160;&#160;&#160; TextBox2.Text = ((TextBox)PreviousPage.FindControl(&quot;TextBox2&quot;)).Text;      &#160;&#160; }      இவ்வாறு PreviousPage object மூலம் முந்தைய பக்கத்தில் உள்ள மதிப்புகளைப் பெற முடியும்.  &#160;  எனவே PreviousPage object மூலமாகவும் ஒரு பக்கத்தில் உள்ள மதிப்புகளை மற்றொரு பக்கத்திற்கு அனுப்ப முடியும்.
