---
url: oops-p1-0013
title: OOPS
chapters:
  - OOPS
subtitle: 0013. Access Modifiers
description: Know about Control the visibility of class members.
categories:
  - OOPs
tags:
  - Modifiers
companies: []
date: 2007-11-29 03:00:00
lastmod: 2007-11-29 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## What?
Control the visibility of class members.
```mermaid
venn-beta
    title "CSharp Access Modifiers"
  set A["Class"]
    text A1["private"]
  set B["SubClass"]
  set C["Assembly"]
    text B1["internal"]
  union A,B["protected"]
  union B,C["protected internal"]
  union A,B,C["public"]
```
## Access summary:
| Modifier	   | Accessible From                               | 
| :--- | ---: |
| private	   | Same class only                               | 
| protected	   | Same class + derived classes                  | 
| internal	   | Same assembly/project                         | 
| protected internal    | 	Same assembly or derived classes   | 
| public	   | Anywhere                                      | 
```csharp
class Example {
    private int privateVar = 10;
    public int publicVar = 20;
    protected int protectedVar = 30;
    internal string InternalVar = "Accessible within the same assembly";
    protected internal string ProtectedInternalVar = "Accessible within the same assembly or derived classes";
}
```
- `private`: Accessible only within the class.
- `public`: Accessible from anywhere.
- `protected`: Accessible in derived classes.
- `internal`: Accessible within the same assembly.
- `protected internal`: Accessible within the assembly and derived classes.
