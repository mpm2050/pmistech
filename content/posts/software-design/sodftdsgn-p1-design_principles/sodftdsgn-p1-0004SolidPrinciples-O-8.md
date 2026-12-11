---
url: "sodftdsgn-p1-0008"
title:  "Software Design"

subtitle: "SOLID principles - O Means"
description: ""

chapters: 
    - "Software Design"
categories:
    - "Software Design"
tags:
    - "SOLID"
date: "2026-06-30 23:00:00"
bannerinline: ""
fmContentType: "ThingBig_Content_TypeV2"
---

## ✅ 2. Open/Closed Principle (OCP)
**Software entities should be open for extension but closed for modification.**
🔧 **Example:**  
Rather than modifying a `PaymentProcessor` class to support new payment types...
🔄 **Fix:**  
Use **polymorphism** to **extend** behavior:
```csharp
interface IPaymentMethod { void Pay(); }
class CreditCard : IPaymentMethod { public void Pay() { /*...*/ } }
class PayPal : IPaymentMethod { public void Pay() { /*...*/ } }
```
