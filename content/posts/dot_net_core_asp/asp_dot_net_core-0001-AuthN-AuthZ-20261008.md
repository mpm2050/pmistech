---
url: asp_dot_net_core-0001
title: Dot Net ASP.Net Core
chapters:
  - ASP.Net Core
subtitle: Middleware Order
description: In this post We know about **Middleware Order**
categories:
  - ASP.Net Core
tags:
  - Middleware
companies: []
date: 2007-06-04 12:00:00
lastmod: 2007-06-04 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### **The Hidden Bugs in Program.cs**
**1. AuthN before AuthZ**  
- Wrong:
```csharp
app.UseAuthorization();
app.UseAuthentication();
```
- Correct:
```csharp
app.UseAuthentication();
app.UseAuthorization();
```
*Identity first, permissions second.*---
**2. Exception Handler on Top**  
- Wrong:
```csharp
app.UseRouting();
app.UseAuthentication();
app.UseExceptionHandler("/error");
```
- Correct:
```csharp
app.UseExceptionHandler("/error");
app.UseRouting();
app.UseAuthentication();
```
*Catch failures early.*---
**3. CORS before Auth**  
- Wrong:
```csharp
app.UseRouting();
app.UseAuthentication();
app.UseCors("Default");
```
- Correct:
```csharp
app.UseRouting();
app.UseCors("Default");
app.UseAuthentication();
```
*Preflight requests need CORS first.*---
### **Recommended Middleware Order**
1. Exception Handler  
2. HSTS / HTTPS  
3. HTTPS Redirection  
4. Static Files  
5. Routing  
6. CORS  
7. Authentication  
8. Authorization  
9. Map Controllers  ---
**Code Example:**
```csharp
app.UseExceptionHandler("/error");
app.UseHsts();
app.UseHttpsRedirection();
app.UseStaticFiles();
app.UseRouting();
app.UseCors("Default");
app.UseAuthentication();
app.UseAuthorization();
app.MapControllers();
```
*Right order: Better security, less surprises!*
