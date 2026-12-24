---
url: oops-p1-0012
title: OOPS
chapters:
  - OOPS
subtitle: 0012. Overriding
description: இங்கு நாம் 0012. Overriding பற்றி அறிவோம்
categories:
  - OOPs
tags:
  - Overriding
companies: []
date: 2007-11-25 12:00:00
lastmod: 2007-11-25 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- Allows a subclass to provide a new implementation for a method defined in its base class.

```csharp
class Parent {
    public virtual void ShowMessage() {
        Console.WriteLine("Hello from Parent");
    }
}
class Child : Parent {
    public override void ShowMessage() {
        Console.WriteLine("Hello from Child");
    }
}
```
### 🔁 Overriding in C#
Overriding is a feature of runtime polymorphism in object-oriented programming. It allows a derived class to provide a specific implementation of a method that is already defined in its base class.

---

### ✅ When to Use Overriding
- When a base class method is marked as `virtual`, `abstract`, or `override`
- When the derived class wants to customize or completely change the behavior of that method---
### 🧱 Syntax
```csharp
public class Animal
{
    public virtual void Speak()
    {
        Console.WriteLine("Animal makes a sound");
    }
}
public class Dog : Animal
{
    public override void Speak()
    {
        Console.WriteLine("Dog barks");
    }
}
```
---
### 🔍 Keywords
| Keyword    | Description                                                |
| ---------- | ---------------------------------------------------------- |
| `virtual`  | Declares a method in the base class that can be overridden |
| `override` | Provides a new implementation in the derived class         |
| `abstract` | Forces derived classes to provide implementation           |
| `sealed`   | Prevents further overriding                                |---
### 📌 Real Example
```csharp
public class Employee
{
    public virtual double GetSalary()
    {
        return 30000;
    }
}
public class Manager : Employee
{
    public override double GetSalary()
    {
        return 60000;
    }
}
```
Usage:
```csharp
Employee emp = new Manager();
Console.WriteLine(emp.GetSalary()); // Output: 60000
```
🔎 Even though the reference is of type `Employee`, the overridden `GetSalary()` method of `Manager` is called — runtime polymorphism.

---

### ⚠️ Overriding vs Overloading
| Feature       | Overriding                        | Overloading       |
| ------------- | --------------------------------- | ----------------- |
| Defined in    | Base and Derived classes          | Same class        |
| Signature     | Must be same                      | Must be different |
| Keyword usage | `virtual`, `override`, `abstract` | None required     |
| Polymorphism  | Runtime                           | Compile-time      |---
### 🛡️ `sealed` Keyword Example
```csharp
public class Cat : Animal
{
    public sealed override void Speak()
    {
        Console.WriteLine("Cat meows");
    }
}
// This will cause a compile-time error:
// public class PersianCat : Cat
// {
//     public override void Speak() { } // ❌ can't override sealed method
// }
```
---
Would you like a visual diagram or examples with abstract classes and interfaces?
