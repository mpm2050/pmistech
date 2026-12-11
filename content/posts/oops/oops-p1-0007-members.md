---
url: "oops-p1-0007"
title:  "OOPS"

subtitle: "0007. Static Members"
description: ""

chapters: 
    - "OOPS"
categories:
    - "OOPs"
tags:
    - "OOP"
date: "2026-11-08 16:01:36"
bannerinline: ""
fmContentType: "ThingBig_Content_TypeV2"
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

