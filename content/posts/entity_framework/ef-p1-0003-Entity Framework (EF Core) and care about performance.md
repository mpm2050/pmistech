---
url: ef-p1-0003
title: Entity Framework
chapters:
  - Entity Framework
subtitle: 0004 AsNoTracking()
description: performance-optimized EF repository pattern
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-06-29 21:00:00
lastmod: 2007-06-29 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

If you're using **Entity Framework (EF Core)** and care about performance (you should!), there are many techniques to **optimize query speed**, **reduce memory usage**, and **avoid pitfalls**.

---

## 🚀 **Top Ways to Improve Performance in Entity Framework Core**

---

### ✅ 1. **Use `AsNoTracking()` for Read-Only Queries**
EF tracks every object by default — adds memory and CPU overhead.

```csharp
var products = dbContext.Products
                        .AsNoTracking()
                        .Where(p => p.IsActive)
                        .ToList();
```
> 🔥 Use it for read-only operations like listing data, dashboards, APIs.

---

### ✅ 2. **Use `Select()` to Fetch Only Required Columns**
Don't fetch entire entities if you only need a few fields.
```csharp
var productNames = dbContext.Products
                            .Select(p => new { p.Id, p.Name })
                            .ToList();
```
> 🎯 Smaller payload = better performance.

---

### ✅ 3. **Avoid N+1 Problem with `Include()` or Projection**
If you loop over items and each one causes a DB hit — you have an **N+1** problem.
**Bad:**
```csharp
foreach (var order in db.Orders)
{
    var customer = order.Customer; // N queries
}
```
**Good:**
```csharp
var orders = db.Orders.Include(o => o.Customer).ToList();
```
OR
```csharp
var data = db.Orders
    .Select(o => new {
        o.Id,
        CustomerName = o.Customer.Name
    }).ToList();
```
---
### ✅ 4. **Use `FirstOrDefault()` or `Any()` for Existence Checks**
```csharp
// Better
if (db.Users.Any(u => u.Email == email)) { ... }
// Avoid loading full data
var user = db.Users.FirstOrDefault(u => u.Id == 5);
```
---
### ✅ 5. **Use Compiled Queries for Repeated Logic**
```csharp
var compiledQuery = EF.CompileQuery(
    (MyDbContext ctx, int id) => ctx.Users.Where(x => x.Id == id)
);
var user = compiledQuery(dbContext, 5);
```
> 🧠 Reduces the query compilation overhead.

---

### ✅ 6. **Use `BulkInsert`, `BulkUpdate` for Large Data Sets**
EF is slow for large inserts or updates.
Use tools like:
- [`EFCore.BulkExtensions`](https://github.com/borisdj/EFCore.BulkExtensions)
- `Z.EntityFramework.Extensions`
```csharp
dbContext.BulkInsert(largeList);
```
---
### ✅ 7. **Index Your Database Tables**
- Add indexes to frequently filtered or joined columns.
- EF migrations allow you to define indexes:
```csharp
[Index(nameof(Email), IsUnique = true)]
public class User
{
    public int Id { get; set; }
    public string Email { get; set; }
}
```
---
### ✅ 8. **Use `DbContext` Properly**
- **Scoped** lifetime is best (per request)
- Don’t keep it long-lived (like Singleton)
```csharp
services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(connectionString));
```
---
### ✅ 9. **Disable Lazy Loading (if not needed)**
```csharp
options.UseLazyLoadingProxies(); // remove this if not needed
```
Use explicit loading or `Include()` instead.

---

### ✅ 10. **Use Raw SQL When Needed**
For complex joins, stored procedures, or performance-critical queries:
```csharp
var result = dbContext.Users
    .FromSqlRaw("SELECT * FROM Users WHERE IsActive = 1")
    .ToList();
```
---
## 📊 Summary Table
| Optimization                | Benefit                  |
| --------------------------- | ------------------------ |
| `AsNoTracking()`            | Faster read queries      |
| Projection with `Select()`  | Smaller memory usage     |
| `Include()` to avoid N+1    | Fewer DB round-trips     |
| Compiled Queries            | Lower CPU usage          |
| Bulk Extensions             | Faster inserts/updates   |
| Indexes                     | Faster WHERE and JOINs   |
| Scoped DbContext            | Avoid memory leaks       |
| Raw SQL / Stored Procedures | Precise, optimized logic |---
Would you like:
- A **performance-optimized EF repository pattern**?
- A demo of **EF + Dapper hybrid** for reads?
- Or a **checklist script** to audit EF usage in your app?
