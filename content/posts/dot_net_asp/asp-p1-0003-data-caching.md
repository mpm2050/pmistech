---
url: dot_net_asp-p1-0003
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: 3. Data Caching - தரவு நகலாக்கம்
description: In this post We know about **3. Data Caching - தரவு நகலாக்கம்**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2006-11-17 03:00:00
lastmod: 2006-11-17 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
பக்கம் முழுவதையுமே அல்லது ஒரு பக்கத்தின் குறிப்பிட்ட பகுதியை மட்டும் நகல் எடுப்பதைப் போலவே அடிக்கடி வினவப்படும் ஒரு குறிப்பிட்ட பக்கத்தின் தரவுகளையுமே நகல் எடுக்க முடியும். அதனை data caching என அழைக்கிறோம். ஒரு பக்கத்தை எவ்வளவு நேரம் எடுக்கப்பட்ட நகலை உபயோகம் செய்வது என்பதை duration என்னும் குணகம் மூலம் குறிப்பிடுவதைப் போல இங்கும் நாம் நகலாக்க நேரத்தைக் குறிப்பிட முடியும். இரண்டு வகையான நகலாக்க நேர முறைகள் உள்ளன. அவைகள்,  தரவு நகலாக்க நேர முறைகள்:     Absolute expiration: இந்த முறையில் நகல் எடுக்கப்பட்ட நேரத்திலிருந்து குறிப்பிட்ட நேரம் வரையில் எடுக்கப்பட்ட நகல் சேவையாக அனுப்பப்படும். உதாரணமாக 500 எனக் குறிப்பிட்டு இருப்பின் 500 நொடிகளுக்கு ஒவ்வொரு முறையும் தரவின் புதிய நகல் எடுக்கப்படும்.     Sliding expiration: இந்த முறையில் இறுதியாக வினவப்பட்ட நேரத்தில் இருந்து நகல் எடுக்கப்பட வேண்டிய நேரம் கணக்கிடப்படும்.    தரவின் மாற்றமும் நகலின் மாறா தன்மையும்:  உதாரணமாக ஒரு குறிப்பிட்ட தரவு மாற்றம் பெற்றுக் கொண்டே இருக்கிறது என வைத்துக் கொள்வோம். ஆனால் data caching முறையின் மூலமாக பெறப்படும் பக்கத்தில் இந்த மாற்றம் இற்றைப்படுத்தப்படவில்லை என்னும் பட்சத்தில் நாம் தவறான தரவை சேவையாக வழங்கிக் கொண்டு இருக்கிறோம் என்றே அர்த்தம். இதனைச் சரி செய்ய நகலாகத்தின் சார்புகளையும் விளக்க வேண்டும். அதாவது நகலாக்கம் ஒரு குறிப்பிட்ட தரவானது மாற்றம் அடையும் பொழுது நகலும் மாற்றம் பெற வேண்டும். இந்த தேவையே Data Caching depency க்கு அடிகோலியது எனலாம்.  Data Caching Dependency, சார்பு தரவு நகலாக்கம்:  தரவின் அடிப்படை அமைப்பியலைப் பயன் படுத்தி தரவு நகலாக்கத்தின் சார்புகளை பின்வருமாறு வகைப்படுத்தலாம். அவைகள்,     File based dependency – கோப்பு சார்பாக்கம்: இவ்வகையில் ஒரு குறிபிட்ட கோப்பில் மாற்றம் ஏற்படும் பொழுது நகல் புதிபிக்கபட வேண்டும்     Key-based dependency – பிரதான-நகல் சார்பாக்கம்: இதில் ஒரு பிரதான நகலில் மாற்றம் அல்லது பிரதான நகல் அழிக்கப்படும் பொழுது நகல் எடுக்கப்பட வேண்டும், அல்லது நகலில் மாற்றம் செய்யப் பட வேண்டும்.     SQL Cache dependency – SQL நகல் சார்பாக்கம்: இதில் தரவுத்தளத்தில் –SQL server- மாற்றம் நிகழும் பொழுது நகல் எடுக்கப்பட வேண்டும். இந்த நிகழ்வுநிரலக்கம் -implemented- SqlCacheDependency பிரிவின் -class- மூலம் நடைமுறைப்படுத்தப்படுகிறது     Aggregated cache dependency – கூட்டு நகல் சார்பாக்கம்: பல சார்புகள் ஒருங்கிணைத்து நகலாக்க தருணம் உருவாக்கப்படுகிறது. AggregatedCacheDependency பிரிவி மூலம் நகலாக்கத் தருணம் உருவாக்கப்படுகிறது.    Adding Items to Cache, நகலகத்தில் உருப்படிகளைச் சேர்த்தல்  CacheDependency பிரிவியின்&#160; தொகுபடிகள், Inheritance hierarchy of CacheDependency class:   System.Object;  System.Web.Caching.CacheDependency  &#160;&#160; இரண்டு நிரல்ச்செயலிகளின் (methods) மூலம் நகலகத்தில் (cache) ஒரு நிரல்பொருளின் (object) நகலைச் சேர்க்க முடியும் அவைகள்     Add      // Summary:
        //     Adds the specified item to the System.Web.Caching.Cache object with dependencies,
        //     expiration and priority policies, and a delegate you can use to notify your
        //     application when the inserted item is removed from the Cache.
        //
        // Parameters:
        //   key:
        //     The cache key used to reference the item.
        //
        //   value:
        //     The item to be added to the cache.
        //
        //   dependencies:
        //     The file or cache key dependencies for the item. When any dependency changes,
        //     the object becomes invalid and is removed from the cache. If there are no
        //     dependencies, this parameter contains null.
        //
        //   absoluteExpiration:
        //     The time at which the added object expires and is removed from the cache.
        //     If you are using sliding expiration, the absoluteExpiration parameter must
        //     be System.Web.Caching.Cache.NoAbsoluteExpiration.
        //
        //   slidingExpiration:
        //     The interval between the time the added object was last accessed and the
        //     time at which that object expires. If this value is the equivalent of 20
        //     minutes, the object expires and is removed from the cache 20 minutes after
        //     it is last accessed. If you are using absolute expiration, the slidingExpiration
        //     parameter must be System.Web.Caching.Cache.NoSlidingExpiration.
        //
        //   priority:
        //     The relative cost of the object, as expressed by the System.Web.Caching.CacheItemPriority
        //     enumeration. The cache uses this value when it evicts objects; objects with
        //     a lower cost are removed from the cache before objects with a higher cost.
        //
        //   onRemoveCallback:
        //     A delegate that, if provided, is called when an object is removed from the
        //     cache. You can use this to notify applications when their objects are deleted
        //     from the cache.
        //
        // Returns:
        //     An System.Object if the item was previously stored in the Cache; otherwise,
        //     null.
        //
        // Exceptions:
        //   System.ArgumentNullException:
        //     The key or value parameter is set to null.
        //
        //   System.ArgumentOutOfRangeException:
        //     The slidingExpiration parameter is set to less than TimeSpan.Zero or more
        //     than one year.
        //
        //   System.ArgumentException:
        //     The absoluteExpiration and slidingExpiration parameters are both set for
        //     the item you are trying to add to the Cache.
        public object Add(string key, object value, CacheDependency dependencies,         DateTime absoluteExpiration, TimeSpan slidingExpiration,         CacheItemPriority priority, CacheItemRemovedCallback onRemoveCallback);
    
  
  Insert 
    public void Insert(string key, object value);
public void Insert(string key, object value, CacheDependency dependencies);
    
  
பின்வரும் உதாரணத்தில் ஒரு txt கோப்பைப் (File) பொருத்து ஒரு நகல் எடுக்கப்படுவதும், எடுக்கப்படாததும் நிர்ணயம் செய்யப்படுகிறது. அந்த குறிப்பிட்ட கோப்பு மாற்றம் செய்யப்படும் பொழுது நகல் எடுக்கப்படுகிறது. இதனை எவ்வாறு செய்கிறோம் என்பதை பின்வரும் எடுத்துகாட்டு மூலம் அறியப் போகிறோம். 
 DataCaching Project:
Default.aspx
<%@ Page Language=&quot;C#&quot; AutoEventWireup=&quot;true&quot;  CodeFile=&quot;Default.aspx.cs&quot; Inherits=&quot;_Default&quot; %>
<!DOCTYPE html PUBLIC &quot;-//W3C//DTD XHTML 1.0 Transitional//EN&quot; &quot;http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd&quot;>
<html xmlns=&quot;http://www.w3.org/1999/xhtml&quot;>
<head runat=&quot;server&quot;>
    <title>Untitled Page</title>
</head>
<body>
    <form id=&quot;form1&quot; runat=&quot;server&quot;>
    <div>
    
    </div>
    <asp:GridView ID=&quot;GridView1&quot; runat=&quot;server&quot;>
    </asp:GridView>
    <br />
    <asp:Label ID=&quot;lblSourceName&quot; runat=&quot;server&quot; Text=&quot;Source&quot;></asp:Label>
    <br />
    <asp:Label ID=&quot;lbldateTime&quot; runat=&quot;server&quot; Text=&quot;Label&quot;></asp:Label>
    </form>
</body>
</html>
Default.aspx.cs
&#160;
using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Data.SqlClient;
public partial class _Default : System.Web.UI.Page 
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Cache.Get(&quot;EmpDetails&quot;) == null)
        {
            SqlConnection conn = new SqlConnection(@&quot;Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True;User Instance=True&quot;);
            SqlDataAdapter da = new SqlDataAdapter(&quot;select * from empDetails&quot;, conn);
            DataSet ds = new DataSet();
            da.Fill(ds);
            Cache.Insert(&quot;EmpDetails&quot;, ds, new System.Web.Caching.CacheDependency(Server.MapPath(&quot;TextFile.txt&quot;)));
            
            GridView1.DataSource = ds;
            lblSourceName.Text = &quot;The data get from the Server&quot;;
        }
        else
        {
            GridView1.DataSource = Cache.Get(&quot;EmpDetails&quot;);
            lblSourceName.Text = &quot;The data get from the Cache&quot;;
        }
        GridView1.DataBind();        
        lbldateTime.Text = DateTime.Now.ToString();
    }
    
}&#160; 
TextFile.txt
This file is used to change the cache property. If u change this file, the cache is reset and freshly created new one.
SQL Cache Dependency:
இரண்டு வகையான சிறப்பியல்புகள் உள்ளன
  SQL Cache Notification 
  SQL Cache invalidation 
