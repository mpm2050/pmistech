---
url: dot_net_asp-p1-0067
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Insert rows at a table using InsertParameters
description: In this post We know about **Insert rows at a table using InsertParameters**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - insertparameters
companies: []
date: 2007-02-08 12:00:00
lastmod: 2007-02-08 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
At default.aspx    <asp:Repeater ID=&quot;Repeater3&quot; runat=&quot;server&quot; DataSourceID=&quot;SqlDataSource3&quot;>      &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <HeaderTemplate>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; Shopping Cart       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; </HeaderTemplate>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <ItemTemplate>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; </ItemTemplate>       &#160;&#160;&#160;&#160;&#160;&#160;&#160; </asp:Repeater>       &#160;&#160;&#160;&#160;&#160;&#160;&#160; <asp:SqlDataSource ID=&quot;SqlDataSource3&quot; runat=&quot;server&quot;       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; ConnectionString=&quot;<%$ ConnectionStrings:ConnectionString %>&quot;       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; SelectCommand=&quot;SELECT products.prodName, category.catName, shopCart.prodQty, products.prodPrice, shopCart.prodQty * products.prodPrice AS total FROM category INNER JOIN products ON category.catId = products.catId INNER JOIN shopCart ON products.prodId = shopCart.prodId&quot;       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;  InsertCommand=&quot;INSERT INTO shopCart(prodId, prodQty) VALUES (@prodId, @prodQty)&quot;        &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; UpdateCommand=&quot;UPDATE shopCart SET prodId = @prodId, prodQty = @prodQty&quot;>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <InsertParameters>        &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <asp:Parameter Name=&quot;prodId&quot; />         &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <asp:Parameter Name=&quot;prodQty&quot; />         &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; </InsertParameters>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <UpdateParameters>       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <asp:Parameter Name=&quot;prodId&quot; />       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; <asp:Parameter Name=&quot;prodQty&quot; />       &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; </UpdateParameters>       &#160;&#160;&#160;&#160;&#160;&#160;&#160; </asp:SqlDataSource>   at default.aspx.cs  protected void LinkButton2_Click(object sender, EventArgs e)   &#160;&#160;&#160;&#160;&#160;&#160; {    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; LinkButton obj = (LinkButton)sender;    &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; SqlDataSource3.InsertParameters[&quot;prodId&quot;].DefaultValue =&#160; obj.CommandName;     &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; SqlDataSource3.InsertParameters[&quot;prodQty&quot;].DefaultValue&#160; = &quot;1&quot;;      &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; SqlDataSource3.Insert();   &#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; SqlDataSource3.DataBind();   &#160;&#160;&#160;&#160;&#160;&#160; }
