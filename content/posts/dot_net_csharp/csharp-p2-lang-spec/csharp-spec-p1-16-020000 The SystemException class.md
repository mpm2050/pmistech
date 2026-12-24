---
url: csharp-spec-p1-16-020000
title: CSharp Specification
chapters:
  - CSharp Specification
subtitle: 16-020000 The SystemException class
description: இங்கு நாம் 16-020000 The SystemException class பற்றி அறிவோம்
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2013-10-25 00:00:00
lastmod: 2013-10-25 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


The System.Exception class is the base type of all exceptions.

```mermaid
classDiagram

System.Exception <|-- AllExceptions
class System.Exception{
          +String Message 
          +Exception InnerException
      }
```
