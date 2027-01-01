---
url: linq-p1-0001
title: LINQ
chapters:
  - LINQ
subtitle: How to fix the error LINQ to Entities
description: In this post We know about **How to fix the error LINQ to Entities**
categories:
  - புகைப்படம்
tags:
  - NoTags
companies: []
date: 2007-09-17 15:00:00
lastmod: 2007-09-17 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

How to fix the error: LINQ to Entities does not recognize the method get_Item(Int32) method, and this method cannot be translated into a store expression.

Problem: 

DBEntity.Entities db = new DBEntity.Entities();
//string desc_txt = objReqItemEs[0].desc_txt;
var DBenitytItemEs = db.ItemEs
.Where(w =&gt; w.desc_txt.Contains( objReqItemEs[0].desc_txt)); //Error here

if (DBenitytItemEs != null)
{
objItemEs.AddRange(
DBenitytItemEs
.Select(
s =&gt; new ItemE
{
no_cod = s.no_cod,
desc_txt = s.desc_txt,
baseuom_cod = s.baseuom_cod,
inventory_dec = s.inventory_dec
}
).ToList());
}

Solution is

DBEntity.Entities db = new DBEntity.Entities();
string desc_txt = objReqItemEs[0].desc_txt; // Introduce this
 var DBenitytItemEs = db.ItemEs
 .Where(w =&gt; w.desc_txt.Contains(desc_txt)); // Solved 

if (DBenitytItemEs != null)
{
objItemEs.AddRange(
DBenitytItemEs
.Select(
s =&gt; new ItemE
{
no_cod = s.no_cod,
desc_txt = s.desc_txt,
baseuom_cod = s.baseuom_cod,
inventory_dec = s.inventory_dec
}
).ToList());
}
