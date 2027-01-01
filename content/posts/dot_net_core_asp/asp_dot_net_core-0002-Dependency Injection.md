---
url: asp_dot_net_core-0002
title: Dot Net ASP.Net Core
chapters:
  - ASP.Net Core
subtitle: Dependency Injection
description: In this post We know about **Dependency Injection**
categories:
  - ASP.Net Core
tags:
  - ASP.Net Core
companies: []
date: 2007-06-08 03:00:00
lastmod: 2007-06-08 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## [Understanding Dependency Injection]()
**Dependency Injection (DI)** is a design pattern used in software engineering to achieve **loose coupling** between classes and their dependencies. Instead of a class creating its own dependencies, they are provided by an external source, often referred to as an **injector**.
## Key Concepts
## Dependency
A **dependency** is an object that another object relies on. For example, if class A uses functionality from class B, then class A is dependent on class B.
## 
Thanks for the clarification! Here's your content on **Dependency Injection in C#**, professionally formatted with corrected syntax, structure, and examples tailored for C# developers:---
# 🔧 Dependency Injection in C#
**Dependency Injection (DI)** is a design pattern in which an object receives its dependencies from an external source rather than creating them internally. This promotes loose coupling, enhances testability, and improves maintainability.

---

## 📦 Types of Dependency Injection
### 1. Constructor Injection
Dependencies are provided through the class constructor.
```csharp
public class Engine {
    public void Start() {
        Console.WriteLine("Engine started.");
    }
}
public class Car {
    private Engine _engine;
    public Car(Engine engine) {
        _engine = engine;
    }
    public void Drive() {
        _engine.Start();
        Console.WriteLine("Car is driving.");
    }
}
```
---
### 2. Setter Injection
Dependencies are set through public properties or setter methods.
```csharp
public class Car {
    private Engine _engine;
    public void SetEngine(Engine engine) {
        _engine = engine;
    }
    public void Drive() {
        _engine?.Start();
        Console.WriteLine("Car is driving.");
    }
}
```
---
### 3. Interface Injection
The dependency provides an injector method that accepts the dependency. The client must implement an interface that exposes a method to receive the dependency.
```csharp
public interface IEngineAware {
    void SetEngine(Engine engine);
}
public class Car : IEngineAware {
    private Engine _engine;
    public void SetEngine(Engine engine) {
        _engine = engine;
    }
    public void Drive() {
        _engine?.Start();
        Console.WriteLine("Car is driving.");
    }
}
```
---
## ✅ Benefits of Dependency Injection
- **Improved Testability**: Easily mock dependencies for unit testing.
- **Loose Coupling**: Classes depend on abstractions, not concrete implementations.
- **Easier Maintenance**: Changes in one component don’t affect others.
- **Enhanced Modularity**: Promotes separation of concerns and cleaner architecture.

---

## ⚠️ Drawbacks of Dependency Injection
- **Increased Complexity**: DI frameworks or manual wiring can complicate small projects.
- **Runtime Errors**: Misconfigured services can lead to runtime failures.
- **Performance Overhead**: Some DI containers introduce startup or memory overhead.

---

## 🧪 Practical Example: Notification System
### Step 1: Define the Interface
```csharp
public interface INotificationProvider {
    void SendNotification(string message, string recipient);
}
```
### Step 2: Implement Concrete Providers
```csharp
public class EmailProvider : INotificationProvider {
    public void SendNotification(string message, string recipient) {
        Console.WriteLine($"Email sent to {recipient}: {message}");
    }
}
public class SMSProvider : INotificationProvider {
    public void SendNotification(string message, string recipient) {
        Console.WriteLine($"SMS sent to {recipient}: {message}");
    }
}
```
### Step 3: Inject Dependency into the Service
```csharp
public class NotificationService {
    private readonly INotificationProvider _provider;
    public NotificationService(INotificationProvider provider) {
        _provider = provider;
    }
    public void Notify(string message, string recipient) {
        _provider.SendNotification(message, recipient);
    }
}
```
### Step 4: Usage
```csharp
class Program {
    static void Main() {
        INotificationProvider provider = new EmailProvider(); // or new SMSProvider();
        NotificationService service = new NotificationService(provider);
        service.Notify("Hello!", "user@example.com");
    }
}
```
---
## 🧾 Conclusion
**Dependency Injection** in C# is a cornerstone of modern application architecture, especially in ASP.NET Core where built-in DI support is provided. It enables:
- Cleaner code
- Better separation of concerns
- Easier testing and maintenance
Would you like me to show how to implement this using the built-in DI container in ASP.NET Core as well?
## .Net Core
Dependency Injection (DI) in **.NET Core MVC** is a design pattern that helps manage dependencies between objects, making the application more modular, testable, and maintainable.
### How It Works:
1. **Register Services** – In the `Program.cs` file, services are registered in the DI container using `AddSingleton`, `AddScoped`, or `AddTransient`.
2. **Inject Dependencies** – Dependencies are injected into controllers, services, or other components via constructor injection.
3. **Resolve Dependencies** – The framework automatically provides the required dependencies when an instance of a class is created.
#
## Example:
Here’s a simple example of DI in **ASP.NET Core MVC**:
#### Step 1: Define an Interface
```csharp
public interface IGreetingService
{
    string GetGreeting();
}
```
#### Step 2: Implement the Interface
```csharp
public class GreetingService : IGreetingService
{
    public string GetGreeting()
    {
        return "Hello from Dependency Injection!";
    }
}
```
#### Step 3: Register the Service in `Program.cs`
```csharp
var builder = WebApplication.CreateBuilder(args);
builder.Services.AddControllersWithViews();
builder.Services.AddScoped<IGreetingService, GreetingService>(); // Scoped DI
var app = builder.Build();
app.MapControllers();
app.Run();
```
#### Step 4: Inject the Service into a Controller
```csharp
public class HomeController : Controller
{
    private readonly IGreetingService _greetingService;
    public HomeController(IGreetingService greetingService)
    {
        _greetingService = greetingService;
    }
    public IActionResult Index()
    {
        ViewBag.Message = _greetingService.GetGreeting();
        return View();
    }
}
```
### DI Lifetime Options:
- **Singleton** – One instance for the entire application (`AddSingleton`).
- **Scoped** – One instance per request (`AddScoped`).
- **Transient** – A new instance every time it's requested (`AddTransient`).
Would you like a deeper dive into DI lifetimes or advanced scenarios like injecting configurations? 🚀 You can also check out [this guide](https://dotnettutorials.net/lesson/asp-net-core-dependency-injection/) for more details!
## Who Creates the Dependency-Injected Objects
In .NET Core (and now .NET 5/6/7/8), **Dependency Injection (DI)** is built-in and handled by the **.NET Core built-in IoC (Inversion of Control) container**, which is part of the **Microsoft.Extensions.DependencyInjection** namespace.
### 🔧 Who Creates the Dependency-Injected Objects?
The **built-in DI container** in .NET Core is responsible for creating the dependency-injected objects.
This is done by:---
### 🧱 1. **Service Registration**
You register your services in the `IServiceCollection` inside the `Program.cs` (or `Startup.cs` in older versions):
```csharp
builder.Services.AddTransient<IMyService, MyService>();
builder.Services.AddScoped<IUserRepository, UserRepository>();
builder.Services.AddSingleton<ILogger, MyLogger>();
```
> These methods tell the container **how** and **when** to 
CREATE  instances of your services.

---

### 🧠 2. **Service Provider Creation**
After registration, the `ServiceProvider` is built:
```csharp
var app = builder.Build(); // Internally builds a ServiceProvider
```
This `ServiceProvider` is responsible for:
- Resolving dependencies
- Creating object instances based on their lifetime (`Transient`, `Scoped`, `Singleton`)
- Injecting dependencies recursively---
### 🧪 3. **Object Creation (via Constructor Injection)**
When a controller, service, or middleware class is required, the DI container uses **constructor injection** to resolve it:
```csharp
public class HomeController : Controller
{
    private readonly IMyService _service;
    public HomeController(IMyService service)
    {
        _service = service;
    }
}
```
The DI container looks at the constructor parameters, finds the matching service implementations in its registry, **creates instances**, and passes them into the constructor.

---

### 🛠️ Under the Hood
Internally, .NET Core uses **reflection** to analyze constructors and resolve dependencies. If it cannot resolve something (i.e., the service wasn’t registered), it throws an exception at runtime.

---

### 📦 Summary
| Component             | Role                                                 |
| --------------------- | ---------------------------------------------------- |
| `IServiceCollection`  | Registers services and their lifetimes               |
| `ServiceProvider`     | Resolves and creates instances of services           |
| Built-in DI Container | Manages object lifetimes, dependencies, and disposal |---
> Next  a diagram or flowchart of this process.