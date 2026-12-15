---
url: "dotnet-p18-391"
title: "Dot NET"
subtitle: "391: "
date: "2018-12-18 11:19:38"
description: ""
chapters:
  - "18 Delegates and Events"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
---

### Delegates in C#

- A *Delegate* is a type-safe function pointer. 
- It is used to point to a method or a list of methods.

Delegates are generally used as *callbacks*. They support:

1. *Multicasting* - Calling more than one method with one delegate
2. *Asynchronous Method Invocation*

The `event` keyword helps to streamline delegates.