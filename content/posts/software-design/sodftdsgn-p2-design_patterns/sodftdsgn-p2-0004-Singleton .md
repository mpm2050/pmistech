---
url: sodftdsgn-p2-0004
title: Design Patterns
chapters:
  - Design Patterns
subtitle: 0004 Singleton
description: In this post We know about **0004 Singleton**
categories:
  - Design Patterns
tags:
  - tag1
companies: []
date: 2014-10-11 15:00:00
lastmod: 2014-10-11 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Excellent question — knowing **when to use a Singleton** in .NET (especially in ASP.NET Core) is key to managing memory and performance properly.

---

## 🧠 **What Is a Singleton in .NET Core DI?**
A **Singleton** service is **created once** and **shared across the entire application lifetime**. In ASP.NET Core, you register it like this:
```csharp
services.AddSingleton<IMyService, MyService>();
```
---
## ✅ **When to Use a Singleton**
Here are scenarios where a Singleton is the **best choice**:---
### 🔹 1. **Stateless, Thread-Safe Services**
If your service doesn't store any per-user state and is thread-safe, you can safely use Singleton.
**Example:**
```csharp
public class GuidService : IGuidService
{
    public string GetId() => Guid.NewGuid().ToString();
}
```
> Used for things like helper utilities, formatters, serializers, etc.

---

### 🔹 2. **Configuration or Settings Access**
Services that access configuration data or environment settings are good candidates.
**Example:**
```csharp
services.AddSingleton<IAppSettings>(
new AppSettings(Configuration));
```
> Configuration is generally read-only and doesn’t change during runtime.

---

### 🔹 3. **Caching Services (In-Memory Cache)**
You want to keep the cache **shared** and **alive** for all users and requests.
**Example:**
```csharp
services.AddSingleton<IMemoryCache, MemoryCache>();
```
---
### 🔹 4. **Logging Services**
The default logging providers like `ILogger<T>` are registered as Singleton — since they don’t maintain user-specific data.
```csharp
services.AddLogging();
```
---
### 🔹 5. **HttpClientFactory**
If you're creating **long-lived HTTP clients**, the recommended approach is:
```csharp
services.AddHttpClient(); // Singleton pattern under the hood
```
> Avoid using `new HttpClient()` directly — it causes **socket exhaustion**.

---

### 🔹 6. **Shared Resource Managers**
E.g., Connection pools, static context handlers, or job schedulers (like Quartz).

---

## ❌ **When Not to Use Singleton**
| ❌ Don't use Singleton when...                        | Reason                                       |
| ---------------------------------------------------- | -------------------------------------------- |
| The service stores **per-request or user data**      | Causes data leakage and concurrency issues   |
| The service uses **non-thread-safe dependencies**    | Can lead to race conditions                  |
| You need **scoped services (like DbContext)** inside | Won’t work properly, leads to runtime errors |---
## 🔁 Lifetime Summary
| Lifetime  | Scope                  | Example Use Case               |
| --------- | ---------------------- | ------------------------------ |
| Singleton | App lifetime           | Config, Logger, Caching, Utils |
| Scoped    | Per HTTP request       | DbContext, Business Logic      |
| Transient | New each time injected | Lightweight stateless services |---
Would you like:
- A **code sample** comparing all three lifetimes?
- Or how to resolve **DbContext in Singleton** safely using `IServiceScopeFactory`?
