---
url: asp_dot_net_mvc-p1-0001
title: Dot Net ASP.Net MVC
chapters:
  - ASP.Net MVC
subtitle: Routing in MVC*
description: In this post We know about **Routing in MVC***
categories:
  - ASP.Net MVC
tags:
  - MVC
companies: []
date: 2007-05-24 15:00:00
lastmod: 2007-05-24 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
**Routing in MVC**
Routing in **ASP.NET MVC** is a mechanism that maps incoming **URLs** to specific **controller actions**. It helps define clean and user-friendly URLs without relying on physical file paths.
### **How Routing Works in MVC?**
When a request is made, MVC checks the **Route Table** to determine which **controller** and **action** should handle the request.
### **Types of Routing in MVC**
1. **Convention-Based Routing** (Defined in `RouteConfig.cs`)
2. **Attribute-Based Routing** (Defined using `[Route]` attributes in controllers)---
### **1. Convention-Based Routing (Default Routing)**
This is the traditional way of defining routes in MVC. You configure routes in the `RouteConfig.cs` file inside the `App_Start` folder.
#### **Example: Default Route**
```csharp
public class RouteConfig
{
    public static void RegisterRoutes(RouteCollection routes)
    {
        routes.IgnoreRoute("{resource}.axd/{*pathInfo}");
        routes.MapRoute(
            name: "Default",
            url: "{controller}/{action}/{id}",
            defaults: new { controller = "Home", action = "Index", id = UrlParameter.Optional }
        );
    }
}
```
- `{controller}` → Specifies the controller name.
- `{action}` → Specifies the action method.
- `{id}` → Optional parameter for passing values.
#### **Example URL Mappings**
| URL                  | Controller          | Action      | ID  |
| -------------------- | ------------------- | ----------- | --- |
| `/Home/Index`        | `HomeController`    | `Index()`   | -   |
| `/Product/Details/5` | `ProductController` | `Details()` | `5` |---
### **2. Attribute-Based Routing**
Introduced in **ASP.NET MVC 5**, this allows defining routes directly in the controller using attributes.
#### **Example: Using `[Route]` Attribute**
```csharp
public class ProductController : Controller
{
    [Route("products/all")]
    public ActionResult List()
    {
        return View();
    }
    [Route("products/details/{id}")]
    public ActionResult Details(int id)
    {
        return View();
    }
}
```
- `products/all` → Calls `List()` method.
- `products/details/5` → Calls `Details(5)` method.

---

### **Which Routing Should You Use?**
- **Use Convention-Based Routing** for **global route definitions**.
- **Use Attribute-Based Routing** for **specific controller actions**.
## Routing collection
In **ASP.NET MVC**, the **RouteCollection** is used to store and manage all the defined routes in an application. It plays a crucial role in **URL routing**, ensuring that incoming requests are mapped to the correct **controller actions**.
### **Uses of RouteCollection in MVC**
1. **Stores Routes** – It holds all the routes defined in the application.
2. **Maps URLs to Controllers** – Helps direct incoming requests to the appropriate controller and action method.
3. **Supports Custom Routing** – Allows developers to define custom routes for better URL structure.
4. **Ignores Unnecessary Routes** – Can be used to ignore specific patterns (e.g., static files).
5. **Enhances SEO & User-Friendly URLs** – Helps 
CREATE  clean and readable URLs.
### **Example: Registering Routes in RouteCollection**
```csharp
public class RouteConfig
{
    public static void RegisterRoutes(RouteCollection routes)
    {
        routes.IgnoreRoute("{resource}.axd/{*pathInfo}");
        routes.MapRoute(
            name: "Default",
            url: "{controller}/{action}/{id}",
            defaults: new { controller = "Home", action = "Index", id = UrlParameter.Optional }
        );
    }
}
```
- The `RouteCollection` stores the **default route** `{controller}/{action}/{id}`.
- The `IgnoreRoute` method prevents unnecessary requests from being processed.
