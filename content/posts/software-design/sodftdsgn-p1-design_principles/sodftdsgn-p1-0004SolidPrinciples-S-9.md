---
url: sodftdsgn-p1-0009
title: Software Design
chapters:
  - Software Design
subtitle: SOLID principles - S Means
description: A class available for single reason only.
categories:
  - Software Design
tags:
  - SOLID
companies: []
date: 2024-09-02 18:00:00
lastmod: 2024-09-02 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

## ✅ 1. Single Responsibility Principle (SRP)

- Each class should have one, and only one, reason to change.

## 🔧 **Example Violation:**  

A `User` class that:

- Manages user data
- Sends emails
- Logs activities

## 🔄 **Fix:**

- `UserManager`
- `EmailService`
- `Logger`
