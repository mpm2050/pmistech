---
url: sodftdsgn-p1-0006
title: Software Design
chapters:
  - Software Design
subtitle: SOLID principles - I Means
description: SOLID principles - I Means
categories:
  - Software Design
tags:
  - SOLID
companies: []
date: 2014-09-12 15:00:00
lastmod: 2014-09-12 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## ✅ 4. Interface Segregation Principle (ISP)

- Don’t force classes to implement interface (behaviors) they don’t want.

## My words

- If SC depends on I {method1, method2, ... methodn}
- I need to separate (segregate) into group of Interfaces
- Like I1 {method1}, I2{method2}, ... In {methodn}
- The interface behaviors should be related within an interface.

Now Long essay.... :)

**Segregation meaning**

1. Segregation means the act of separating people, things, or groups from one another.

**Interface Segregation meaning**

- Segregation means the act of separating an Interface's Methods, Properties into group of interfaces from one another.
- Unnecessary functionality of an interface need to split into more than one interfaces, through which allow to implement needed interfaces (functionality) only.
- We need to clasify the interface behaviors (methods) based on their functionality
- If design need more classification means just split the interface behaviors into more than one interface.

### 🔧 **Bad Interface:**

```csharp
interface IWorker {
    void Work();
    void Eat();
}
```

`RobotWorker` doesn’t need `Eat()`.

### 🔄 **Fix:**  

Split into smaller interfaces:

```csharp
interface IWork { void Work(); }
interface IEat { void Eat(); }
```
---
