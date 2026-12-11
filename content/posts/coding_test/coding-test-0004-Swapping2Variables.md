---
url: "coding-test-0004"
title:  "Coding Test IQs"

subtitle: "Swapping two Vars"
date: "2026-09-03 07:06:39"

chapters: 
    - "Coding Test IQs"
categories:
    - "Algorithms"
tags:
    - "swap"
description: "swapping two Vars"
---
## swapping2Vars
```cs
void swapping2Vars()
{
    var a = 5;
    var b = 10;
    Console.WriteLine($"Before swapping a = {a}, b = {b}");
    a = a + b; //15
    b = a - b; // 15 - 10 = 5
    a = a - b;// 15 - 5 = 10
    Console.WriteLine($"After swapping a = {a}, b = {b}");
}
```