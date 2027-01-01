---
url: csharp_dot_net-p1-0010
title: Dot Net CSharp
chapters:
  - CSharp.Net
subtitle: C# extern
description: In this post We know about **C# extern**
categories:
  - Dot Net
tags:
  - c
  - net
  - extern
companies: []
date: 2014-04-27 21:00:00
lastmod: 2014-04-27 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
In C#, the extern keyword is used in a few specific scenarios, mainly to indicate that a method or variable is implemented externally, outside of the C# code itself.
extern திறவுச்சொல்லை DllImport என்னும் குணகம் உடன் உபயோகம் செய்யப்படுகிறது. இங்கு நாம் User32.dl என்னும் விண்டோஸ் dll'யை நமது நிரலுக்கு இறக்கி (import) அதில் உள்ள MessageBox என்னும் நிரல்ச்செயலியை உபயோகம் செய்யப் போகிறோம்.  திறவுச்சொற்கள்:  உதாரணம்:  
``` c#
using System.Runtime.InteropServices;
[DllImport("user32.dll")]      
public static extern int MessageBox(int h, string m, string c, int type);     
static int Main(string[] args)      
{       
    string myString;       
    Console.Write("Enter your message: ");       
    myString = Console.ReadLine();       
    return MessageBox(0, myString, "My Message Box", 6);       
}
```
 
 இதில் உள்ள int type <=6 வரை வித விதமான MessageBox களை நம்மால் உருவாக்க முடியும்.
