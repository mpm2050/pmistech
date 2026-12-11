---
url: "sodftdsgn-p1-0007"
title:  "Software Design"

subtitle: "SOLID principles - L Means"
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

## ✅ 3. Liskov Substitution Principle (LSP)

- **Objects of a superclass should be replaceable with objects of a subclass without breaking the app.**

## 🔧 **Example Violation:**  

- If a `Bird` class has `Fly()`, and `Penguin : Bird`, then calling `penguin.Fly()` would break logic.

## 🔄 **Fix:**  

Reorganize inheritance:
- `Bird` → `FlyingBird`, `NonFlyingBird`





