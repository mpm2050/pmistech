---
url: oops-p1-0001-01
title: OOPS
chapters:
  - OOPS
subtitle: 0001.01. Concrete Class
description: In this post We know about **0001.01. Concrete Class**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-10-20 06:00:00
lastmod: 2007-10-20 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## Class
A class is a blueprint or template that defines the properties and behaviors of an object. It does not occupy memory until an object is created.  
## Object
An object is an instance of a class that holds actual data and can perform actions.
```csharp
class Car {
    public string Brand;
    public void ShowBrand() {
        Console.WriteLine("Car brand: " + Brand);
    }
}
Car myCar = new Car();         // Creating an object
myCar.Brand = "Toyota";        // Assigning a value
myCar.ShowBrand();             // Output: Car brand: Toyota
```
## Class Types

```mermaid
---
config:
  treeView:
    showIcons: true
---
treeView-beta
    Class Types
        1. Concrete Class
        2. Static Class
        3. Abstract Class
        4. Sealed Class
        5. Partial Class
        6. Nested Class
        7. Generic Class

```



### 1. Concrete Class
- The most common type.
- Can be instantiated directly.
- May contain all kinds of members (methods, fields, constructors, etc.).
```csharp
public class Car
{
    public void Drive() => Console.WriteLine("Driving");
}
```