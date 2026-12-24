---
url: iq-p1-0020
title: Interview Questions
chapters:
  - Interview Questions
subtitle: Interview Questions
description: ஒரு class மற்றொரு class‑இன் properties மற்றும் methods‑ஐ பெறுவது
categories:
  - Interview Questions
tags:
  - Inheritance
  - Implementation
  - Interface
companies: []
date: 2014-05-30 12:00:00
lastmod: 2014-05-30 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 1. **Inheritance (General Concept)**
- **Definition**: ஒரு class மற்றொரு class‑இன் properties மற்றும் methods‑ஐ பெறுவது.  
- **Purpose**: Code reuse, hierarchy உருவாக்குதல், polymorphism support.  
- **Example (C#)**:
  ```csharp
  class Animal {
      public void Eat() { Console.WriteLine("Eating..."); }
  }
  class Dog : Animal {
      public void Bark() { Console.WriteLine("Barking..."); }
  }
  ```
  இங்கே `Dog` class, `Animal` class‑இன் `Eat()` method‑ஐ inherit செய்கிறது.

---

### 2. **Implementation Inheritance**
- **Definition**: Base class‑இல் உள்ள **actual implementation** (method body, logic)‑ஐ child class directly reuse செய்வது.  
- **Pros**: Quick reuse of existing code.  
- **Cons**: Tight coupling → base class change child class‑ஐ பாதிக்கும்.  
- **Example**:
  ```csharp
  class Base {
      public void Print() { Console.WriteLine("Base Print"); }
  }
  class Derived : Base {
      // Print() method already implemented in Base → reused directly
  }
  ```
---
### 3. **Interface Inheritance**
- **Definition**: ஒரு class, interface‑ஐ implement செய்வது. Interface methods‑க்கு **implementation இல்லை**, only contract.  
- **Purpose**: Loose coupling, multiple inheritance support.  
- **Example**:
  ```csharp
  interface IPrinter {
      void Print();
  }
  class ConsolePrinter : IPrinter {
      public void Print() {
          Console.WriteLine("Printing to console");
      }
  }
  ```
  இங்கே `ConsolePrinter` class, `IPrinter` interface‑இன் contract‑ஐ implement செய்கிறது.

---

### 🔑 Key Differences
| Concept                  | What it means | Coupling | Example |
|---------------------------|---------------|----------|---------|
| **Inheritance**           | General reuse of members | Medium | `Dog : Animal` |
| **Implementation Inheritance** | Reuse of actual method logic | High (tight) | `Derived : Base` |
| **Interface Inheritance** | Only contract, no logic | Low (loose) | `ConsolePrinter : IPrinter` |---
👉 சுருக்கமாக:  
- **Inheritance** = broad idea (properties + methods reuse).  
- **Implementation Inheritance** = reuse of actual code logic from base class.  
- **Interface Inheritance** = only contract, child must provide its own implementation.  
