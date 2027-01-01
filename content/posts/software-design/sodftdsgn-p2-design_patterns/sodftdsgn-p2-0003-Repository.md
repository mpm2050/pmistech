---
url: sodftdsgn-p2-0003
title: Design Patterns
chapters:
  - Design Patterns
subtitle: 0003 Repopsitory
description: In this post We know about **0003 Repopsitory**
categories:
  - Design Patterns
tags:
  - Repopsitory
companies: []
date: 2014-10-08 00:00:00
lastmod: 2014-10-08 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


![asp.netcore-respository-pattern](/img/dot_net_asp/asp.netcore-respository-pattern.png)


The **Repository Pattern** is used to separate data access logic from business logic. Instead of directly using `DbContext` in controllers or services, you access data through repositories.

## Project Structure

```markdown
MyProject
│
├── Models
│ └── Employee.cs
│
├── Data
│ └── AppDbContext.cs
│
├── Repositories
│ ├── IEmployeeRepository.cs
│ └── EmployeeRepository.cs
│
├── Services
│ └── EmployeeService.cs
│
└── Controllers
  └── EmployeeController.cs
```

## 1. Entity

C#

```c#
public class Employee
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
}
```

## 2. DbContext

C#
```c#

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options): base(options)
    {

    }
    public DbSet<Employee> Employees { get; set; }

}
```

## 3. Repository Interface

C#
```c#

public interface IEmployeeRepository
{
    Task<IEnumerable<Employee>> GetAllAsync();
    Task<Employee?> GetByIdAsync(int id);
    Task AddAsync(Employee employee);
    Task UpdateAsync(Employee employee);
    Task DeleteAsync(int id);
}
```

## 4. Repository Implementation

```c#
public class EmployeeRepository : IEmployeeRepository
{
    private readonly AppDbContext _context;
    public EmployeeRepository(AppDbContext context)
    {
    _context = context;
    }
    public async Task<IEnumerable<Employee>> GetAllAsync()
    {
    return await _context.Employees.ToListAsync();
    }
    public async Task<Employee?> GetByIdAsync(int id)
    {
    return await _context.Employees.FindAsync(id);
    }
    public async Task AddAsync(Employee employee)
    {
    await _context.Employees.AddAsync(employee);
    await _context.SaveChangesAsync();

    }

public async Task UpdateAsync(Employee employee)

{

_context.Employees.Update(employee);

await _context.SaveChangesAsync();

}

public async Task DeleteAsync(int id)

{

var employee = await _context.Employees.FindAsync(id);

if (employee != null)

{

_context.Employees.Remove(employee);

await _context.SaveChangesAsync();

}

}

}
```

## 5. Register Dependency Injection

C#

builder.Services.AddScoped<IEmployeeRepository, EmployeeRepository>();

## 6. Use in Controller


```c#

[ApiController]

[Route("api/[controller]")]

public class EmployeeController : ControllerBase

{

private readonly IEmployeeRepository _repository;

public EmployeeController(IEmployeeRepository repository)

{

_repository = repository;

}

[HttpGet]

public async Task<IActionResult> GetAll()

{

var employees = await _repository.GetAllAsync();

return Ok(employees);

}

[HttpGet("{id}")]

public async Task<IActionResult> Get(int id)

{

var employee = await _repository.GetByIdAsync(id);

if (employee == null)

return NotFound();

return Ok(employee);

}

[HttpPost]

public async Task<IActionResult> Create(Employee employee)

{

await _repository.AddAsync(employee);

return Ok(employee);

}

}
```

## Generic Repository (Reusable)

Instead of creating a repository for every entity, create a generic repository.

### Interface

```C#

public interface IRepository<T> where T : class

{

Task<List<T>> GetAllAsync();

Task<T?> GetByIdAsync(object id);

Task AddAsync(T entity);

Task UpdateAsync(T entity);

Task DeleteAsync(T entity);

}
```
### Implementation

```C#

public class Repository<T> : IRepository<T> where T : class

{

protected readonly AppDbContext _context;

protected readonly DbSet<T> _dbSet;

public Repository(AppDbContext context)

{

_context = context;

_dbSet = context.Set<T>();

}

public async Task<List<T>> GetAllAsync()

{

return await _dbSet.ToListAsync();

}

public async Task<T?> GetByIdAsync(object id)

{

return await _dbSet.FindAsync(id);

}

public async Task AddAsync(T entity)

{

await _dbSet.AddAsync(entity);

await _context.SaveChangesAsync();

}

public async Task UpdateAsync(T entity)

{

_dbSet.Update(entity);

await _context.SaveChangesAsync();

}

public async Task DeleteAsync(T entity)

{

_dbSet.Remove(entity);

await _context.SaveChangesAsync();

}

}
```
### Modern ASP.NET Core Note

With **EF Core**, `DbContext` already acts as a **Repository + Unit of Work**. For many applications, injecting `AppDbContext` directly into services is simpler and recommended. Use a custom repository when:

- You have complex queries reused in multiple places.
- You want to isolate EF Core from business logic.
- You need easier unit testing/mocking.
- You may switch data sources in the future.

For most ASP.NET Core CRUD applications, I recommend:

Plain Text

Controller
↓
Service Layer
↓
DbContext (EF Core)

instead of adding an extra repository layer unless it provides real value.


# Repository Pattern in Layered Architecture

The **Repository Pattern** is a software design pattern that separates data access logic from business logic.

It acts as an intermediary between the application's business logic and the data storage layer (database, API, files, etc.).

Instead of allowing business logic to communicate directly with the database, it communicates through a repository.

## 1. Why use the Repository Pattern?

Consider an application that retrieves users from a database.

Without the Repository Pattern:

```text
Controller
    |
    v
Business Logic
    |
    v
Database
```

The business logic directly handles database queries.

This creates problems:
- Business logic becomes tightly coupled to the database.
- Changing the database becomes difficult.
- Testing business logic requires database access.
- Database queries may be duplicated across the application.

With the Repository Pattern:

```goat
Controller -> Service Layer -> Repository Interface -> Repository Implementation -> Database
```

The service layer doesn't need to know how data is retrieved or stored.

## 2. How it fits into Layered Architecture

A typical layered architecture contains four layers:

```goat
+---------------------------+
|     Presentation Layer    |
|       (Controller)        |
+---------------------------+
              |
              v
+---------------------------+
|      Business Layer       |
|        (Services)         |
+---------------------------+
              |
              v
+---------------------------+
|      Repository Layer     |
|    (Data Access Logic)    |
+---------------------------+
              |
              v
+---------------------------+
|       Data Layer          |
|   (Database / Storage)    |
+---------------------------+
```

### Layer responsibilities

| Layer | Responsibility |
|---|---|
| Presentation | Handles HTTP requests and responses |
| Business | Implements business rules and workflows |
| Repository | Provides data access abstractions |
| Data | Stores and manages persistent data |

The Repository Pattern primarily belongs to the data access boundary.

## 3. Practical Example (C#)

Let's implement a simple user management application.

### Step 1: Create an Entity

```csharp
public class User
{
    public int Id { get; set; }
    public string Name { get; set; }
    public string Email { get; set; }
}
```

### Step 2: Create Repository Interface

```csharp
public interface IUserRepository
{
    User GetById(int id);
    IEnumerable<User> GetAll();
    void Add(User user);
    void Update(User user);
    void Delete(int id);
}
```

This interface defines what data operations are available without specifying how they work.

### Step 3: Implement Repository

```csharp
public class UserRepository : IUserRepository
{
    private readonly AppDbContext _context;

    public UserRepository(AppDbContext context)
    {
        _context = context;
    }

    public User GetById(int id)
    {
        return _context.Users.Find(id);
    }

    public IEnumerable<User> GetAll()
    {
        return _context.Users.ToList();
    }

    public void Add(User user)
    {
        _context.Users.Add(user);
        _context.SaveChanges();
    }

    public void Update(User user)
    {
        _context.Users.Update(user);
        _context.SaveChanges();
    }

    public void Delete(int id)
    {
        var user = GetById(id);

        if (user != null)
        {
            _context.Users.Remove(user);
            _context.SaveChanges();
        }
    }
}
```

The repository implementation handles database operations.

### Step 4: Create Service Layer

```csharp
public class UserService
{
    private readonly IUserRepository _repository;

    public UserService(IUserRepository repository)
    {
        _repository = repository;
    }

    public User GetUser(int id)
    {
        return _repository.GetById(id);
    }

    public IEnumerable<User> GetUsers()
    {
        return _repository.GetAll();
    }
}
```

Notice that `UserService` depends on `IUserRepository`, not `UserRepository`.

This makes the business layer independent of the database implementation.

### Step 5: Use Service in Controller

```csharp
[ApiController]
[Route("api/users")]
public class UserController : ControllerBase
{
    private readonly UserService _service;

    public UserController(UserService service)
    {
        _service = service;
    }

    [HttpGet("{id}")]
    public IActionResult GetUser(int id)
    {
        var user = _service.GetUser(id);

        if (user == null)
            return NotFound();

        return Ok(user);
    }
}
```

### Step 6: Register Dependencies

In `Program.cs`:

```csharp
builder.Services.AddScoped<IUserRepository, UserRepository>();
builder.Services.AddScoped<UserService>();
```

Dependency Injection connects the repository interface to its implementation.

---

## 4. Repository Pattern vs. DAO Pattern

These patterns are closely related but have different traditional focuses.

| Feature | Repository Pattern | DAO Pattern |
|---|---|---|
| Primary focus | Domain objects and collections | Database operations |
| Abstraction | Domain-oriented | Data-source-oriented |
| Business awareness | Usually domain-aware | Usually domain-independent |
| Common usage | Domain-driven design | Traditional data access |
| Example | `UserRepository` | `UserDAO` |

## 5. Benefits

1. **Separation of concerns:** Business logic and data access remain separate.
2. **Testability:** Repository interfaces can be mocked during unit testing.
3. **Maintainability:** Database implementation can change without rewriting business logic.
4. **Reusability:** Multiple services can share repository operations.
5. **Abstraction:** Services don't need to understand SQL, Entity Framework, or database connections.

## 6. Important Considerations

The Repository Pattern is useful, but it is not always necessary.

For example, Entity Framework Core already provides repository-like abstractions through `DbSet<T>` and `DbContext`.

Adding a generic repository on top of Entity Framework can sometimes introduce unnecessary abstraction.

Use repositories when they provide meaningful benefits, such as:
- Complex data access logic.
- Multiple data sources.
- Domain-driven design.
- A clear testing boundary.
- A need to isolate persistence concerns.

## 7. Complete Architecture

Here is how everything connects:

```mermaid
flowchart TD
    A[Client] --> B[Controller]
    B --> C[Service Layer]
    C --> D[IUserRepository]
    D --> E[UserRepository]
    E --> F[Entity Framework Core]
    F --> G[(Database)]

    style D fill:#d9ead3,stroke:#38761d
    style E fill:#cfe2f3,stroke:#1155cc
```

The important dependency relationship is:

- Controller depends on Service.
- Service depends on Repository Interface.
- Repository Implementation implements Repository Interface.
- Repository Implementation communicates with the database.

**Key takeaway:** The Repository Pattern hides data access details behind an abstraction, allowing the business layer to focus on business rules rather than database operations.