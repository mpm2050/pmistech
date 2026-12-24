---
url: sodftdsgn-p1-0007
title: Software Design
chapters:
  - Software Design
subtitle: SOLID principles - L Means
description: இங்கு நாம் SOLID principles - L Means பற்றி அறிவோம்
categories:
  - Software Design
tags:
  - SOLID
companies: []
date: 2014-09-16 06:00:00
lastmod: 2014-09-16 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## ✅ 3. Liskov Substitution Principle (LSP)

- **Objects of a superclass should be replaceable with objects of a subclass without breaking the app.**

## 🔧 **Example Violation:**  

- If a `Bird` class has `Fly()`, and `Penguin : Bird`, then calling `penguin.Fly()` would break logic.

## 🔄 **Fix:**  

Reorganize inheritance:
- `Bird` → `FlyingBird`, `NonFlyingBird`





