---
url: oops-p1-0002
title: OOPS
chapters:
  - OOPS
subtitle: 0002. Encapsulation
description: இங்கு நாம் 0002. Encapsulation பற்றி அறிவோம்
categories:
  - OOPs
tags:
  - OOP
date: 2026-10-26 10:54:09
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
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