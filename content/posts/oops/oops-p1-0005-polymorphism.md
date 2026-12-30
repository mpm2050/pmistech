---
url: oops-p1-0005
title: OOPS
chapters:
  - OOPS
subtitle: '0005. Polymorphism '
description: இங்கு நாம் 0005. Polymorphism  பற்றி அறிவோம்
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-11-03 18:00:00
lastmod: 2007-11-03 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: false
---
## What?
Polymorphism allows different classes to implement the same method in different ways.

```csharp
class Shape {
    public virtual void Draw() {
        Console.WriteLine("Drawing a shape");
    }
}
class Circle : Shape {
    public override void Draw() {
        Console.WriteLine("Drawing a circle");
    }
}
```
## Types
1. RunTime
2. CompileTime