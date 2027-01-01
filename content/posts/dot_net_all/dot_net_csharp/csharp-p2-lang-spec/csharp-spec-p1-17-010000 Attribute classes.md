---
url: csharp-spec-p1-17-010000
title: CSharp Specification
chapters:
  - CSharp Specification
subtitle: 17-010000 Attribute classes
description: In this post We know about **17-010000 Attribute classes**
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2013-11-08 12:00:00
lastmod: 2013-11-08 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

A class that derives from the abstract class System.Attribute, whether directly or indirectly, is an attribute class. The declaration of an attribute class defines a new kind of attribute that can be placed on a declaration. By convention, attribute classes are named with a suffix of Attribute. 


```mermaid
classDiagram

System.Attribute <|-- AllAttribute
class System.Attribute{
          +String Message 
          +Exception InnerException
      }
```
