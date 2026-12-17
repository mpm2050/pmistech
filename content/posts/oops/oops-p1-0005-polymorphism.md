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
date: 2026-11-08 14:42:44
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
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