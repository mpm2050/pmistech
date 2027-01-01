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
  - c
  - net
  - excel
companies: []
date: 2014-04-24 06:00:00
lastmod: 2014-04-24 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---



**Anonymous Method in C#**

- An **anonymous method** is a method **without a name**. 
- It is used when you need a small piece of code only once, typically when passing a method as a delegate
argument.

**Example**

Without anonymous method:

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

```

With anonymous method:

C#

delegate
void Display();

class
Program

{

static void
Main()

{

Display d =
delegate ()

{

Console.WriteLine("Hello");

};

d();

}

}

**With Parameters**

C#

delegate
void Add(int a, int b);

Add add =
delegate (int x, int y)

{

Console.WriteLine(x

+ y);

};

add(10, 20);

**Anonymous Method vs Lambda Expression**

Anonymous
Method:

C#

Func<int,
int> square = delegate (int x)

{

return x *
x;

};

Equivalent
Lambda:

C#

Func<int,
int> square = x => x * x;

**Why use Lambda instead nowadays?**

Lambda
expressions are:

- Shorter
- Easier to read
- More commonly used in LINQ

Example:

C#

var
evenNumbers = numbers.Where(x => x % 2 == 0);

instead of:

C#

var
evenNumbers = numbers.Where(delegate(int x)

{

return x % 2
== 0;

});

**Simple Interview Answer**

An anonymous
method is a method without a name that can be assigned to a delegate. It was
introduced to avoid creating separate methods for small delegate
implementations. Today, lambda expressions are generally preferred because they
are more concise and readable.
