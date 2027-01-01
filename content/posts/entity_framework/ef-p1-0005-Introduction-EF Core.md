---
url: ef-p1-0005
title: Entity Framework
chapters:
  - Entity Framework
subtitle: Normalization
description: In this post We know about **Normalization**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-07-07 03:00:00
lastmod: 2007-07-07 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
**Entity Framework Core (EF Core)** is a lightweight, cross-platform, open-source **Object-Relational Mapper (ORM)** for .NET Core (and .NET 5/6/7/8+). It allows .NET developers to work with databases using .NET objects, eliminating the need for most data-access code.

---

## ✅ **Key Features of EF Core**
| Feature                  | Description                                                |
| ------------------------ | ---------------------------------------------------------- |
| **Cross-platform**       | Works on Windows, Linux, and macOS                         |
| **LINQ support**         | Query databases using LINQ syntax                          |
| **Migration support**    | Manage database schema changes via code                    |
| **Change Tracking**      | Automatically tracks changes to entities                   |
| **Lazy / Eager Loading** | Efficient data loading techniques                          |
| **Database Providers**   | Works with SQL Server, SQLite, PostgreSQL, MySQL, and more |---
## 📦 **How to Use EF Core in ASP.NET Core**
### 1. **Install EF Core Packages**
```bash
dotnet add package Microsoft.EntityFrameworkCore.SqlServer
dotnet add package Microsoft.EntityFrameworkCore.Tools
```
For other DBs (e.g., PostgreSQL), use the corresponding provider.

---

### 2. **
CREATE  a DbContext**
```csharp
public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) {}
    public DbSet<Customer> Customers { get; set; }
}
```
---
### 3. **Define Your Models**
```csharp
public class Customer
{
    public int Id { get; set; }
    public string Name { get; set; }
}
```
---
### 4. **Register DbContext in `Program.cs`**
```csharp
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));
```
And in `appsettings.json`:
```json
"ConnectionStrings": {
  "DefaultConnection": "Server=.;Database=MyAppDb;Trusted_Connection=True;"
}
```
---
### 5. **
CREATE  and Apply Migrations**
```bash
dotnet ef migrations add InitialCreate
dotnet ef database update
```
---
### 6. **Use It in Controllers / Services**
```csharp
public class CustomersController : ControllerBase
{
    private readonly AppDbContext _context;
    public CustomersController(AppDbContext context)
    {
        _context = context;
    }
    [HttpGet]
    public async Task<IActionResult> Get()
    {
        var customers = await _context.Customers.ToListAsync();
        return Ok(customers);
    }
}
```
---
## ⚙️ **Common EF Core Concepts**
| Concept                   | Description                                   |
| ------------------------- | --------------------------------------------- |
| **Migrations**            | Code-based schema changes for DB versioning   |
| **DbContext**             | Main class for EF Core to interact with DB    |
| **DbSet**                 | Represents a table in the DB                  |
| **LINQ Queries**          | Use LINQ to filter, project, and join data    |
| **Change Tracking**       | Keeps track of changes to entities for saving |
| **Eager vs Lazy Loading** | Controls how related data is loaded           |---
## 🛠️ EF Core Tools (CLI)
| Command                        | Purpose                         |
| ------------------------------ | ------------------------------- |
| `dotnet ef migrations add`     | 
CREATE  new migration            |
| `dotnet ef database update`    | Apply migration to DB           |
| `dotnet ef dbcontext scaffold` | Generate model from existing DB |---
## 🧪 Example LINQ Queries
```csharp
var customer = await _context.Customers.FirstOrDefaultAsync(c => c.Name == "John");
var allCustomers = await _context.Customers.ToListAsync();
var ordered = await _context.Customers.OrderBy(c => c.Name).ToListAsync();
```
---
> Next :
- **Code-first vs Database-first explanation**
- **Performance tuning tips**
- **EF Core with Unit Testing**
- **EF Core in a layered architecture (e.g., Repository Pattern)**
