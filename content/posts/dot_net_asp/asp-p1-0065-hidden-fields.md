---
url: dot_net_asp-p1-0065
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Hidden Fields
description: In this post We know about **Hidden Fields**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-02-01 06:00:00
lastmod: 2007-02-01 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
உதாரணம்: படி 1: ஒரு புதிய இணைய நிரல்திட்டத்தை (Project) உருவாக்கிக் கொள்ளவும். அதில் புதிதாக ஒரு இரண்டாம் இணையப் பக்கத்தை (Default2.aspx) சேர்க்கவும்.  படி ௨: இரண்டாம் பக்கத்தில் பின்வரும் controls களைச் சேர்க்கவும்.  ஒரு Label1யைச் சேர்க்கவும். பின்னர் ஒரு HyperLink1 அதன் இணைப்புத் தொடுப்பாக Default.aspx உருவாக்கவும்.  மேலும் ஒரு Button1 சேர்க்கவும். இந்த கட்டுப்படித்தி (controls) அந்தப் பக்கத்தில் உள்ள மதிப்புகளை வழங்கிக்கு மறுபடியும் அனுப்புகிறது. படி ௩: முதல் இணையப் பக்கத்திலும் அதே போன்று செய்யவும். ஒரு Label1யைச் சேர்க்கவும். பின்னர் ஒரு HyperLink1 அதன் இணைப்புத் தொடுப்பாக Default2.aspx (கவனிக்க மாற்றம் உள்ளது) உருவாக்கவும்.  மேலும் ஒரு Button1 சேர்க்கவும். இந்த கட்டுப்படித்தி (controls) அந்தப் பக்கத்தில் உள்ள மதிப்புகளை வழங்கிக்கு மறுபடியும் அனுப்புகிறது. மேலும் ஒரு HiddenField1 சேர்க்கவும். <asp:HiddenField ID="HiddenField1" runat="server" /> படி ௫: இரண்டு பக்கங்களிலுமே Page_Load செயளியினுள் பின்வரும் நிரலைச் சேர்க்கவும். protected void Page_Load(object sender, EventArgs e)    {          int clicks;        int.TryParse(HiddenField1.Value, out clicks);        clicks++;        HiddenField1.Value = clicks.ToString();        Label1.Text = "HiddenField clicks: " + HiddenField1.Value;    }  இதில் உள்ள button1 யை click செய்யும் பொழுதெல்லாம் ஒரு எண்ணிக்கை அதிகமாவதைக் காணலாம். அதாவது button click செய்யும் பொழுது postback நடைபெறுகிறது. எனவே ஒவ்வொரு post back கிற்கும் இடையே viewstate மதிப்புகள் சேமிக்கப்படுகின்றன என்பதை அறிய முடிகிறது. பின்னர் HipherLink எனும் தொடுப்பை click செய்யவும். அது மற்றொரு பக்கத்திற்கு கொண்டு செல்லும், அங்கு புதிய HiddenField1 மதிப்பு அழிந்து விடுகிறது செய்யப்படும்.  தொகுப்புரை:  ஒரு பக்கத்தில் இருந்து மற்றொரு பக்கத்திற்குச் செல்லும் பொழுது HiddenField மதிப்பு அழிந்துவிடுகிறது.  மற்றொரு பக்கத்திற்குச் செல்லும் பொழுது ஒரு பக்கத்தில் உள்ள அனைத்து HiddenField மதிப்பு மதிப்புகளும் அழிந்துவிடுகிறது.  HiddenField மற்றும் ViewState வேறுபாடுகள்:      ViewState  HiddenField   Encryption Supports default Encryption not provide encryption stored as a simple text at the page  PostBack Stored values at postback Stored values at postback  Stored Control __VIEWSTATE the name of the hiddenfield
