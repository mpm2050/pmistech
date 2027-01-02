---
url: oops-p1-0004
title: OOPS
chapters:
  - OOPS
subtitle: 0004. Inheritance
description: In this post We know about **0004. Inheritance**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-10-31 03:00:00
lastmod: 2007-10-31 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---

## What?

- Inheritance allows a class to acquire properties and behavior from another class, 
- Promoting code reuse.


```csharp

class Parent {
    public void ShowMessage() {
        Console.WriteLine("Hello from Parent");
    }
}

class Child : Parent { }

```


### What is Inheritance?

- Deriving new classes from existing classes.

Every base class has a `ToString()` method and that performs exactly the same task - converting an instance of a class into a string.

Using inheritance, we make new classes from existing ones.

*Example: Graphics*

- `Image` - Base class
- `Bitmap` - Derived from `Image`

```mermaid
classDiagram
      Image <|-- Bitmap
```


`Bitmap` provides more functionality and enables you to do more with pictures.

### Custom Exceptions using Inheritance

We can create custom exceptions by inheriting from `System.ApplicationException`.

```csharp
class DerivedException : System.ApplicationException
{
    public override string Message
    {
        get { return "An error occurred"; }
    }
}
```

We can throw a new exception because it derives the behavior of the base class.

```csharp

try
{
    throw new DerivedException();
}
catch (DerivedException de)
{
    Console.WriteLine("Source: {0}, Error: {1}",
        de.Source, de.Message);
}
```

*Diagram logic:*

```mermaid
classDiagram
     
      System.ApplicationException <|-- DerivedException
     
```

### Polymorphism

> Another benefit of inheritance is the ability to use derived classes interchangeably, a concept called *Polymorphism*.

*Diagram:*


```mermaid
classDiagram
      System.Drawing.Brush <|-- HatchBrush
      System.Drawing.Brush <|-- LinearGradientBrush
      System.Drawing.Brush <|-- PathGradientBrush
	  System.Drawing.Brush <|-- SolidBrush
      System.Drawing.Brush <|-- TextureBrush
      class HatchBrush{
      }
      class LinearGradientBrush{
      }
      class PathGradientBrush{
      }
	  class SolidBrush{
      }
      class TextureBrush{
      }
```

> `Graphics.DrawRectangle` needs an object of the base Brush class object as a parameter. Instead, whenever an object of the base Brush class, you can pass one of the Derived class from Brush class. Similarly you could pass an object of that class to `Graphics.DrawRectangle`.

> We can either use the reference of base class... Polymorphism

---

### Interfaces

> *Interfaces* also known as *contracts*, define a common set of members that all classes that implement the interface must provide.

*Diagrams:*

```mermaid
classDiagram
      class IComparable{          
          -CompareTo()
      }
      class IDisposable{
          +Dispose()
      }
```

### What is an Interface? 
- *IComparable* - Compare instances equality
- *IDisposable* - Clear the resources.
- *IConvertible* - a class to be converted to base types Boolean, Byte, Double, String.
- *IClonable* - Supports copying an object.
- *IEquatable* - Allow you to implement the equality.
- *IFormattable* - Enables you to convert value of an object into a specifically formatted string. his provides greater flexibility than the base `ToString` method.
