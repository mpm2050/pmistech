---
url: csharp_dot_net-p1-0009
title: Dot Net CSharp
chapters:
  - CSharp.Net
subtitle: Anonymous Method in C#
description: In this post We know about **Anonymous Method in C#**
categories:
  - Dot Net
tags:
  - Anonymous
  - Delegates
companies: []
date: 2014-04-24 06:00:00
lastmod: 2014-04-24 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages:
    - csharp_dot_net-p1-0005
draft: false
---

**Anonymous Method in C#**

- An **anonymous method** is a method **without a name**. 
- It is used when you need a small piece of code only once, typically when passing a method as a delegate
argument.

**Example**

### Without anonymous method:

**Syntax**

```plain
delegate(parameters) 
{
  // code 
};
```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="csharp_dot_net/csharp_dot_net-p1-0009/Program.cs"
    lang="csharp"
>}}

**Output:**
```plain
Hello
```

### With anonymous method:

**Syntax**

```plain
delegate void DelegateName();
DelegateName objDelegateName = delegate () { 
  //DelegateName Body
};

```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="csharp_dot_net/csharp_dot_net-p1-0009-v2/Program.cs"
    lang="csharp"
>}}

**Output:**
```plain
Hello, World!
```

**With Parameters**

**Syntax**


```plain
DelegateName objDelegateName = 
delegate (type1 param1, .. typen paramn) { 
  //DelegateName Body
};

DelegateName objDelegateNameUsingLambdaExpression = 
(type1 param1, .. typen paramn) => { // => means delegate operator; no need to define after =
  //DelegateName Body
};
```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp//Program.cs"
    lang="csharp"
>}}

**Output:**
```plain
Hello, World!
Addition 2 + 5 = 7
Subtraction 5 - 2 = 3
Subtraction 5 - 2 = 3
```


**Simple Interview Answer**

- An anonymousmethod is a method without a name that can be assigned to a delegate. 
- It was introduced to avoid creating separate methods for small delegate implementations. 
- Today, lambda expressions are generally preferred because they are more concise and readable.


[See more](../csharp_dot_net-p1-0005)

