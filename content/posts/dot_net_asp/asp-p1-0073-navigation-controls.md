---
url: dot_net_asp-p1-0073
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Navigation Controls - உலவிகள்
description: In this post We know about **Navigation Controls - உலவிகள்**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - navigation
  - controls
companies: []
date: 2007-03-02 06:00:00
lastmod: 2007-03-02 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ASP.NET Navigation Controls – உலவிகள் என்பது நமது இணைய தளத்தின் அனைத்து வித பக்கங்களுக்கும் மிகச் சுலபமான வழிகளில் சென்றடைய உதவும் controls எனக் கூறலாம். அவைகளின் பயன்பாடு மற்றும் பயன்படுத்தும் முறை குறித்து இங்கு காணபபோகிறோம்.  அவைகள்     Menu     SiteMapPath     TreeView      &#160;  SitemapDataSource                                                                     SitemapDataSource என்பது Site Nvigationனுக்கு உதவுகிறது. முதலில் web.sitmp என்னும் file wesiteட்டின் root directoryயில் add செய்யவும்.                                           Web.sitemap                        <?xml version=&quot;1.0&quot; encoding=&quot;utf-8&quot; ?>            <siteMap xmlns=&quot;http://schemas.microsoft.com/AspNet/SiteMap-File-1.0&quot; >             <siteMapNode url=&quot;&quot; title=&quot;Data Sources&quot; description=&quot;&quot;>             <siteMapNode url=&quot;~/Default.aspx&quot; title=&quot;Sql Data Sources&quot; description=&quot;Sql Data Sources&quot; />             <siteMapNode url=&quot;~/ObjectDataSourcePage.aspx&quot; title=&quot;ObjectDataSourcePage&quot; description=&quot;ObjectDataSourcePage&quot; />             <siteMapNode url=&quot;~/AccessDataSourcePage.aspx&quot; title=&quot;AccessDataSourcePage&quot; description=&quot;AccessDataSourcePage&quot; />             <siteMapNode url=&quot;~/SiteMapDataSource Page.aspx&quot; title=&quot;SiteMapDataSource Page&quot; description=&quot;SiteMapDataSource Pages&quot; />             <siteMapNode url=&quot;~/XmlDataSource Page.aspx&quot; title=&quot;XmlDataSource&quot; description=&quot;XmlDataSource&quot; />             </siteMapNode>             </siteMap>                     SiteMapDataSource Page.aspx           <%@ Page Language=&quot;C#&quot; %>           <!DOCTYPE html PUBLIC &quot;-//W3C//DTD XHTML 1.0 Transitional//EN&quot; &quot;http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd&quot;>           <script runat=&quot;server&quot;>            </script>           <html xmlns=&quot;http://www.w3.org/1999/xhtml&quot; >             <head id=&quot;Head1&quot; runat=&quot;server&quot;>             <title>Simple Navigation Controls</title>             </head>             <body>             <form id=&quot;form1&quot; runat=&quot;server&quot;>             <div>           <h2>Using SiteMapPath</h2>            <asp:SiteMapPath ID=&quot;SiteMapPath1&quot; Runat=&quot;server&quot;>             </asp:SiteMapPath>           <asp:SiteMapDataSource ID=&quot;SiteMapDataSource1&quot; Runat=&quot;server&quot; />           <h2>Using TreeView</h2>            <asp:TreeView ID=&quot;TreeView1&quot; Runat=&quot;Server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;>              </asp:TreeView>           <h2>Using Menu</h2>            <asp:Menu ID=&quot;Menu2&quot; Runat=&quot;server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;>             </asp:Menu>           <h2>Using a Horizontal Menu</h2>            <asp:Menu ID=&quot;Menu1&quot; Runat=&quot;server&quot; DataSourceID=&quot;SiteMapDataSource1&quot;             Orientation=&quot;Horizontal&quot;             StaticDisplayLevels=&quot;2&quot; >             </asp:Menu>           </div>            </form>             </body>             </html>               
