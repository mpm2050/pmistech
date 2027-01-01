---
url: ef-p1-0002
title: Entity Framework
chapters:
  - Entity Framework
subtitle: 0002 Normalization
description: In this post We know about **0002 Normalization**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-06-26 06:00:00
lastmod: 2007-06-26 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
The **difference between Entity Framework (EF)** and **Entity Framework Core (EF Core)** is significant—both conceptually and technically. While they share similar goals (i.e., simplifying data access in .NET applications using ORM), they are **different frameworks** with different architectures and capabilities.

---

### 🔑 **High-Level Differences**
| Feature                      | EF 6 (Entity Framework)       | EF Core                                                             |
| ---------------------------- | ----------------------------- | ------------------------------------------------------------------- |
| **Framework**                | Full .NET Framework           | .NET Core, .NET 5+                                                  |
| **Cross-platform**           | ❌ Windows-only                | ✅ Cross-platform (.NET Core, Linux, macOS, Windows)                 |
| **Modular**                  | ❌ Monolithic                  | ✅ Fully modular via NuGet packages                                  |
| **Performance**              | Slower                        | Faster, lightweight, better startup and query perf                  |
| **LINQ Support**             | Mature                        | Evolving, now very mature                                           |
| **Change Tracking**          | Good                          | Improved with better performance                                    |
| **Database Providers**       | Mainly SQL Server             | Many: SQL Server, PostgreSQL, SQLite, MySQL, Cosmos DB, etc.        |
| **Migration Support**        | Yes (via `Enable-Migrations`) | Yes (via `dotnet ef migrations`)                                    |
| **Stored Procedure Mapping** | Rich (model-first)            | Limited (improving in EF Core 7/8)                                  |
| **Lazy Loading**             | Built-in                      | Requires separate package (`Microsoft.EntityFrameworkCore.Proxies`) |
| **Multiple Result Sets**     | Supported                     | Limited support                                                     |
| **Interceptors / Logging**   | Limited                       | Much better diagnostics and interception                            |
| **Design-time tooling**      | EDMX Visual Designer          | No designer; code-first only                                        |---
### 📌 **EF 6: Legacy, Mature ORM**
- Designed for **.NET Framework** (Windows).
- Supports **Database-First**, **Model-First**, and **Code-First** approaches.
- Supports EDMX (.edmx) designer for visual modeling.
- Better support for stored procedures and complex types out-of-the-box.
- **Not cross-platform**; tied to Windows and .NET Framework.

---

### ⚡ **EF Core: Rewritten, Cross-platform**
- Entirely rewritten from scratch.
- Runs on **.NET Core and .NET 5/6/7/8+** — fully cross-platform.
- Only supports **Code-First**.
- More control over **performance**, **memory**, **unit testing**, and **DI (dependency injection)**.
- Missing features in early versions, but **EF Core 6/7/8** are now feature-rich and recommended for modern development.

---

### ✅ **When to Use What?**
- Use **EF Core** for:
  
  - New projects on .NET Core or .NET 6/7/8+
  
  - Cross-platform applications
  
  - Better performance and lightweight apps
- Use **EF 6** for:
  
  - Legacy .NET Framework apps
  
  - Apps already using EDMX and heavy stored procedure mapping
  
  - If migrating to .NET Core isn’t feasible immediately
---
### 🧠 Summary
> **EF Core is the future.** It is modern, actively developed, and supports the latest .NET versions. EF 6 is mature but no longer evolving—use it only for legacy systems.
> Next if you'd like a migration path from EF6 to EF Core.
