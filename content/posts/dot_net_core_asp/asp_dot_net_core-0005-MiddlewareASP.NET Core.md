---
url: asp_dot_net_core-0005
title: Dot Net ASP.Net Core
chapters:
  - ASP.Net Core
subtitle: Middleware
description: In this post We know about **Middleware**
categories:
  - ASP.Net Core
tags:
  - ASP.Net Core
companies: []
date: 2007-06-11 18:00:00
lastmod: 2007-06-11 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
In **ASP.NET Core**, **middleware** is a fundamental concept used to handle HTTP requests and responses in a **pipeline-based architecture**.

---

## 🚪 What is Middleware?
**Middleware** is software that is **executed in the request pipeline** and is responsible for processing incoming requests and outgoing responses.
Each middleware:
- Can **perform work** before and after the next component.
- Can **short-circuit** the pipeline.
- Is **chained together** in the order you configure it.

---

## 📦 Examples of Middleware
| Middleware              | Responsibility                                      |
| ----------------------- | --------------------------------------------------- |
| `UseRouting()`          | Matches request URL to route endpoints              |
| `UseAuthentication()`   | Authenticates the user                              |
| `UseAuthorization()`    | Checks if the user has permission                   |
| `UseStaticFiles()`      | Serves static files like CSS, JS, images            |
| `UseExceptionHandler()` | Handles unhandled exceptions                        |
| `UseCors()`             | Configures Cross-Origin Resource Sharing            |
| Custom Middleware       | Your own logic (e.g., logging, timing, header mods) |---
## 🔁 Middleware Pipeline Flow
Request → `UseMiddleware1` → `UseMiddleware2` → `...` → `UseEndpoints` → Response---
## 🛠️ How to Configure Middleware
Middleware is configured in `Program.cs` (in .NET 6+ and .NET 7/8) or `Startup.cs` (in .NET Core 3.1 and below).
```csharp
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
// Middleware pipeline
app.UseExceptionHandler("/error");
app.UseStaticFiles();
app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();
app.MapControllers();
app.Run();
```
> 📝 The **order matters** — e.g., `UseRouting()` must come before `UseEndpoints()`.

---

## ✏️ Creating Custom Middleware
You can 
CREATE  your own middleware using a class:
```csharp
public class MyCustomMiddleware
{
    private readonly RequestDelegate _next;
    public MyCustomMiddleware(RequestDelegate next)
    {
        _next = next;
    }
    public async Task Invoke(HttpContext context)
    {
        // Before next middleware
        Console.WriteLine("Handling request");
        await _next(context); // Call next middleware
        // After next middleware
        Console.WriteLine("Handling response");
    }
}
```
Register it:
```csharp
app.UseMiddleware<MyCustomMiddleware>();
```
---
## 🧠 Summary
| Concept           | Description                                         |
| ----------------- | --------------------------------------------------- |
| Middleware        | Component that handles request/response in pipeline |
| Order matters     | Sequence affects behavior                           |
| Custom middleware | Enables reusable cross-cutting logic                |
| Built-in support  | For routing, auth, static files, exceptions, etc.   |---
> Next  a **diagram**, **real-world use cases**, or help with **creating reusable middleware components**.
