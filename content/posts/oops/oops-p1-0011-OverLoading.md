---
url: oops-p1-0011
title: OOPS
chapters:
  - OOPS
subtitle: 0011. Overloading
description: In this post We know about **0011. Overloading**
categories:
  - OOPs
tags:
  - Overloading
  - Method Overloading
  - Constructor Overloading
  - Operator overloading
companies: []
date: 2007-11-21 21:00:00
lastmod: 2007-11-21 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
### 🔁 Overloading in C# (.NET Core)
- Defining multiple methods with the same name but different signatures in the same class. 
- It’s a type of polymorphism in object-oriented programming.
Allows multiple methods with the same name but different parameters.
```csharp
class MathOperations {
    public int Add(int a, int b) {
        return a + b;
    }
    public double Add(double a, double b) {
        return a + b;
    }
}
```
## Types

```mermaid
---
config:
  treeView:
    showIcons: true
---
treeView-beta
    Overloading Types
        1. Method Overloading
        2. Constructor Overloading
        3. Operator overloading

```


### ✅ Types of Overloading in C#
1. Method Overloading
2. Constructor Overloading
3. Operator overloading


(Note: Operator overloading is also possible in C#, but less common)

---

### 1️⃣ Method Overloading
You can define methods with the same name but different parameters:
```csharp
public class Calculator
{
    public int Add(int a, int b) => a + b;
    public double Add(double a, double b) => a + b;
    public int Add(int a, int b, int c) => a + b + c;
}
```
> 👆 The compiler selects the correct method based on the number and 
types of arguments.

---

### 2️⃣ Constructor Overloading
You can have multiple constructors with different parameters:

```csharp
public class User
{
    public string Name;
    public int Age;
    public User() { }
    public User(string name)
    {
        Name = name;
    }
    public User(string name, int age)
    {
        Name = name;
        Age = age;
    }
}
```
---
### 📌 Rules for Overloading
- Must differ in NTO (number, type, or order) of parameters.
- Return type alone cannot be used to distinguish overloaded methods.
❌ Invalid Overload:
```csharp
public int Add(int a, int b) { ... }
public double Add(int a, int b) { ... } // ❌ Only return type differs
```
---
### 🛠️ Example Use Case
```csharp
public class Logger
{
    public void Log(string message)
    {
        Console.WriteLine($"Log: {message}");
    }
    public void Log(string message, string level)
    {
        Console.WriteLine($"{level.ToUpper()}: {message}");
    }
}
```
---
### ⚠️ Overloading vs Overriding (Important Distinction)
| Feature     | Overloading               | Overriding                   |
| ----------- | ------------------------- | ---------------------------- |
| Same name?  | ✅ Yes                     | ✅ Yes                        |
| Same class? | ✅ Yes                     | ❌ No (used in derived class) |
| Signature?  | ❌ Must be different       | ✅ Must be same               |
| Purpose     | Compile-time polymorphism | Runtime polymorphism         |

---


## 3. Operator overloading

C# allows user-defined types to overload operators by defining static member functions using the operator
keyword.

The following example illustrates an implementation of the + operator.

We will need to overload the + operator for the class. This is done using a static function and the operator keyword:

**Syntax**

```plain
public static <ClassName> operator +(<ClassName> c1, <ClassName> c2) 
{
    //Method body
}
```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="oops/oops-p1-0011/Program.cs"
    lang="csharp"
>}}
**Output:**
```plain

```