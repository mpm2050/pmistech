---
url: dot_net_asp-p1-0078
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: SitemapDataSource
description: In this post We know about **SitemapDataSource**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-03-31 06:00:00
lastmod: 2007-03-31 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
SitemapDataSource   SitemapDataSource என்பது Site Nvigationனுக்கு உதவுகிறது. முதலில் web.sitmp என்னும் file wesiteட்டின் root directoryயில் add செய்யவும்.    Web.sitemap          <?xml version=&quot;1.0&quot; encoding=&quot;utf-8&quot; ?>    <siteMap xmlns=&quot;http://schemas.microsoft.com/AspNet/SiteMap-File-1.0&quot; >     &#160;&#160;&#160; <siteMapNode url=&quot;&quot; title=&quot;Data Sources&quot;&#160; description=&quot;&quot;>     &#160;&#160;&#160;&#160;&#160;&#160;&#160; <siteMapNode url=&quot;~/Default.aspx&quot; title=&quot;Sql Data Sources&quot;&#160; description=&quot;Sql Data Sources&quot; />     &#160;&#160;&#160;&#160;&#160;&#160;&#160; <siteMapNode url=&quot;~/ObjectDataSourcePage.aspx&quot; title=&quot;ObjectDataSourcePage&quot;&#160; description=&quot;ObjectDataSourcePage&quot; />     &#160;&#160;&#160;&#160;&#160;&#160;&#160; <siteMapNode url=&quot;~/AccessDataSourcePage.aspx&quot; title=&quot;AccessDataSourcePage&quot;&#160; description=&quot;AccessDataSourcePage&quot; />     &#160;&#160;&#160;&#160;&#160;&#160;&#160; <siteMapNode url=&quot;~/SiteMapDataSource Page.aspx&quot; title=&quot;SiteMapDataSource Page&quot;&#160; description=&quot;SiteMapDataSource Pages&quot; />     &#160;&#160;&#160;&#160;&#160;&#160;&#160; <siteMapNode url=&quot;~/XmlDataSource Page.aspx&quot; title=&quot;XmlDataSource&quot;&#160; description=&quot;XmlDataSource&quot; />     &#160;&#160;&#160; </siteMapNode>     </siteMap>  SiteMapDataSource Page.aspx  <%@ Page Language=&quot;C#&quot; %>   <!DOCTYPE html PUBLIC &quot;-//W3C//DTD XHTML 1.0 Transitional//EN&quot; &quot;http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd&quot;>   <script runat=&quot;server&quot;>    </script>   <html xmlns=&quot;http://www.w3.org/1999/xhtml&quot; >     <head id=&quot;Head1&quot; runat=&quot;server&quot;>     &#160; <title>Simple Navigation Controls</title>     </head>     <body>     &#160; <form id=&quot;form1&quot; runat=&quot;server&quot;>     &#160; <div>   &#160; <h2>Using SiteMapPath</h2>    &#160; <asp:SiteMapPath ID=&quot;SiteMapPath1&quot; Runat=&quot;server&quot;>     &#160; </asp:SiteMapPath>   &#160; <asp:SiteMapDataSource ID=&quot;SiteMapDataSource1&quot; Runat=&quot;server&quot; />   &#160; <h2>Using TreeView</h2>    &#160; <asp:TreeView ID=&quot;TreeView1&quot; Runat=&quot;Server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;>     &#160; </asp:TreeView>   &#160; <h2>Using Menu</h2>    &#160; <asp:Menu ID=&quot;Menu2&quot; Runat=&quot;server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;>     &#160; </asp:Menu>   &#160; <h2>Using a Horizontal Menu</h2>    &#160; <asp:Menu ID=&quot;Menu1&quot; Runat=&quot;server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;     &#160;&#160;&#160; Orientation=&quot;Horizontal&quot;     &#160;&#160;&#160; StaticDisplayLevels=&quot;2&quot; >     &#160; </asp:Menu>   &#160; </div>    &#160; </form>     </body>     </html>
