---
url: "csharp-spec-p1-16-020000"
title: "CSharp Specification"
subtitle: "16-020000 The SystemException class"
date: "2026-12-07 00:37:06"
description: ""
chapters:
  - "CSharp Specification"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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
