---
url: ef-p1-0004
title: Entity Framework
chapters:
  - Entity Framework
subtitle: 0004 FirstOrDefault() First()
description: In this post We know about **0004 FirstOrDefault() First()**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-07-03 12:00:00
lastmod: 2007-07-03 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

In **Entity Framework Core** (and LINQ in general), `First()` and `FirstOrDefault()` are both used to retrieve the **first matching element** from a collection or query, but there is a key difference in how they behave when **no match is found**.

---

### 🔍 `First()` vs `FirstOrDefault()` Comparison
| Feature              | `First()`                                                     | `FirstOrDefault()`                                |
| -------------------- | ------------------------------------------------------------- | ------------------------------------------------- |
| **Returns**          | The first matching element                                    | The first matching element or `null` (or default) |
| **Throws Exception** | Yes – throws `InvalidOperationException` if no match is found | No – returns default value (`null` for ref types) |
| **Use Case**         | When you're sure the result exists                            | When the result may not exist                     |---
### ✅ Example
```csharp
// Using First()
var customer = _context.Customers.First(c => c.Id == 1);
// Throws exception if no customer with Id 1 exists
// Using FirstOrDefault()
var customer = _context.Customers.FirstOrDefault(c => c.Id == 1);
// Returns null if not found, safe to use
```
---
### ⚠️ Best Practice
- Use **`FirstOrDefault()`** when:
  
  - You're not 100% sure a matching record exists.
  
  - You want to avoid exceptions and handle `null` gracefully.
- Use **`First()`** when:
  
  - A match is guaranteed by logic (e.g., primary key).
  
  - You want to fail fast if the assumption breaks.
---
### 🛑 Null Handling with `FirstOrDefault()`
```csharp
var customer = _context.Customers.FirstOrDefault(c => c.Id == 100);
if (customer != null)
{
    Console.WriteLine(customer.Name);
}
else
{
    Console.WriteLine("Customer not found.");
}
```
---
### 🧠 Bonus Tip: Default for value types
If you're querying a collection of **value types**:
```csharp
int result = numbers.FirstOrDefault(); // returns 0 if empty (default of int)
```
So be cautious when `0` is a valid value — you may not be able to tell if it was returned because it exists or because the sequence was empty.

---

> Next  a comparison with `Single()` / `SingleOrDefault()` too.
