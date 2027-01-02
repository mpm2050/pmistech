---
url: oops-p1-0003
title: OOPS
chapters:
  - OOPS
subtitle: 0003. Abstraction
description: In this post We know about **0003. Abstraction**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-10-27 12:00:00
lastmod: 2007-10-27 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
Abstraction hides implementation details and exposes only relevant functionalities, reducing complexity.
```csharp
abstract class Animal {
    public abstract void MakeSound();
}
class Dog : Animal {
    public override void MakeSound() {
        Console.WriteLine("Woof!");
    }
}
```
## Abstract vs Interfaces
 - Identify the situations where an interface is preferable, even though abstract classes can contain concrete implementations.
You mean abstract class can contain abstract members?
Now interface is going to have only abstract methods? 
So why we need an interface when alread have an abstract class?
Great question! Let's break it down clearly and compare **abstract classes** and **interfaces** in C# so you can understand **why both still have unique purposes**, even with newer C# versions.

---
## 🧠 **Yes:**
- **Abstract classes** **can** contain **abstract members** (methods or properties without implementation), and also **non-abstract (implemented) members**.
- **Interfaces** traditionally had only **abstract methods**, but since **C# 8.0**, interfaces can have **default implementations** too.
So it sounds like they’re becoming similar — but here’s **why we still need both**:---
## 🔍 **Abstract Class vs Interface – Key Differences**
| Feature          | **Abstract Class**                             | **Interface**                                    |
| ---------------- | ---------------------------------------------- | ------------------------------------------------ |
| Inheritance      | Only **one abstract class** allowed            | **Multiple interfaces** can be implemented       |
| Constructors     | ✅ Can have constructors                        | ❌ Cannot have constructors                       |
| Fields           | ✅ Can declare fields                           | ❌ Cannot declare fields                          |
| Access Modifiers | ✅ Can use `private`, `protected`, `public`     | ❌ Only `public` (by default, even in C# 8+)      |
| Implementation   | Can have both abstract and implemented members | Can have default methods (C# 8+)                 |
| Purpose          | Shared **base functionality** or state         | Shared **contract**, loosely coupled             |
| Use case         | Use when sharing code + enforcing structure    | Use when only enforcing method/property contract |---
### ✅ **When to Use an Interface**
- You need to define a **contract** with **no shared implementation/state**.
- You want **multiple inheritance** of behavior across unrelated types.
- You’re building with **loose coupling** and **dependency injection** (e.g., `ILogger`, `IDisposable`, etc.).
- You want to **mock or test** behaviors easily.
```csharp
public interface ILogger
{
    void Log(string message);
}
```
---
### ✅ **When to Use an Abstract Class**
- You need to define **base functionality or shared state**.
- You want to enforce **some default behavior** along with required overrides.
- You want to have **fields**, **constructors**, or **access modifiers** (like `protected` methods).
```csharp
public abstract class Animal
{
    protected string Name;
    public Animal(string name) => Name = name;
    public abstract void Speak();
    public void Eat() => Console.WriteLine($"{Name} is eating");
}
```
---
## 🧠 **Analogy**
- **Interface** = Contract (like a job description)
- **Abstract class** = Contract **+ partial implementation** (like a base template)---
## 📌 **Why We Still Need Interfaces**
### 1. ✅ **Multiple Inheritance**
C# doesn't support multiple inheritance for classes — but it **does support multiple interfaces**:
```csharp
interface ILogger { void Log(); }
interface IDatabase { void Save(); }
class MyApp : ILogger, IDatabase
{
    public void Log() { ... }
    public void Save() { ... }
}
```
> 🧩 **Interfaces let you build flexible systems** with many small, reusable contracts.

---

### 2. ✅ **Dependency Injection & Loose Coupling**
Interfaces are the **foundation of dependency injection**:
```csharp
public interface IPaymentService
{
    void ProcessPayment();
}
public class PaymentProcessor
{
    private readonly IPaymentService _service;
    public PaymentProcessor(IPaymentService service)
    {
        _service = service;
    }
    public void Process() => _service.ProcessPayment();
}
```
> 🔄 Now you can inject `PaypalService`, `StripeService`, or a mock in testing — **without changing the main logic**.

---

### 3. ✅ **Unit Testing**
Interfaces make **mocking and testing** easier:
```csharp
public class MockPaymentService : IPaymentService
{
    public bool WasCalled = false;
    public void ProcessPayment() => WasCalled = true;
}
```
---
### 4. ✅ **Standardization Without Implementation**
Interfaces allow you to **enforce behavior** across unrelated classes:
```csharp
interface IPrintable
{
    void Print();
}
class Invoice : IPrintable { ... }
class Report : IPrintable { ... }
```
> Abstract classes can't be used here unless both share a common base — which may not always be desirable or possible.

---

## 🔄 So, Why Not Use Only Abstract Classes?
Because **interfaces** are:
- More **flexible**
- Better for **multiple inheritance**
- Ideal for **cross-cutting concerns** (e.g., logging, validation)
- Lightweight and **decoupled** from implementation
Use **abstract classes** when:
- You have a **shared base implementation**
- You want to **extend behavior with default logic**
Use **interfaces** when:
- You want to define a **contract**
- You want **flexibility** and **decoupling**---
> "Why do we need interfaces if we already have **abstraction** using abstract classes? Aren’t they both doing similar things?"
## 🎯 Conclusion
Even though interfaces now support **default methods**, we **still need both** because:
- Interfaces are about **capability** (`ICanFly`, `ISerializable`)
- Abstract classes are about **shared identity/state/behavior** (e.g., `BaseController`, `DbContext`)
