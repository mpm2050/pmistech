---
url: sodftdsgn-p1-0008
title: Software Design
chapters:
  - Software Design
subtitle: SOLID principles - O Means
description: In this post We know about **SOLID principles - O Means**
categories:
  - Software Design
tags:
  - SOLID
companies: []
date: 2014-09-19 21:00:00
lastmod: 2014-09-19 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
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
