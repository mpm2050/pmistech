---
url: oops-p1-0001-00
title: OOPS
chapters:
  - OOPS
subtitle: 0001. Class and Object
description: In this post We know about **0001. Class and Object**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-10-16 15:00:00
lastmod: 2007-10-16 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## Class
A class is a blueprint or template that defines the properties and behaviors of an object. It does not occupy memory until an object is created.  
## Object
An object is an instance of a class that holds actual data and can perform actions.
```csharp
class Car {
    public string Brand;
    public void ShowBrand() {
        Console.WriteLine("Car brand: " + Brand);
    }
}
Car myCar = new Car();         // Creating an object
myCar.Brand = "Toyota";        // Assigning a value
myCar.ShowBrand();             // Output: Car brand: Toyota
```
## Class Types

```mermaid
---
config:
  treeView:
    showIcons: true
---
treeView-beta
    Class Types
        1. Concrete Class
        2. Static Class
        3. Abstract Class
        4. Sealed Class
        5. Partial Class
        6. Nested Class
        7. Generic Class

```



### 1. Concrete Class
- The most common type.
- Can be instantiated directly.
- May contain all kinds of members (methods, fields, constructors, etc.).
```csharp
public class Car
{
    public void Drive() => Console.WriteLine("Driving");
}
```
---
### 2. Static Class
- Cannot be instantiated.
- Contains only **static members**.
- Used for **utility/helper** methods.
```csharp
public static class MathHelper
{
    public static int Add(int a, int b) => a + b;
}
```
> ⚠️ Cannot have constructors, fields, or properties that aren't static.

---

### 3. Abstract Class
- Cannot be instantiated directly.
- Can contain **abstract** (unimplemented) and **concrete** (implemented) methods.
- Meant to be a **base class**.
- Abstract classes provide base functionality with optional method implementations.
```csharp
public abstract class Animal
{
    public abstract void Speak(); // Must be implemented in derived classes
    public void Eat() => Console.WriteLine("Eating");
}
```
```csharp
abstract class Animal {
    public abstract void MakeSound();
    public void Sleep() {
        Console.WriteLine("Sleeping...");
    }
}
class Dog : Animal {
    public override void MakeSound() {
        Console.WriteLine("Woof!");
    }
}
```
---
### 4. Sealed Class
- **Cannot be inherited**.
- Useful to prevent further extension of a class.
Prevent inheritance from a particular class.
```csharp
sealed class FinalClass {
    public void ShowMessage() {
        Console.WriteLine("This class cannot be inherited.");
    }
}
```
```csharp
public sealed class Logger
{
    public void Log(string msg) => Console.WriteLine(msg);
}
```
> ⚠️ You can **instantiate** sealed classes, just not inherit them.
### How can you avoid a class from being inherited?
- Through declaring a class sealed one. 
- The keyword sealed is used to define a class a s a sealed class. 
- Through which we can prevent the modification of the class which will not be used in the derived classes. ---
### 5. Partial Class
- Allows a class definition to be **split across multiple files**.
- Commonly used in ASP.NET Core (e.g., auto-generated code).
```csharp
// File 1
public partial class Person
{
    public string Name { get; set; }
}
// File 2
public partial class Person
{
    public void Greet() => Console.WriteLine($"Hello {Name}");
}
```
---
### 6. Nested Class
- A class defined **inside another class**.
- Can access private members of the outer class.
```csharp
public class Outer
{
    private int x = 42;
    public class Inner
    {
        public void Show() => Console.WriteLine("Inside Inner Class");
    }
}
```
---
### 7. Generic Class
- Works with **different data types**.
- Improves **reusability** and **type safety**.
```csharp
public class Box<T>
{
    public T Value { get; set; }
}
```
Usage:
```csharp
var intBox = new Box<int> { Value = 10 };
var strBox = new Box<string> { Value = "Hello" };
```
---
### 🔹 Summary Table
| Class Type | Can Instantiate? | Can Inherit? | Purpose                            |
| ---------- | ---------------- | ------------ | ---------------------------------- |
| Concrete   | ✅                | ✅            | Regular class                      |
| Static     | ❌                | ❌            | Utility logic                      |
| Abstract   | ❌                | ✅            | Base class with enforced methods   |
| Sealed     | ✅                | ❌            | Final class (no inheritance)       |
| Partial    | ✅                | ✅            | Spread class logic over files      |
| Nested     | ✅                | ✅            | Organize code inside outer classes |
| Generic    | ✅                | ✅            | Type-flexible class                |
---
