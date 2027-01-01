---
url: dot_net_asp-p1-0040
title: ASP.Net
chapters:
  - ASP.Net
subtitle: ASP.NET 4.0 - Session state compression
description: In this post We know about **ASP.NET 4.0 - Session state compression**
categories:
  - SQL
tags:
  - asp
  - net
  - asp
  - net
  - session
  - management
companies: []
date: 2006-12-01 15:00:00
lastmod: 2006-12-01 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
  <?xml version=&quot;1.0&quot;?>
<configuration>
  <system.web>
    <compilation debug=&quot;true&quot; targetFramework=&quot;4.0&quot;/>
    <caching>
      <outputCache defaultProvider=&quot;MPMCacheDiskProvider&quot;>
        <providers>
          <add name=&quot;MPMCacheDiskProvider&quot; type=&quot;MyOutputCacheProvider&quot;/>
        </providers>
      </outputCache>
    </caching>
    <sessionState mode =&quot;SQLServer&quot; sqlConnectionString=&quot;&quot; compressionEnabled=&quot;true&quot;/>
&#160; </system.web></configuration>
compressionEnabled=&quot;true&quot;/ என்னும் குணகத்தின் மூலம் நாம் sessions தரவுகளை அமுக்கிய தரவுகளாக -Compressed data- மாற்ற முடியும்.
