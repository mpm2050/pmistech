---
url: oops-p1-0007
title: OOPS
chapters:
  - OOPS
subtitle: 0007. Static Members
description: In this post We know about **0007. Static Members**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-11-11 00:00:00
lastmod: 2007-11-11 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## What?
Static members belong to the class rather than any instance.
```csharp
class MathOperations {
    public static int Add(int a, int b) {
        return a + b;
    }
}
int result = MathOperations.Add(5, 3); // Output: 8

