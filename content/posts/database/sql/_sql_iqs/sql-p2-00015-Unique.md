---
url: sql-p2-00015
title: SQL Practical
chapters:
  - SQL Practical
subtitle: Unique
description: In this post We know about **Unique**
categories:
  - SQL
tags:
  - Unique
companies: []
date: 2015-05-02 15:00:00
lastmod: 2015-05-02 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🔐 **Unique Key in C# / .NET (Database & Code Perspective)**
The term **"Unique Key"** typically refers to **database constraints**, but it can also relate to **data structures** or logic in C# ensuring uniqueness.

---

## 🗃️ **1. Unique Key in a Database (Entity Framework / SQL)**
A **unique key** constraint ensures that **no two rows** in a table have the same value(s) in the specified column(s), except for `NULL` (if allowed).
### ✅ In SQL:

```sql
CREATE  TABLE Users (
    Id INT PRIMARY KEY,
    Email VARCHAR(100) UNIQUE -- Unique Key
);
```
### ✅ In Entity Framework (Fluent API):
```csharp
protected override void OnModelCreating(ModelBuilder modelBuilder)
{
    modelBuilder.Entity<User>()
        .HasIndex(u => u.Email)
        .IsUnique();
}
```
### ✅ In Data Annotation (EF Core 5.0+):
```csharp
[Index(nameof(Email), IsUnique = true)]
public class User
{
    public int Id { get; set; }
    public string Email { get; set; }
}
```
---
## 🧠 Why Use a Unique Key?
- Enforce **data integrity**
- Prevent **duplicate entries** (e.g., same email for multiple users)
- Ensure **business rules** like "only one account per email"---
## 🧮 **2. Unique Key in C# Collections**
You may want uniqueness **in memory**, for example when using dictionaries, hash sets, or custom validations.
### ✅ Using `HashSet<T>`:
```csharp
var emails = new HashSet<string>();
bool added = emails.Add("user@example.com"); // true if added, false if duplicate
```
### ✅ Using `Dictionary<TKey, TValue>`:
- Keys must be unique.
```csharp
var users = new Dictionary<string, string>();
users.Add("user@example.com", "John Doe"); // throws if key exists
```
### ✅ Check Uniqueness Before Insert:
```csharp
if (!_context.Users.Any(u => u.Email == newUser.Email))
{
    _context.Users.Add(newUser);
    _context.SaveChanges();
}
```
---
## 🔄 Comparison: Unique Key vs Primary Key
| Feature      | Primary Key  | Unique Key                         |
| ------------ | ------------ | ---------------------------------- |
| Uniqueness   | ✅ Required   | ✅ Required                         |
| Null Allowed | ❌ No         | ✅ Yes (one or more)                |
| Per Table    | Only 1       | Can be multiple                    |
| Purpose      | Row identity | Enforce uniqueness on other fields |---
Would you like:
- A code-first example in Entity Framework with multiple unique keys?
- Or logic to enforce uniqueness in in-memory collections?
