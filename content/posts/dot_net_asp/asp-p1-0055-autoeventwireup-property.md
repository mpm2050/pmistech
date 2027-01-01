---
url: dot_net_asp-p1-0055
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: AutoEventWireUp Property
description: In this post We know about **AutoEventWireUp Property**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - autoeventwireup
companies: []
date: 2006-12-27 00:00:00
lastmod: 2006-12-27 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
நோக்கம்  ஒவ்வொரு புதிய இணையப்பக்கத்தை ஆரம்பிக்கும் பொழுதும் முதல் வரியாக <%@ Page Language=&quot;C#&quot; AutoEventWireup=&quot;true&quot;&#160; CodeFile=&quot;Default.aspx.cs&quot; Inherits=&quot;_Default&quot; %> இருக்கின்றது இதில் AutoEventWireup என்றால் என்ன என்பதைப் பற்றி தெரிந்து கொள்வதே இந்தக் கட்டுரையில் நோக்கம்.  உதாரணம்:  பின்வருமாறு ஒரு பக்கத்தை உருவாக்குவோம்.   Default.aspx     <%@ Page Language=&quot;C#&quot; AutoEventWireup=&quot;true&quot;&#160; CodeFile=&quot;Default.aspx.cs&quot; Inherits=&quot;_Default&quot; %>     <!DOCTYPE html PUBLIC &quot;-//W3C//DTD XHTML 1.0 Transitional//EN&quot; &quot;http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd&quot;>     <html xmlns=&quot;http://www.w3.org/1999/xhtml&quot;>     <head runat=&quot;server&quot;>     &#160;&#160;&#160; <title>Untitled Page</title>     </head>     <body>     &#160;&#160;&#160; <form id=&quot;form1&quot; runat=&quot;server&quot;>     &#160;&#160;&#160; <div>     &#160;&#160;&#160; <asp:Label ID=&quot;Label1&quot; runat=&quot;server&quot; Text=&quot;AutoEventWireupExample Check&quot;></asp:Label>     &#160;&#160;&#160; </div>     &#160;&#160;&#160; </form>     </body>     </html>    மேலும்  Default.aspx.cs     using System;     using System.Configuration;     using System.Data;     using System.Linq;     using System.Web;     using System.Web.Security;     using System.Web.UI;     using System.Web.UI.HtmlControls;     using System.Web.UI.WebControls;     using System.Web.UI.WebControls.WebParts;     using System.Xml.Linq;     public partial class _Default : System.Web.UI.Page     {     &#160;&#160;&#160; protected void Page_Load(object sender, EventArgs e)     &#160;&#160;&#160; {     &#160;&#160;&#160;&#160;&#160;&#160;&#160; Label1.Text = System.DateTime.Now.ToString();     &#160;&#160;&#160; }     }    வெளியீடு:  இதன் வெளியீடு பின்வருமாறு அமையும்.     Default.aspx:  முதல் வரியை பின்வருமாறு மாற்றவும்.     <%@ Page Language=&quot;C#&quot; AutoEventWireup=&quot;false&quot;&#160; CodeFile=&quot;Default.aspx.cs&quot; Inherits=&quot;_Default&quot; %>   தற்பொழுது வெளியீடு,     அதாவது Default.aspx.cs ல் உள்ள protected void Page_Load(object sender, EventArgs e)&#160; அழைக்கப்படவில்லை. எனவே AutoEventWireup என்பது இணையப்பக்கத்தில் உள்ள Page object'ன் virtual events களை அழைக்கப்பட வேண்டும் என்றால் AutoEventWireup == &quot;true&quot; என இருத்தல் வேண்டும் என்பது தெள்ளத் தெளிவாகிறது.  AutowireUp through Web.config:  <configuration>   ….    <system.web>    <pages autoEventWireup=&quot;false&quot;>    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <controls>    &#160;&#160;&#160;&#160;&#160;&#160;&#160; <add tagPrefix=&quot;asp&quot; namespace=&quot;System.Web.UI&quot; assembly=&quot;System.Web.Extensions, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35&quot;/>    &#160;&#160;&#160;&#160;&#160;&#160;&#160; <add tagPrefix=&quot;asp&quot; namespace=&quot;System.Web.UI.WebControls&quot; assembly=&quot;System.Web.Extensions, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35&quot;/>    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; </controls>    &#160;&#160;&#160;&#160;&#160;&#160;&#160; </pages>  ….  Through constructor calling the page events:  public partial class _Default : System.Web.UI.Page    {    &#160; &#160; public _Default()     &#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160; this.Load += new EventHandler(_Default_Load);    &#160;&#160;&#160; }   &#160;&#160;&#160; void _Default_Load(object sender, EventArgs e)   &#160;&#160;&#160; {&#160;&#160;&#160;&#160; &#160;&#160;&#160;&#160;&#160;&#160;&#160; Label1.Text = System.DateTime.Now.ToString();    &#160;&#160;&#160; }    }  முடிவு: எனவே autowireup என்னும் குணகம் தானாகவே page's overrided evetns களை அழைத்திடப் பயன்படுகிறது.
