---
url: ef-p1-0001
title: Entity Framework
chapters:
  - Entity Framework
subtitle: 0001 Connection Pooling
description: In this post We know about **0001 Connection Pooling**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-06-22 15:00:00
lastmod: 2007-06-22 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
In **.NET (ADO.NET)** or **Entity Framework Core**, **connection pooling** is a built-in feature that enhances performance by reusing existing connections to a database rather than creating a new one each time.
### ✅ **Requirements & Standard Settings for Connection Pooling**
Below are **typical and configurable parameters** you can use in your connection string to control pooling behavior:---
### 🔧 **Key Connection Pooling Parameters**
| Parameter                | Description                                                                                                 |
| ------------------------ | ----------------------------------------------------------------------------------------------------------- |
| `Pooling=true`           | Enables connection pooling (default is `true`).                                                             |
| `Min Pool Size=0`        | Minimum number of connections in the pool (default is `0`).                                                 |
| `Max Pool Size=100`      | Maximum number of connections allowed in the pool (default is `100`).                                       |
| `Connection Timeout=15`  | Time in seconds to wait for a connection to open (default is `15`).                                         |
| `Load Balance Timeout=0` | Time (in seconds) a connection lives in the pool before being destroyed (default is `0`, meaning infinite). |
| `Connection Lifetime=0`  | Time (in seconds); if a connection is older than this, it will not be pooled again.                         |---
### 💡 **Example Connection String with Pooling Settings**
```plaintext
Server=myServer;Database=myDB;User Id=myUser;Password=myPass;
Pooling=true;Min Pool Size=5;Max Pool Size=50;
Connection Timeout=30;
```
---
### ⚙️ **Typical Best Practices**
| Scenario                    | Recommended Settings                                                    |
| --------------------------- | ----------------------------------------------------------------------- |
| High-traffic web apps       | `Min Pool Size=10`, `Max Pool Size=100+`, depending on DB load capacity |
| Short-lived API calls       | Use connection pooling (default) with `Connection Timeout=15–30`        |
| Idle apps (background jobs) | Use lower `Min Pool Size` (like 0–5) to conserve DB connections         |
| Managing memory leaks       | Set `Connection Lifetime=300` (5 min) to recycle old connections        |---
### 🚨 Common Mistakes to Avoid
- Not closing connections (they won’t return to pool).
- Having `Max Pool Size` too low: leads to `"Timeout expired. The timeout period elapsed..."` error.
- Opening too many simultaneous connections in parallel under heavy load without tuning.

---

Would you like to see how to configure this in **EF Core DbContext** or **ADO.NET SqlConnection**?
