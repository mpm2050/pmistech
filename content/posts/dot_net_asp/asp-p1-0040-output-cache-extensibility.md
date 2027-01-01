---
url: dot_net_asp-p1-0040
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: 4.0 - Output cache extensibility
description: In this post We know about **4.0 - Output cache extensibility**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - asp
  - net
  - output
  - cache
companies: []
date: 2006-12-05 06:00:00
lastmod: 2006-12-05 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
.NET Framework 4.0 , .NET Framework 4.5   ஏன் வெளயீடு-நகல் விரிவாக்கம் (Output cache extensibility) அவசியம்?  &#160;&#160;&#160; முந்தைய asp.net பதிப்புகளில் (3.0,3.5,2.0) நாம் Cache என்னும் Page object'ன் குணகத்தையே உபயோகம் செய்து கொண்டு இருந்தோம். மேலும் Cache class ஒரு பாதுகாக்கப் பட்டதாக (sealed class) இருந்தது எனவே நாம் நமக்குரிய எந்த ஒரு புதிய class உருவாக்க முடியாமல் இருந்தது.   #region Assembly System.Web.dll, v2.0.50727
// C:\Windows\Microsoft.NET\Framework\v2.0.50727\System.Web.dll
#endregion
using System;
using System.Collections;
using System.Reflection;
namespace System.Web.Caching
{
    // Summary:
    //     Implements the cache for a Web application. This class cannot be inherited.
    public sealed class Cache : IEnumerable
    {
&#160;
எனவே இவ்வாறு ஒரு object உருவாக்க முடியாது. 
Cache objCache = new System.Web.Caching.Cache;
இந்த நிலையே நம்மை Output cache extensibility க்கு உள்ளாக்கியது எனலாம். எனவே இந்நிலையே எவ்வாறு அணுகுவது என்பதற்கு ASP.NET 4.0 ல் புதிய அணுகுமுறையை அறிமுகம் செய்து உள்ளனர் மைக்ரோசாப்ட் நிறுவனத்தார். அதனையே நகல் கொடுப்பிகள் அல்லது Cache Providers என்று அழைக்கப்போகிறோம்.
Cache Providers – நகல் கொடுப்பிகள்:
&#160;&#160;&#160; நமக்குத் தேவையான CacheProviders களை OutputCacheProvider என்னும் அடிப்படை பிரிவியின் மூலம் பெற்றுக் கொள்ள முடியும். பின்வரும் எடுத்துக் கட்டின மூலம் நமக்குத் தேவையான CacheProvider'களை உருவாக்கப் போகிறோம். இதன் மூலம் நாம் நினைவக நகலாக்கியை (In-Memory) உருவாக்க முடியும்
using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Caching;
/// <summary>
/// Summary description for MyCacheProvider
/// </summary>
public class MyOutputCacheProvider : OutputCacheProvider
{
    public MyOutputCacheProvider()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public override object Add(string key, object entry, DateTime utcExpiry)
    {
        throw new NotImplementedException();
    }
    public override object Get(string key)
    {
        throw new NotImplementedException();
    }
    public override void Remove(string key)
    {
        throw new NotImplementedException();
    }
    public override void Set(string key, object entry, DateTime utcExpiry)
    {
        throw new NotImplementedException();
    }
}
OutputCacheProvider மேற்கண்ட Add,Remove,Get,Set என்னும் நான்கு நிரல்செயலிகளைக் கொண்டு உள்ளது.இவற்றை நமது பயன்பாட்டிற்கு ஏற்றவாறு மாற்றிக் கொள்ள முடியலப் போகிறோம்.
Configuring Cache Provider with Web.config
    <system.web>
        <compilation debug=&quot;true&quot; targetFramework=&quot;4.0&quot;/>
    <caching>
      <outputCache defaultProvider=&quot;MPMCacheDiskProvider&quot;>
        <providers>
          <add name=&quot;MPMCacheDiskProvider&quot; type=&quot;MyOutputCacheProvider&quot;/>
        </providers>
      </outputCache>
    </caching>
    </system.web>
நம்முடைய&#160; நகல் கொடுப்பி வேலை செய்கிறதா என்பதை சோதிப்போம்? Let check our output cache is working:
தற்பொழுது நமது இணையப் பயன்பாடியை (web application) இயக்கினால், நாம் பின்வரும் நிரல்போக்குப் பிழையை பெற முடியும், 
 
இதன் மூலம் நமது புதிய நகல்கொடுப்பி - cache provider - பயனுக்கு வந்து உள்ளது என்பதை அறிய முடிகிறது. தற்பொழுது நம்முடைய சொந்த ஒரு நகல் கொடுப்பிற்கான செயலிகளை எழுதப் போகிறோம். 
நகல்-பொருட்களை நினைவகவட்டில் செமிப்பதை செயல்படுத்துவோம்! Let try to cache the objects at our own disk
 தற்பொழுது ஒரு கோப்பகத்தை (Folder) உருவாக்குவோம் இதில் நம்முடைய நகலாக்கப்பட்டு உள்ள பொருட்களை இடப் போகிறோம். பின்னர் ஒரு பொருளின் ஆயுள் முடியும் தருவாயின் அதனை கோப்பகத்தில் இருந்து நீக்கி விட்டு புதிய பொருளை உருவாக்கிக் கொள்ளப் போகிறோம்.
முதலில் 
public override object Get(string key)
{
    throw new NotImplementedException();
}
என்னும் செயலின் மீது நமது நிரலைத் தொடங்குவோம்,
public override object Get(string key)
{
    //string fileName = GetFullPath(key);
    MpmCollectionItem diskItem = null;
    dict.TryGetValue(key, out diskItem);
    if (diskItem != null &amp;&amp; diskItem.utcExpiry > DateTime.Now)
    {
        dict.Remove(key);
        diskItem = null;
    }
    return diskItem;
}
இங்கு MpmCollectionItem என்பது ஒரு object, இது தரவுகளை சேமிக்க உதவும்.
MpmCollectionItem .cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
/// <summary>
/// Summary description for MpmCollectionItem
/// </summary>
public class MpmCollectionItem
{
    public MpmCollectionItem()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    private object _entry;
    public object entry
    {
        get
        {
            return _entry;
        }
        set
        {
            _entry = value;
        }
    }
    private DateTime _utcExpiry;
    public DateTime utcExpiry
    {
        get
        {
            return _utcExpiry;
        }
        set
        {
            _utcExpiry = value;
        }
    }
}
மேலும் dict என்பது ஒரு dictionary இதில்தான் நகல் எடுக்கப்படும் அனைத்துத் தரவுகலுமே சேமித்து வைக்கப்படும்.
static readonly object _lockObject = new object();
Dictionary<string, MpmCollectionItem> dict = new Dictionary<string, MpmCollectionItem>();
தற்பொழுது 
<%@ OutputCache Duration=&quot;30&quot; VaryByParam=&quot;None&quot; %>
என்னும் நிரல்வரியை Default.aspx என்னும் இணையப்பக்கத்துடன் இணைக்கவும்.
Default.aspx
<%@ Page Language=&quot;C#&quot; AutoEventWireup=&quot;true&quot; CodeFile=&quot;Default.aspx.cs&quot; Inherits=&quot;_Default&quot; %>
<%@ OutputCache Duration=&quot;30&quot; VaryByParam=&quot;None&quot; %>
<!DOCTYPE html PUBLIC &quot;-//W3C//DTD XHTML 1.0 Transitional//EN&quot; &quot;http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd&quot;>
<html xmlns=&quot;http://www.w3.org/1999/xhtml&quot;>
<head runat=&quot;server&quot;>
    <title></title>
</head>
<body>
    <form id=&quot;form1&quot; runat=&quot;server&quot;>
    <div>
        <asp:Label ID=&quot;Label1&quot; runat=&quot;server&quot; Text=&quot;Label&quot;></asp:Label>
    </div>
    </form>
</body>
</html>
Default.aspx.cs
using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = DateTime.Now.ToString();
    }
}
தற்பொழுது பின்வரும் நிரல் போக்கு வலு உருவாகிறது. எனவே <%@ OutputCache&#160; சேர்க்கப்பட்ட உடனே முதலில் அழைக்கப்படும் நிரல்செயலி, 
public override void Set(string key, object entry, DateTime utcExpiry)
    {
 
ஆகும். எனவே பின்வருமாறு set செயலியை மாற்றப் போகிறோம்.
&#160;
public override void Set(string key, object entry, DateTime utcExpiry)
   {
       MpmCollectionItem item = null;
       item =new MpmCollectionItem();
           item.entry = entry;
           item.utcExpiry = utcExpiry;
       if (dict.ContainsKey(key))
       {
           dict.TryGetValue(key, out item);
           dict[key] = item;
       }
       else
       {             
           dict.Add(key, item);
       }        
   }
மேலும் add செயலியை பின்வருமாறு உருவாக்குகிறோம்.
public override object Add(string key, object entry, DateTime utcExpiry)
{
    Set(key, entry, utcExpiry);
    return entry;
}
மேலும் Remove செயலியை பின்வருமாறு நமது தேவைக்கு ஏற்றவாறு உருவாக்க முடியும். அந்த செயலியினை தற்பொழுதைக்கு implement செய்யாமலே விட்டுவிடுகிறேன்.
public override void Remove(string key)
{
    throw new NotImplementedException();
}
எனவே முழு நிரல் பின்வருமாறு இருக்கும்.
MyCacheProvider.cs
using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Caching;
using System.IO;
using System.Web.Hosting;
/// <summary>
/// Summary description for MyCacheProvider
/// </summary>
public class MyOutputCacheProvider : OutputCacheProvider
{
    static readonly object _lockObject = new object();
    Dictionary<string, MpmCollectionItem> dict = new Dictionary<string, MpmCollectionItem>();
    public MyOutputCacheProvider()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public override object Add(string key, object entry, DateTime utcExpiry)
    {
        Set(key, entry, utcExpiry);
        return entry;
    }
    public override object Get(string key)
    {
        //string fileName = GetFullPath(key);
        MpmCollectionItem diskItem = null;
        dict.TryGetValue(key, out diskItem);
        if (diskItem != null &amp;&amp; DateTime.Now > diskItem.utcExpiry )
        {
            dict.Remove(key);//This line call the Remove(string key) method 
            diskItem = null;
        }
        if (diskItem == null)
        {
            return null;
        }
        else
        {
            return diskItem.entry;
        }
    }
   
    public override void Remove(string key)
    {
        throw new NotImplementedException();
    }
    public override void Set(string key, object entry, DateTime utcExpiry)
    {
        MpmCollectionItem item = null;
        item =new MpmCollectionItem();
            item.entry = entry;
            item.utcExpiry = utcExpiry;
        if (dict.ContainsKey(key))
        {
            dict.TryGetValue(key, out item);
            dict[key] = item;
        }
        else
        {             
            dict.Add(key, item);
        }        
    }    
}
MpmCollectionItem.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
/// <summary>
/// Summary description for MpmCollectionItem
/// </summary>
public class MpmCollectionItem
{
    public MpmCollectionItem()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    private object _entry;
    public object entry
    {
        get
        {
            return _entry;
        }
        set
        {
            _entry = value;
        }
    }
    private DateTime _utcExpiry;
    public DateTime utcExpiry
    {
        get
        {
            return _utcExpiry;
        }
        set
        {
            _utcExpiry = value;
        }
    }
}
&#160;
சுருக்கம்: OutputCacheProvider என்னும் அடிப்படை பிரிவி - class - நமது சொந்த நகல்கொடுப்பினர்களை -Cache Provider- உருவாக்கவும் அதனை நமது சொந்த நகலக இடமாகவும் பயன்படுத்திக் கொள்ள முடியும்.
