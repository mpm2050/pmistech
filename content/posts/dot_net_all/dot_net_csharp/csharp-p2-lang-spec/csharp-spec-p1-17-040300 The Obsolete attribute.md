---
url: csharp-spec-p1-17-040300
title: CSharp Specification
chapters:
  - CSharp Specification
subtitle: 17-040300 The Obsolete attribute
description: In this post We know about **17-040300 The Obsolete attribute**
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2013-12-25 15:00:00
lastmod: 2013-12-25 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

The attribute Obsolete is used to mark types and members of types that should no longer be used.
namespace System
{
	[AttributeUsage(
		AttributeTargets.Class | 
		AttributeTargets.Struct |
	 	AttributeTargets.Enum | 
		AttributeTargets.Interface | 
		AttributeTargets.Delegate |
		AttributeTargets.Method | 
		AttributeTargets.Constructor |
		AttributeTargets.Property | 
		AttributeTargets.Field |
		AttributeTargets.Event,
		Inherited = false)
	]
	public class ObsoleteAttribute: Attribute
	{
		public ObsoleteAttribute() {...}
		public ObsoleteAttribute(string message) {...}
		public ObsoleteAttribute(string message, bool error) {...}
		public string Message { get {...} }
		public bool IsError { get {...} }
	}
}


[Obsolete("This class is obsolete; use class B instead")]
class A
{
	public void F() {}
}
class B
{
	public void F() {}
}
class Test
{
	static void Main() {
		A a = new A(); 		// Warning
		a.F();
	}
}
