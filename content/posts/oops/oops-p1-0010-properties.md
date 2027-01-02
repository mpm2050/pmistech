---
url: oops-p1-0010
title: OOPS
chapters:
  - OOPS
subtitle: 0010. Properties
description: In this post We know about **0010. Properties**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-11-18 06:00:00
lastmod: 2007-11-18 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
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

