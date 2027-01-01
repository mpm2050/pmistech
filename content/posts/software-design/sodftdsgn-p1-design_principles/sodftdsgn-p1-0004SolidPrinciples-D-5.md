---
url: sodftdsgn-p1-0005
title: Software Design
chapters:
  - Software Design
subtitle: SOLID principles - D Means
description: In this post We know about **SOLID principles - D Means**
categories:
  - Software Design
tags:
  - SOLID
companies: []
date: 2014-09-09 00:00:00
lastmod: 2014-09-09 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## ✅ 5. Dependency Inversion Principle (DIP)

- Depend on abstractions, not concrete classes.
- If a subclass depended on another concrete class means, we need to invert the dependency
- Through introducing Abstraction concepts (interface, abstrac class)

## My Words

- If SC Depends on BC
- Needs to introduce Inversion
- Like SC Depends IBC, BC Depends IBC

Like below

- SC -> BC
- SC -> IBC <- BC

The dependency was inverted. This is called Inversion Process.

Now Long Essay... Cheers... :)

## 🔧 **Violation:**
```csharp
class ReportPrinter {
    private PDFPrinter _printer = new PDFPrinter();
}
```
## 🔄 **Fix:**

```csharp
interface IPrinter { void Print(); }
class ReportPrinter {
    private IPrinter _printer;
    public ReportPrinter(IPrinter printer) {
        _printer = printer;
    }
}
```

Referring to the **Dependency Inversion Principle (DIP)**, the **D** in **SOLID**.

### Dependency Inversion Principle

**High-level modules should not depend on low-level modules. Both should depend on abstractions (interfaces).**

## ❌ Without DIP

```C#

public class EmployeeService

{

private readonly EmployeeRepository _repository;

public EmployeeService()

{

_repository = new EmployeeRepository();

}

}
```

## Here:

```goat
EmployeeService
↓ depends on
EmployeeRepository
```

## Problems:

- Tight coupling
- Hard to test
- Cannot easily replace repository

---

## ✅ With DIP

```C#

public interface IEmployeeRepository
{
    Task<Employee> GetByIdAsync(int id);
}

public class EmployeeRepository : IEmployeeRepository
{
    public Task<Employee> GetByIdAsync(int id)
    {
        // database code

    }
}

public class EmployeeService
{
private readonly IEmployeeRepository _repository;
    public EmployeeService(IEmployeeRepository repository)
    {
        _repository = repository;
    }
}
```

## Now:

```goat
EmployeeService
↓
IEmployeeRepository
↑
EmployeeRepository
```

Both depend on the abstraction (`IEmployeeRepository`).

---

### Why "Inversion"?

## Normal dependency:

```goat
Service → Repository
```

## After DIP:

```goat
Service → Interface ← Repository
```
The dependency direction is "inverted" toward the interface.

---

### ASP.NET Core DI Example

## Registration:

```C#

builder.Services.AddScoped<IEmployeeRepository, EmployeeRepository>();

builder.Services.AddScoped<IEmployeeService, EmployeeService>();
```

## Usage:

```C#
public EmployeeController(IEmployeeService service)
{
    _service = service;
}
```

## ASP.NET Core automatically injects:

```goat
IEmployeeService → EmployeeService
IEmployeeRepository → EmployeeRepository
```

---

### Is "Interface to Class" and "Class to Interface" DIP?

## Not exactly.

DIP is **not simply converting a class into an interface**.

## The main idea is:

```
Depend on abstractions (interfaces)
instead of
Depend on concrete implementations (classes)
```

### Quick Example

❌ Violates DIP

```C#

public class ReportService

{

private readonly SqlLogger _logger;

}
```

✅ Follows DIP

```C#

public class ReportService

{

private readonly ILogger _logger;

}
```

```C#

public class SqlLogger : ILogger

{

}
```

```C#

public class FileLogger : ILogger

{

}
```
Now you can switch implementations without changing `ReportService`.

### SOLID Summary

| Principle | Meaning |
| --- | --- |
| S   | Single Responsibility Principle |
| O   | Open/Closed Principle |
| L   | Liskov Substitution Principle |
| I   | Interface Segregation Principle |
| D   | Dependency Inversion Principle |

A common ASP.NET Core architecture applying SOLID is:

```Plain Text

Controller
↓
IEmployeeService
↑
EmployeeService
↓
IEmployeeRepository
↑
EmployeeRepository
↓
DbContext
```

This makes the application loosely coupled, testable, and easier to maintain.