---
url: csharp_dot_net-p1-0002
title: Dot Net CSharp
chapters:
  - CSharp.Net
subtitle: C# Concepts Value vs Reference Types Part 2
description: In this post We know about **C# Concepts Value vs Reference Types Part 2**
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2014-03-29 21:00:00
lastmod: 2014-03-29 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Introduction
Value Type:

In value type the value is stored on the stack and can be used directly. This means the copy of the value is stored and not the reference to the value. Value type cannot be null, default value for this is zero [0]. Memory of variables in value type is automatically freed.
The value of value types are stored on the managed stack, and can be used directly. This means that the value is stored, and not a reference to the value. This also means that each value type has its own copy of the data. Reference Types on the other hand has a reference to the data, and several variables can reference the same data.

using System;
class ValueTypes
{
	public static void Main()
	{
		int a = 5;
		int b;
		b = a;
		Console.WriteLine("a = " + a + "\n b = " + b);
		a++;
		Console.WriteLine("a is increased by 1");
		Console.WriteLine("a = " + a + "\n b = " + b);
	}
}

Output:

a = 5
b = 5
a is increased by 1
a = 6
b = 5

Memory for variables allocated on the managed stack is automatically freed when they go out of scope.
Value types always have a value. It might be zero (0), but zero is also a value.

Reference Types

In contrast to value types, the value of a reference types is allocated on the heap.
This means the actual value is stored and not the copy of it. Reference type can be null and memory of the variables are not automatically freed , it needs a garbage collector to do this.
Another name for a reference type is an object. Reference types stores the reference to the data, unlike value types, that stores the value.

```csharp
using System;
class X
{
	Public int inc(ref int i)
	{
		i=i+5;
		Return i;
	}
}
Class Y
{
	Static void main()
	{
		Int i=5;
		X o=new X();
		Int j=o.inc(ref i);
		Console.writeline(i);
	}
}
```

## Output:

5
[\CODE]

## Stack vs. Heap: What's the difference?

The Stack is more or less responsible for keeping track of what's executing in our code (or what's been "called"). The Heap is more or less responsible for keeping track of our objects (our data, well... most of it - we'll get to that later.).

- Think of the Stack as a series of boxes stacked one on top of the next. We keep track of what's going on in our application by stacking another box on top every time we call a method (called a Frame). 
- We can only use what's in the top box on the stack. When we're done with the top box (the method is done executing) we throw it away and proceed to use the stuff in the previous box on the top of the stack. 
- The Heap is similar except that its purpose is to hold information (not keep track of execution most of the time) so anything in our Heap can be accessed at any time. y
- With the Heap, there are no constraints as to what can be accessed like in the stack. The Heap is like the heap of clean laundry on our bed that we have not taken the time to put away yet - we can grab what we need quickly. 
- The Stack is like the stack of shoe boxes in the closet where we have to take off the top one to get to the one underneath it.
- The Stack is self-maintaining, meaning that it basically takes care of its own memory management. When the top box is no longer used, it's thrown out. 
- The Heap, on the other hand, has to worry about Garbage collection (GC) - which deals with how to keep the Heap clean (no one wants dirty laundry laying around... it stinks!).

## What goes on the Stack and Heap?

We have four main types of things we'll be putting in the Stack and Heap as our code is executing: Value Types, Reference Types, Pointers, and Instructions.

## Value Types:

In C#, all the "things" declared with the following list of type declarations are Value types (because they are from System.ValueType):

- bool
- byte
- char
- decimal
- double
- enum
- float
- int
- long
- sbyte
- short
- struct
- uint
- ulong
- ushort

## Reference Types:

All the "things" declared with the types in this list are Reference types (and inherit from System.Object... except, of course, for object which is the System.Object object):

- class
- interface
- delegate
- object
- string

Thanks http://www.dotnetspider.com/resources/4468-Difference-between-value-type-reference-type.aspx
