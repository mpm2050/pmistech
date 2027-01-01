---
url: ef-p1-0006
title: Entity Framework
chapters:
  - Entity Framework
subtitle: Stored Procedure
description: In this post We know about **Stored Procedure**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-07-10 18:00:00
lastmod: 2007-07-10 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
To use a **Stored Procedure** with **Entity Framework (EF)** (especially EF Core), you have a few options depending on your EF version and needs. Here's how to do it in **Entity Framework Core** (EF Core 5, 6, or later):---
### ✅ 1. **Simple Stored Procedure Call (No Result or Scalar Result)**
You can use `Database.ExecuteSqlRaw` or `Database.ExecuteSqlInterpolated` for executing SPs that do **not return results**:
```csharp
await context.Database.ExecuteSqlRawAsync("EXEC dbo.MyStoredProcedure @p0", paramValue);
```
With named parameters:
```csharp
await context.Database.ExecuteSqlInterpolatedAsync($"EXEC dbo.MyStoredProcedure @Id = {id}");
```
---
### ✅ 2. **Stored Procedure That Returns a Result Set**
If the stored procedure returns rows (like a `SELECT`), map them to a class (entity or DTO).
#### a. **Define a Model or DTO**
```csharp
public class EmployeeDto
{
    public int Id { get; set; }
    public string Name { get; set; }
}
```
#### b. **Call SP with `FromSqlRaw`**
```csharp
var result = await context.EmployeeDtos
    .FromSqlRaw("EXEC dbo.GetEmployees @DepartmentId = {0}", deptId)
    .ToListAsync();
```
> ⚠️ The class (`EmployeeDto` here) must be part of the DbContext using `DbSet<T>`.
```csharp
public DbSet<EmployeeDto> EmployeeDtos { get; set; }
```
If it's **not an entity/table**, mark it as **`[Keyless]`**:
```csharp
[Keyless]
public class EmployeeDto
{
    public int Id { get; set; }
    public string Name { get; set; }
}
```
---
### ✅ 3. **Stored Procedure with Output Parameters**
EF Core does **not** directly support output parameters, but you can work around it:
```csharp
var outputParam = new SqlParameter
{
    ParameterName = "@OutputParam",
    SqlDbType = SqlDbType.Int,
    Direction = ParameterDirection.Output
};
await context.Database.ExecuteSqlRawAsync("EXEC dbo.MySP @Input = {0}, @OutputParam = @OutputParam OUT", inputParam, outputParam);
var result = (int)outputParam.Value;
```
---
### ✅ 4. **Mapping to Existing Entities**
If the SP returns data that matches your existing entity (`Employee`, etc.), you can use that directly:
```csharp
var employees = await context.Employees
    .FromSqlRaw("EXEC GetEmployeesByDept @DeptId = {0}", deptId)
    .ToListAsync();
```
---
### 🛠️ Configure Model if Needed
If using DTOs, ensure `OnModelCreating` is aware:
```csharp
modelBuilder.Entity<EmployeeDto>().HasNoKey();
```
---
### 🧪 Example Stored Procedure

```sql
CREATE  PROCEDURE GetEmployeesByDept
    @DeptId INT
AS
BEGIN
    SELECT Id, Name FROM Employees WHERE DepartmentId = @DeptId
END
```
---
### ✅ Summary Table
| Scenario                        | Method                                 |
| ------------------------------- | -------------------------------------- |
| No result (e.g., insert/update) | `ExecuteSqlRaw`                        |
| Returns rows (SELECT)           | `FromSqlRaw`                           |
| Output parameters               | `SqlParameter` with `Direction.Output` |
| Non-entity class                | Use `[Keyless]` and `DbSet<T>`         |---
> Next your EF version or  to use **EF6 (not Core)** — the steps differ slightly.
Using Entity Framework (EF) to work with stored procedures involves several approaches depending on whether you are utilizing EF Core or the older EF 6, and it’s essential to understand that while EF primarily promotes a code-first or model-first paradigm for querying and persisting data using LINQ, it nonetheless provides mechanisms to execute raw SQL queries or stored procedures directly, thereby giving you the flexibility to integrate legacy SQL logic or performance-optimized routines into your EF-based applications.
In the context of **EF Core**, which is commonly used in modern ASP.NET Core applications, you can execute a stored procedure by using the `FromSqlRaw` or `ExecuteSqlRaw` methods; for instance, if your stored procedure returns a result set (e.g., a list of customers), you would typically 
CREATE  a corresponding class (either an entity class or a simple DTO if the result is not tracked) and then call something like `context.Customers.FromSqlRaw("EXEC dbo.GetCustomers @City = {0}", city).ToList();`—where `city` is a parameter that is passed into the stored procedure, and this allows EF Core to map the returned columns to the properties of the `Customer` entity or DTO.
However, if your stored procedure performs an action (such as insert, update, or delete) and doesn’t return data—or if it returns scalar output or return values—you would use `ExecuteSqlRaw` or `ExecuteSqlInterpolated`; for example, `context.Database.ExecuteSqlRaw("EXEC dbo.UpdateCustomerStatus @CustomerId = {0}, @Status = {1}", customerId, status);` which will execute the procedure on the database without expecting a result set, though you can still fetch output parameters manually using ADO.NET-style `DbCommand` execution, which EF Core supports under the hood when more complex output handling is needed.
In **EF 6**, the integration is even more direct in some ways, especially when using the EDMX-based model, because stored procedures can be mapped directly to function imports in the designer; you can right-click the model, choose to "Update Model from Database," and select stored procedures to be added, then EF will generate method stubs like `context.GetCustomers(city)` which wrap the stored procedure logic, including parameters and return types; however, in code-first EF 6, you typically use `context.Database.SqlQuery<T>()` to execute a stored procedure and map the result to a specific type.
Do keep in mind that EF, particularly EF Core, does not natively support all features of stored procedure mapping (like complex output parameter mapping or multiple result sets) as richly as ADO.NET, so for some advanced scenarios, you may still need to drop down to `DbCommand`, open a raw database connection from `context.Database.GetDbConnection()`, and work manually with parameters and readers; this may seem verbose, but it provides full control and allows EF to coexist with legacy database logic, which is often crucial in enterprise systems where stored procedures encapsulate critical business rules or performance-optimized SQL paths.
