---
url: dotnet-p16-355
title: Dot NET
chapters:
  - 16 Introduction to CSharp 2005
subtitle: '355: The using Directive'
description: 'In this post we will see about - 355: The using Directive'
categories:
  - Dot Net
tags:
  - using
  - Directive
companies: []
date: 2018-12-19 09:00:00
lastmod: 2018-12-19 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---


In C#, the using directive is used to import namespaces so that you can access classes, interfaces, methods, and other types without specifying their fully qualified

## Syntax 

```plain
using namespace;
```

```plain
using namespace1,namespace2, .. , namespaceN;
```

## 1. What is Problem solving by using

- Without using directive

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355/Program.cs"
    lang="csharp"
>}}

## 2. using works with namespace

- With using directive
- After using the using directive we can able to remove the fully qualified name.

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355-v2/Program.cs"
    lang="csharp"
>}}


| Syntax | Purpose | Example |
|---|---|---|
| `using System;` | Import namespace | `Console.WriteLine()` |
| `using static System.Math;` | Import static class members | `Sqrt(25)` |
| `using Alias = System.DateTime;` | Create namespace/type alias | `Alias.Now` |
| `using System.Linq;` | Access LINQ methods | `Where()`, `Select()` |
| `using System.Collections.Generic;` | Access generic collections | `List<T>` |

## 3. using works with namespace alias

- Alias for a namespace

```plain
using identifier = namespace;
```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355-v3/Program.cs"
    lang="csharp"
>}}

## 4. using works with Dispose()

- Using statement – Resource management
- If a developer wants an object to be automatically disposed after performing an action on a particular resource, the using statement can be used. When execution leaves the using block, the object is disposed automatically.

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355-v5/Program.cs"
    lang="csharp"
>}}

```plain
Hello, World!
Connection Initialized.
using block Enter
Connection Do Actions.
using block Exit
Connection released.
```

## 5. variable declaration with using 

- Using declaration (C# 8.0 onwards)

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355-v4/Program.cs"
    lang="csharp"
>}}

**Output:**
```plain
Hello, World!
Successfully Wrote
```

Once fs object wrote the file stream disposed automatically

