---
url: oops-p1-0010
title: OOPS
chapters:
  - OOPS
subtitle: 0010. Properties
description: இங்கு நாம் 0010. Properties பற்றி அறிவோம்
categories:
  - OOPs
tags:
  - OOP
date: 2026-11-08 16:04:33
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---
## What?
Properties act as wrappers around private fields, controlling access.
```csharp
class Person {
    private string name;
    public string Name {
        get { return name; }
        set { name = value; }
    }
}
```

