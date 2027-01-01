---
url: asp_dot_net_core-0007
title: Dot Net ASP.Net Core
chapters:
  - ASP.Net Core
subtitle: Service Lifetimes
description: In this post We know about **Service Lifetimes**
categories:
  - ASP.Net Core
tags:
  - Service
companies: []
date: 2007-06-19 00:00:00
lastmod: 2007-06-19 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
In **.NET Core / .NET (5, 6, 7, 8)**, when you register services for **Dependency Injection (DI)**, you must specify a **lifetime**. This lifetime determines **how and when** the object instance is created and reused.

---

## 🔁 **Service Lifetimes in .NET Core**
### 1. 🧼 **Transient**
- **Creates a new instance every time** it is requested.
- Best for **lightweight, stateless** services.
```csharp
services.AddTransient<IMyService, MyService>();
```
> 📌 Use when the service **does not hold any shared state** and can be safely created many times.

---

### 2. 🔄 **Scoped**
- **One instance per HTTP request** (or per scope).
- Same instance used throughout the **same request**, but **new instance for each new request**.
- Best for services that **work with data per user request**, like **database repositories**.
```csharp
services.AddScoped<IUserService, UserService>();
```
> 📌 Recommended for services interacting with EF Core `DbContext`.

---

### 3. 🛑 **Singleton**
- **Single instance created and shared across the entire application lifetime**.
- Created **once**, and reused for **every** request and every user.
```csharp
services.AddSingleton<ILoggingService, LoggingService>();
```
> 📌 Best for stateless services or services that hold **shared in-memory cache/config/state**.

---

### 🔍 Quick Comparison Table:
| Lifetime  | Instance Created | Shared Across  | Typical Use Case                  |
| --------- | ---------------- | -------------- | --------------------------------- |
| Transient | Every time       | No             | Lightweight stateless services    |
| Scoped    | Per request      | Within request | EF DbContext, user-specific logic |
| Singleton | Once             | Entire app     | Caching, logging, single state    |---
### 💡 Note on Constructor Injection:
All lifetimes can be injected into:
- **Controllers**
- **Services**
- **Middleware**
- **Pages/Components (in Blazor)**
> ⚠️ Be careful injecting **Scoped** services into **Singletons** – this causes a **runtime error**. Use `IServiceProvider` with factory methods if necessary.

---

### ✅ Example in `Program.cs` (Minimal API style)
```csharp
builder.Services.AddTransient<IEmailSender, EmailSender>();
builder.Services.AddScoped<IUserRepository, UserRepository>();
builder.Services.AddSingleton<IConfigManager, ConfigManager>();
```
---
> Next  visual chart or an example of how these lifetimes behave in a real app!
