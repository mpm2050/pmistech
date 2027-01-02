---
url: oops-p1-0002
title: OOPS
chapters:
  - OOPS
subtitle: 0002. Encapsulation
description: In this post We know about **0002. Encapsulation**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-10-23 21:00:00
lastmod: 2007-10-23 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## What?
- Encapsulation is the process of hiding data and exposing only necessary functionalities using class. 
- It prevents direct modification of fields and ensures controlled access.

## How?
```csharp
class Person {
    private string name; // Private field
    public void SetName(string newName) {
        name = newName;
    }
    public string GetName() {
        return name;
    }
}
```