---
url: csharp_dot_net-p1-0005
title: Dot Net CSharp
chapters:
  - CSharp.Net
subtitle: C# Delegates
description: In this post We know about **C# Delegates**
categories:
  - Dot Net
tags:
  - cSharp net
  - delegates
  - ஒப்படைவி
companies: []
date: 2014-04-09 18:00:00
lastmod: 2014-04-09 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages:
    - csharp_dot_net-p1-0009
draft: true
---




### Delegates in C#

- A *Delegate* is a type-safe function pointer. 
- It is used to point to a method or a list of methods.

Delegates are generally used as *callbacks*. They support:

1. *Multicasting* - Calling more than one method with one delegate
2. *Asynchronous Method Invocation*

The `event` keyword helps to streamline delegates.

### 3 Main Parts of a Delegate
1. Address of a method
2. Parameters of the method
3. Return type of the method

> *Rule:* The parameters and return type of the method must exactly match the parameters and return type of the delegate.

### Syntax

public delegate int Add(int a, int b);

As soon as you write this, the compiler automatically creates a `sealed class` of type `System.MulticastDelegate`.

```csharp
sealed class Add : System.MulticastDelegate
{
    public int Invoke(int x, int y);
    public IAsyncResult BeginInvoke(int x, int y, AsyncCallback cb, object state);
    public int EndInvoke(IAsyncResult result);
}
```

### 1. Simple Delegate Example


{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/SimpleDelegate/Program.cs"
    lang="csharp"
>}}



### 2. Multicasting - Enable Multicasting

A delegate can invoke more than one method.

To Add methods: `+=`
To Remove methods: `-=` or `Delegate.Remove()`

*Full Program:*


{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/MulticastingDelegate/Program.cs"
    lang="csharp"
>}}

### 3. Delegate as a Callback Method

If a method contains a delegate that needs to be called, it is called using a delegate as a callback.

*Syntax:*
DelegateWithCallback(2, 56, handler);

*Full Program:*

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/DelegateCallback/Program.cs"
    lang="csharp"
>}}


### 3. Generic Delegate 

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/GenericDelegates/PredicateDelegate.cs"
    lang="csharp"
>}}

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/GenericDelegates/FuncDelegate.cs"
    lang="csharp"
>}}

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/Delegates/GenericDelegates/ActionDelegate.cs"
    lang="csharp"
>}}
