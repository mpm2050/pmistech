---
url: api-p1-0001
title: API
chapters:
  - API
subtitle: CORS (Cross-Origin Resource Sharing)
description: In this post We know about **CORS (Cross-Origin Resource Sharing)**
categories:
  - API
tags:
  - CORS
companies: []
date: 2006-10-15 12:00:00
lastmod: 2006-10-15 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🌐 What is CORS (Cross-Origin Resource Sharing)?
**CORS** stands for **Cross-Origin Resource Sharing** — a security feature implemented by **browsers** to **control** which domains (origins) are allowed to **access resources (APIs, fonts, AJAX requests, etc.)** from another domain.

---

## 🧠 **The Problem It Solves**
By default, **browsers block requests** made from one origin to another for security (Same-Origin Policy).
## Same-Origin Policy
> 🔒 For example:  
> If your frontend is running on `http://localhost:4200` (Angular)  
> and your API is at `https://api.myserver.com`,  
> your browser **blocks** the request **unless CORS is enabled**.

---

## ✅ **How CORS Works**
When a cross-origin request is made (e.g., `fetch`, `XMLHttpRequest`, `axios`), the browser:
1. Sends a **preflight request** (`OPTIONS`) to the server.
2. The server must respond with CORS headers like:
   
   - `Access-Control-Allow-Origin`   
   - `Access-Control-Allow-Methods`   
   - `Access-Control-Allow-Headers`
If those headers are present and valid, the browser allows the real request.

---

## 🔧 **Enable CORS in ASP.NET Core**
### ✅ 1. Add CORS in `Program.cs` or `Startup.cs`:
```csharp
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFrontend",
        builder => builder.WithOrigins("http://localhost:4200")
                          .AllowAnyHeader()
                          .AllowAnyMethod());
});
```
### ✅ 2. Use the Policy:
```csharp
app.UseCors("AllowFrontend");
```
> ✅ You can also allow multiple origins or wildcard (`*`) — but be careful with it in production.

---

## 🔐 **Common CORS Headers**
| Header                             | Purpose                                        |
| ---------------------------------- | ---------------------------------------------- |
| `Access-Control-Allow-Origin`      | Specifies allowed origin (e.g., `*` or domain) |
| `Access-Control-Allow-Methods`     | Allowed HTTP methods (GET, POST, etc.)         |
| `Access-Control-Allow-Headers`     | Allowed custom headers in request              |
| `Access-Control-Allow-Credentials` | Allow cookies/auth headers (must not use `*`)  |---
## 🛡️ **Best Practices**
- Allow only specific trusted origins.
- Avoid `AllowAnyOrigin()` in production, especially with `AllowCredentials()`.
- Log CORS errors during development (`OPTIONS` failures).

---

## ❌ Without CORS
Frontend request:
```javascript
fetch('https://api.myserver.com/data')
```
Result:
```
Access to fetch at 'https://api.myserver.com/data' 
from origin 'http://localhost:4200' has been blocked 
by CORS policy
```
---
Would you like:
- CORS setup for multiple environments?
- CORS with authentication tokens (cookies or JWT)?
- Or how to troubleshoot common CORS errors in browsers?
