---
url: "csharp-spec-p1-17-010000"
title: "CSharp Specification"
subtitle: "17-010000 Attribute classes"
date: "2026-12-07 01:05:40"
description: ""
chapters:
  - "CSharp Specification"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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
