---
url: oops-p1-0008
title: OOPS
chapters:
  - OOPS
subtitle: 0008. Interfaces
description: இங்கு நாம் 0008. Interfaces பற்றி அறிவோம்
categories:
  - OOPs
tags:
  - Interface
date: 2026-11-08 16:10:23
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---
## What?

- An interface defines a contract that a class must implement. It contains only method signatures.

```csharp
interface IVehicle {
    void Drive();
}
class Car : IVehicle {
    public void Drive() {
        Console.WriteLine("Driving a car");
    }
}
```

