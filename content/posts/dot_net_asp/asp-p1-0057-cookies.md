---
url: dot_net_asp-p1-0057
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Cookies
description: In this post We know about **Cookies**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-01-03 06:00:00
lastmod: 2007-01-03 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
  இந்தப் பதிவில் எப்படி cookies உபயோகித்து மதிப்புகளை மற்றொரு பக்கத்திற்கு கொண்டு செல்வது என்பதைப் பற்றி காணப் போகிறோம். இதனை ஒரு உதாரணத்தின் மூலமாகக் காணப் போகிறோம். படி ௧: ஒரு இணைய நிரல் திட்டத்தை உருவாக்கிக் கொள்ளவும். அதில் Default.aspx என்னும் பக்கத்தை உருவாகிக் கொள்ளவும். அதில்   <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label><br /><asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Default2.aspx" Text="Default2.aspx"></asp:HyperLink><br /><br /><asp:Button ID="Button1" runat="server" Text="Button" /> படி ௨: இதில் page_load செயலியில் பின்வரும் நிரலி இடவும்.  protected void Page_Load(object sender, EventArgs e)    {        int cokkieclicks = 0;        if (Request.Cookies["clicks"] != null)        {            cokkieclicks = int.Parse(Request.Cookies["clicks"].Value) + 1;        }        else        {            cokkieclicks = 1;        }        Response.Cookies["clicks"].Value = cokkieclicks.ToString();        Label1.Text = "Cookie clicks: " + cokkieclicks.ToString();            } படி ௩: மேலும் ஒரு இணையப் பக்கத்தை புதிதாக சேர்க்கவும். அதற்க்கு Default2.aspx எனப் பெயரிடவும்.   <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label><br /><asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Default.aspx">Default.aspx</asp:HyperLink><br /><asp:Button ID="Button1" runat="server" Text="Button" /> படி ௪:  page_load செயலியில் பின்வரும் நிரலை இடவும்.   protected void Page_Load(object sender, EventArgs e){    int cokkieclicks = 0;    if (Request.Cookies["clicks"] != null)    {        cokkieclicks = int.Parse(Request.Cookies["clicks"].Value) + 1;    }    else    {        cokkieclicks = 1;    }    Response.Cookies["clicks"].Value = cokkieclicks.ToString();       Label1.Text = "Cookie clicks: " + cokkieclicks.ToString();} பின்னர் நிரல் திட்டத்தை இயக்கவும். பின்வரும் வெளியீடைப் பெறலாம்,   HipherLink click செய்தால்,   button'யை கிளிக் செய்தால்,   முடிவு: இதில் cookies எந்த ஒரு பக்கத்திலும் பெற முடியும். மேலும் எந்த ஒரு பக்கத்திலும் அதன் மதிப்பை அதிகரிக்க முடியும். பல இணையப் பக்கங்களிலும் ஒரே மதிப்பை பெற முடியும்.
